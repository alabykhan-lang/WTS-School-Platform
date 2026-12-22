-- Staff assistant capability parity: exam/CA draft lifecycle and
-- single-use confirmation approvals.
--
-- Draft rule: the model may propose a draft; the signed-in teacher saves
-- it by confirming, approves it personally (hash-checked, human-only
-- route action — there is no model tool for approval), and submits it
-- personally. Submission is claimed in this table first, so a repeated
-- tap or retry returns the same submission instead of creating a new
-- collation version. The answer key lives only in the draft row and is
-- never part of the submitted paper text.
--
-- Approval rule: every confirmation card token is single-use. The route
-- claims the token hash here before executing and stores the result, so
-- replaying a card (double tap, retry, copied token) cannot record a
-- payment, mark or message twice.

create table if not exists wts_internal.staff_assistant_exam_drafts (
  id uuid primary key default gen_random_uuid(),
  person_id uuid not null references public.school_people(id) on delete cascade,
  academic_session text not null,
  term_name text not null,
  class_key text not null,
  subject_index integer not null,
  category text not null check (category in ('CA1', 'CA2', 'Exam')),
  compass_subject_id bigint,
  slot_label text not null default '',
  title text not null,
  instructions text not null default '',
  duration_mins integer,
  format text not null default '',
  difficulty text not null default '',
  questions jsonb not null,
  answer_key text not null,
  submitted_text text not null,
  total_marks numeric not null,
  content_hash text not null,
  status text not null default 'draft'
    check (status in ('draft', 'approved', 'submitting', 'submitted')),
  version integer not null default 1,
  approved_by uuid,
  approved_at timestamptz,
  idempotency_key text,
  submission_id uuid,
  submission_version integer,
  previous_submission_id uuid,
  last_error text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (person_id, academic_session, term_name, class_key, subject_index, category)
);
create index if not exists staff_assistant_exam_drafts_person_idx
  on wts_internal.staff_assistant_exam_drafts (person_id, updated_at desc);

create table if not exists wts_internal.staff_assistant_approvals (
  token_hash text primary key,
  person_id uuid not null,
  kind text not null,
  status text not null default 'claimed' check (status in ('claimed', 'completed')),
  result jsonb,
  created_at timestamptz not null default now(),
  completed_at timestamptz
);

alter table wts_internal.staff_assistant_exam_drafts enable row level security;
alter table wts_internal.staff_assistant_approvals enable row level security;
revoke all on wts_internal.staff_assistant_exam_drafts,
  wts_internal.staff_assistant_approvals from public, anon, authenticated;

create or replace function wts_internal.staff_assistant_draft_json(
  d wts_internal.staff_assistant_exam_drafts, p_full boolean)
returns jsonb language sql stable set search_path = pg_catalog, public, wts_internal as $$
  select jsonb_build_object(
    'id', d.id, 'academic_session', d.academic_session, 'term', d.term_name,
    'class_key', d.class_key, 'subject_index', d.subject_index,
    'category', d.category, 'compass_subject_id', d.compass_subject_id,
    'slot_label', d.slot_label, 'title', d.title,
    'instructions', d.instructions, 'duration_mins', d.duration_mins,
    'format', d.format, 'difficulty', d.difficulty,
    'total_marks', d.total_marks, 'content_hash', d.content_hash,
    'status', d.status, 'version', d.version,
    'approved_at', d.approved_at,
    'submission_id', d.submission_id,
    'submission_version', d.submission_version,
    'previous_submission_id', d.previous_submission_id,
    'last_error', d.last_error,
    'created_at', d.created_at, 'updated_at', d.updated_at,
    'question_count', jsonb_array_length(d.questions)
  ) || case when p_full then jsonb_build_object(
    'questions', d.questions, 'answer_key', d.answer_key,
    'submitted_text', d.submitted_text) else '{}'::jsonb end
$$;

-- Save (or revise) the caller's own draft for one slot. Revising an
-- approved or submitted draft resets it to draft and clears approval:
-- the human must approve the exact new content again before submitting.
create or replace function public.staff_assistant_exam_draft_save(
  p_session_id uuid, p_session_secret text, p_payload jsonb)
returns jsonb language plpgsql security definer
set search_path = pg_catalog, public, wts_internal as $$
declare
  v_actor jsonb; v_person uuid;
  d wts_internal.staff_assistant_exam_drafts%rowtype;
begin
  v_actor := wts_internal.staff_assistant_actor(p_session_id, p_session_secret);
  if coalesce((v_actor ->> 'ok')::boolean, false) is not true then return v_actor; end if;
  v_person := (v_actor ->> 'person_id')::uuid;
  if coalesce(p_payload ->> 'category', '') not in ('CA1', 'CA2', 'Exam')
     or coalesce(trim(p_payload ->> 'class_key'), '') = ''
     or coalesce(trim(p_payload ->> 'title'), '') = ''
     or coalesce(trim(p_payload ->> 'content_hash'), '') = ''
     or jsonb_typeof(p_payload -> 'questions') <> 'array'
     or jsonb_array_length(p_payload -> 'questions') < 1 then
    return jsonb_build_object('ok', false, 'code', 'EXAM_DRAFT_INVALID');
  end if;

  select * into d from wts_internal.staff_assistant_exam_drafts
  where person_id = v_person
    and academic_session = p_payload ->> 'academic_session'
    and term_name = p_payload ->> 'term_name'
    and class_key = p_payload ->> 'class_key'
    and subject_index = (p_payload ->> 'subject_index')::integer
    and category = p_payload ->> 'category'
  for update;
  if found and d.status = 'submitting' then
    return jsonb_build_object('ok', false, 'code', 'EXAM_DRAFT_SUBMIT_IN_PROGRESS');
  end if;

  insert into wts_internal.staff_assistant_exam_drafts (
    person_id, academic_session, term_name, class_key, subject_index, category,
    compass_subject_id, slot_label, title, instructions, duration_mins,
    format, difficulty, questions, answer_key, submitted_text, total_marks,
    content_hash, status, version)
  values (
    v_person, p_payload ->> 'academic_session', p_payload ->> 'term_name',
    p_payload ->> 'class_key', (p_payload ->> 'subject_index')::integer,
    p_payload ->> 'category',
    nullif(p_payload ->> 'compass_subject_id', '')::bigint,
    coalesce(p_payload ->> 'slot_label', ''), p_payload ->> 'title',
    coalesce(p_payload ->> 'instructions', ''),
    nullif(p_payload ->> 'duration_mins', '')::integer,
    coalesce(p_payload ->> 'format', ''), coalesce(p_payload ->> 'difficulty', ''),
    p_payload -> 'questions', coalesce(p_payload ->> 'answer_key', ''),
    coalesce(p_payload ->> 'submitted_text', ''),
    coalesce((p_payload ->> 'total_marks')::numeric, 0),
    p_payload ->> 'content_hash', 'draft', 1)
  on conflict (person_id, academic_session, term_name, class_key, subject_index, category)
  do update set
    compass_subject_id = excluded.compass_subject_id,
    slot_label = excluded.slot_label, title = excluded.title,
    instructions = excluded.instructions, duration_mins = excluded.duration_mins,
    format = excluded.format, difficulty = excluded.difficulty,
    questions = excluded.questions, answer_key = excluded.answer_key,
    submitted_text = excluded.submitted_text, total_marks = excluded.total_marks,
    content_hash = excluded.content_hash, status = 'draft',
    version = wts_internal.staff_assistant_exam_drafts.version + 1,
    approved_by = null, approved_at = null, idempotency_key = null,
    previous_submission_id = coalesce(
      wts_internal.staff_assistant_exam_drafts.submission_id,
      wts_internal.staff_assistant_exam_drafts.previous_submission_id),
    submission_id = null, submission_version = null, last_error = null,
    updated_at = now()
  returning * into d;

  insert into wts_internal.staff_assistant_audit (person_id, action, tool, detail)
  values (v_person, 'exam_draft_saved', 'exam_draft_save', jsonb_build_object(
    'draft_id', d.id, 'class_key', d.class_key, 'subject_index', d.subject_index,
    'category', d.category, 'version', d.version, 'content_hash', d.content_hash));
  return jsonb_build_object('ok', true,
    'draft', wts_internal.staff_assistant_draft_json(d, true));
end $$;

create or replace function public.staff_assistant_exam_draft_list(
  p_session_id uuid, p_session_secret text)
returns jsonb language plpgsql security definer
set search_path = pg_catalog, public, wts_internal as $$
declare v_actor jsonb; v_person uuid;
begin
  v_actor := wts_internal.staff_assistant_actor(p_session_id, p_session_secret);
  if coalesce((v_actor ->> 'ok')::boolean, false) is not true then return v_actor; end if;
  v_person := (v_actor ->> 'person_id')::uuid;
  return jsonb_build_object('ok', true, 'drafts', coalesce((
    select jsonb_agg(wts_internal.staff_assistant_draft_json(d, false)
      order by d.updated_at desc)
    from wts_internal.staff_assistant_exam_drafts d
    where d.person_id = v_person), '[]'::jsonb));
end $$;

create or replace function public.staff_assistant_exam_draft_read(
  p_session_id uuid, p_session_secret text, p_draft_id uuid)
returns jsonb language plpgsql security definer
set search_path = pg_catalog, public, wts_internal as $$
declare v_actor jsonb; v_person uuid; d wts_internal.staff_assistant_exam_drafts%rowtype;
begin
  v_actor := wts_internal.staff_assistant_actor(p_session_id, p_session_secret);
  if coalesce((v_actor ->> 'ok')::boolean, false) is not true then return v_actor; end if;
  v_person := (v_actor ->> 'person_id')::uuid;
  select * into d from wts_internal.staff_assistant_exam_drafts
  where id = p_draft_id and person_id = v_person;
  if not found then return jsonb_build_object('ok', false, 'code', 'EXAM_DRAFT_NOT_FOUND'); end if;
  return jsonb_build_object('ok', true,
    'draft', wts_internal.staff_assistant_draft_json(d, true));
end $$;

-- Human-only approval: reached only from the signed-in teacher's own
-- draft panel, never from a model tool. The hash must match the exact
-- content the human reviewed.
create or replace function public.staff_assistant_exam_draft_approve(
  p_session_id uuid, p_session_secret text, p_draft_id uuid, p_content_hash text)
returns jsonb language plpgsql security definer
set search_path = pg_catalog, public, wts_internal as $$
declare v_actor jsonb; v_person uuid; d wts_internal.staff_assistant_exam_drafts%rowtype;
begin
  v_actor := wts_internal.staff_assistant_actor(p_session_id, p_session_secret);
  if coalesce((v_actor ->> 'ok')::boolean, false) is not true then return v_actor; end if;
  v_person := (v_actor ->> 'person_id')::uuid;
  select * into d from wts_internal.staff_assistant_exam_drafts
  where id = p_draft_id and person_id = v_person for update;
  if not found then return jsonb_build_object('ok', false, 'code', 'EXAM_DRAFT_NOT_FOUND'); end if;
  if d.status = 'approved' and d.content_hash = p_content_hash then
    return jsonb_build_object('ok', true, 'already_approved', true,
      'draft', wts_internal.staff_assistant_draft_json(d, false));
  end if;
  if d.status <> 'draft' then
    return jsonb_build_object('ok', false, 'code', 'EXAM_DRAFT_NOT_APPROVABLE', 'status', d.status);
  end if;
  if d.content_hash <> coalesce(p_content_hash, '') then
    return jsonb_build_object('ok', false, 'code', 'EXAM_DRAFT_CHANGED_REVIEW_AGAIN');
  end if;
  update wts_internal.staff_assistant_exam_drafts
  set status = 'approved', approved_by = v_person, approved_at = now(), updated_at = now()
  where id = d.id returning * into d;
  insert into wts_internal.staff_assistant_audit (person_id, action, tool, detail)
  values (v_person, 'exam_draft_approved', 'exam_draft_approve', jsonb_build_object(
    'draft_id', d.id, 'version', d.version, 'content_hash', d.content_hash));
  return jsonb_build_object('ok', true,
    'draft', wts_internal.staff_assistant_draft_json(d, false));
end $$;

-- Claim an approved draft for submission. A second claim (double tap,
-- retry) returns the same claim or the finished submission — it never
-- starts a second collation submission for the same approved content.
create or replace function public.staff_assistant_exam_draft_claim_submit(
  p_session_id uuid, p_session_secret text, p_draft_id uuid, p_idempotency_key text)
returns jsonb language plpgsql security definer
set search_path = pg_catalog, public, wts_internal as $$
declare v_actor jsonb; v_person uuid; d wts_internal.staff_assistant_exam_drafts%rowtype;
begin
  v_actor := wts_internal.staff_assistant_actor(p_session_id, p_session_secret);
  if coalesce((v_actor ->> 'ok')::boolean, false) is not true then return v_actor; end if;
  v_person := (v_actor ->> 'person_id')::uuid;
  select * into d from wts_internal.staff_assistant_exam_drafts
  where id = p_draft_id and person_id = v_person for update;
  if not found then return jsonb_build_object('ok', false, 'code', 'EXAM_DRAFT_NOT_FOUND'); end if;
  if d.status = 'submitted' then
    return jsonb_build_object('ok', true, 'already_submitted', true,
      'draft', wts_internal.staff_assistant_draft_json(d, true));
  end if;
  if d.status = 'submitting' then
    return jsonb_build_object('ok', true, 'already_claimed', true,
      'draft', wts_internal.staff_assistant_draft_json(d, true));
  end if;
  if d.status <> 'approved' then
    return jsonb_build_object('ok', false, 'code', 'EXAM_DRAFT_NOT_APPROVED', 'status', d.status);
  end if;
  update wts_internal.staff_assistant_exam_drafts
  set status = 'submitting',
      idempotency_key = coalesce(nullif(trim(p_idempotency_key), ''), idempotency_key),
      last_error = null, updated_at = now()
  where id = d.id returning * into d;
  insert into wts_internal.staff_assistant_audit (person_id, action, tool, detail)
  values (v_person, 'exam_draft_submit_claimed', 'exam_draft_submit', jsonb_build_object(
    'draft_id', d.id, 'version', d.version, 'content_hash', d.content_hash));
  return jsonb_build_object('ok', true,
    'draft', wts_internal.staff_assistant_draft_json(d, true));
end $$;

create or replace function public.staff_assistant_exam_draft_mark_submitted(
  p_session_id uuid, p_session_secret text, p_draft_id uuid,
  p_submission_id uuid, p_submission_version integer)
returns jsonb language plpgsql security definer
set search_path = pg_catalog, public, wts_internal as $$
declare v_actor jsonb; v_person uuid; d wts_internal.staff_assistant_exam_drafts%rowtype;
begin
  v_actor := wts_internal.staff_assistant_actor(p_session_id, p_session_secret);
  if coalesce((v_actor ->> 'ok')::boolean, false) is not true then return v_actor; end if;
  v_person := (v_actor ->> 'person_id')::uuid;
  select * into d from wts_internal.staff_assistant_exam_drafts
  where id = p_draft_id and person_id = v_person for update;
  if not found then return jsonb_build_object('ok', false, 'code', 'EXAM_DRAFT_NOT_FOUND'); end if;
  if d.status = 'submitted' then
    return jsonb_build_object('ok', true, 'already_submitted', true,
      'draft', wts_internal.staff_assistant_draft_json(d, false));
  end if;
  if d.status <> 'submitting' then
    return jsonb_build_object('ok', false, 'code', 'EXAM_DRAFT_NOT_SUBMITTING', 'status', d.status);
  end if;
  update wts_internal.staff_assistant_exam_drafts
  set status = 'submitted', submission_id = p_submission_id,
      submission_version = p_submission_version, last_error = null, updated_at = now()
  where id = d.id returning * into d;
  insert into wts_internal.staff_assistant_audit (person_id, action, tool, detail)
  values (v_person, 'exam_draft_submitted', 'exam_draft_submit', jsonb_build_object(
    'draft_id', d.id, 'submission_id', d.submission_id,
    'submission_version', d.submission_version));
  return jsonb_build_object('ok', true,
    'draft', wts_internal.staff_assistant_draft_json(d, false));
end $$;

-- A refused collation submission returns the draft to approved so the
-- teacher can fix the cause and submit the same approved content again.
create or replace function public.staff_assistant_exam_draft_mark_failed(
  p_session_id uuid, p_session_secret text, p_draft_id uuid, p_error text)
returns jsonb language plpgsql security definer
set search_path = pg_catalog, public, wts_internal as $$
declare v_actor jsonb; v_person uuid; d wts_internal.staff_assistant_exam_drafts%rowtype;
begin
  v_actor := wts_internal.staff_assistant_actor(p_session_id, p_session_secret);
  if coalesce((v_actor ->> 'ok')::boolean, false) is not true then return v_actor; end if;
  v_person := (v_actor ->> 'person_id')::uuid;
  select * into d from wts_internal.staff_assistant_exam_drafts
  where id = p_draft_id and person_id = v_person for update;
  if not found then return jsonb_build_object('ok', false, 'code', 'EXAM_DRAFT_NOT_FOUND'); end if;
  if d.status = 'submitting' then
    update wts_internal.staff_assistant_exam_drafts
    set status = 'approved', last_error = left(coalesce(p_error, ''), 300), updated_at = now()
    where id = d.id returning * into d;
  end if;
  return jsonb_build_object('ok', true,
    'draft', wts_internal.staff_assistant_draft_json(d, false));
end $$;

create or replace function public.staff_assistant_approval_claim(
  p_session_id uuid, p_session_secret text, p_token_hash text, p_kind text)
returns jsonb language plpgsql security definer
set search_path = pg_catalog, public, wts_internal as $$
declare
  v_actor jsonb; v_person uuid;
  a wts_internal.staff_assistant_approvals%rowtype;
begin
  v_actor := wts_internal.staff_assistant_actor(p_session_id, p_session_secret);
  if coalesce((v_actor ->> 'ok')::boolean, false) is not true then return v_actor; end if;
  v_person := (v_actor ->> 'person_id')::uuid;
  if coalesce(trim(p_token_hash), '') = '' then
    return jsonb_build_object('ok', false, 'code', 'APPROVAL_INVALID');
  end if;
  insert into wts_internal.staff_assistant_approvals (token_hash, person_id, kind)
  values (p_token_hash, v_person, left(coalesce(p_kind, ''), 80))
  on conflict (token_hash) do nothing
  returning * into a;
  if a.token_hash is not null then
    return jsonb_build_object('ok', true, 'claimed', true);
  end if;
  select * into a from wts_internal.staff_assistant_approvals
  where token_hash = p_token_hash;
  if a.person_id <> v_person then
    return jsonb_build_object('ok', false, 'code', 'APPROVAL_INVALID');
  end if;
  if a.status = 'completed' then
    return jsonb_build_object('ok', true, 'claimed', false,
      'already_completed', true, 'result', a.result);
  end if;
  return jsonb_build_object('ok', true, 'claimed', false, 'in_progress', true);
end $$;

create or replace function public.staff_assistant_approval_complete(
  p_session_id uuid, p_session_secret text, p_token_hash text, p_result jsonb)
returns jsonb language plpgsql security definer
set search_path = pg_catalog, public, wts_internal as $$
declare v_actor jsonb; v_person uuid;
begin
  v_actor := wts_internal.staff_assistant_actor(p_session_id, p_session_secret);
  if coalesce((v_actor ->> 'ok')::boolean, false) is not true then return v_actor; end if;
  v_person := (v_actor ->> 'person_id')::uuid;
  update wts_internal.staff_assistant_approvals
  set status = 'completed', result = coalesce(p_result, '{}'::jsonb),
      completed_at = now()
  where token_hash = p_token_hash and person_id = v_person;
  return jsonb_build_object('ok', true);
end $$;

revoke all on function wts_internal.staff_assistant_draft_json(
  wts_internal.staff_assistant_exam_drafts, boolean) from public, anon, authenticated;
revoke all on function
  public.staff_assistant_exam_draft_save(uuid, text, jsonb),
  public.staff_assistant_exam_draft_list(uuid, text),
  public.staff_assistant_exam_draft_read(uuid, text, uuid),
  public.staff_assistant_exam_draft_approve(uuid, text, uuid, text),
  public.staff_assistant_exam_draft_claim_submit(uuid, text, uuid, text),
  public.staff_assistant_exam_draft_mark_submitted(uuid, text, uuid, uuid, integer),
  public.staff_assistant_exam_draft_mark_failed(uuid, text, uuid, text),
  public.staff_assistant_approval_claim(uuid, text, text, text),
  public.staff_assistant_approval_complete(uuid, text, text, jsonb)
  from public, authenticated;
grant execute on function
  public.staff_assistant_exam_draft_save(uuid, text, jsonb),
  public.staff_assistant_exam_draft_list(uuid, text),
  public.staff_assistant_exam_draft_read(uuid, text, uuid),
  public.staff_assistant_exam_draft_approve(uuid, text, uuid, text),
  public.staff_assistant_exam_draft_claim_submit(uuid, text, uuid, text),
  public.staff_assistant_exam_draft_mark_submitted(uuid, text, uuid, uuid, integer),
  public.staff_assistant_exam_draft_mark_failed(uuid, text, uuid, text),
  public.staff_assistant_approval_claim(uuid, text, text, text),
  public.staff_assistant_approval_complete(uuid, text, text, jsonb)
  to anon, service_role;

notify pgrst, 'reload schema';
