-- Examination Collation Centre — submissions, deadlines, collation dashboard, extraction.
-- New tables only; no existing record, policy or term state is modified.

insert into public.school_portal_catalog(app_code, app_name, description, is_active, supports_login, default_roles)
values ('exam_collation', 'Examination Collation Centre', 'Question submission, cross-school collation dashboard and examination extraction', true, false, array['exam_officer'])
on conflict (app_code) do nothing;

create table if not exists public.exam_collation_deadlines (
  id uuid primary key default gen_random_uuid(),
  academic_session text not null,
  term_name text not null,
  category text not null check (category in ('CA1','CA2','Exam')),
  deadline_at timestamptz not null,
  set_by_person_id uuid references public.school_people(id) on delete set null,
  updated_at timestamptz not null default now(),
  unique (academic_session, term_name, category)
);

create table if not exists public.exam_collation_submissions (
  id uuid primary key default gen_random_uuid(),
  academic_session text not null,
  term_name text not null,
  class_key text not null,
  subject_index integer not null,
  category text not null check (category in ('CA1','CA2','Exam')),
  teacher_person_id uuid not null references public.school_people(id) on delete restrict,
  teacher_name text not null default '',
  class_label text not null default '',
  subject_name text not null default '',
  input_method text not null check (input_method in ('text','docx','pdf')),
  file_path text,
  file_name text,
  file_size bigint,
  text_content text,
  submitted_at timestamptz not null default now(),
  submitted_date_lagos date not null default ((now() at time zone 'Africa/Lagos')::date),
  late boolean not null default false,
  version integer not null default 1,
  unlocked boolean not null default false,
  unlocked_at timestamptz,
  unlocked_by_person_id uuid references public.school_people(id) on delete set null,
  vetting_status text not null default 'pending' check (vetting_status in ('pending','vetted','returned')),
  vetting_note text,
  vetted_by_person_id uuid references public.school_people(id) on delete set null,
  vetted_at timestamptz,
  updated_at timestamptz not null default now(),
  unique (academic_session, term_name, class_key, subject_index, category)
);

create table if not exists public.exam_collation_submission_versions (
  id uuid primary key default gen_random_uuid(),
  submission_id uuid not null references public.exam_collation_submissions(id) on delete cascade,
  version integer not null,
  input_method text not null check (input_method in ('text','docx','pdf')),
  file_path text,
  file_name text,
  file_size bigint,
  text_content text,
  teacher_person_id uuid references public.school_people(id) on delete set null,
  teacher_name text not null default '',
  submitted_at timestamptz not null default now(),
  late boolean not null default false,
  unique (submission_id, version)
);

create table if not exists public.exam_collation_audit_log (
  id bigserial primary key,
  created_at timestamptz not null default now(),
  actor_person_id uuid,
  actor_name text not null default '',
  action text not null,
  academic_session text,
  term_name text,
  submission_id uuid,
  class_key text,
  subject_index integer,
  category text,
  detail jsonb not null default '{}'::jsonb
);

create index if not exists exam_collation_submissions_slot_idx
  on public.exam_collation_submissions(academic_session, term_name, class_key, subject_index, category);
create index if not exists exam_collation_audit_created_idx on public.exam_collation_audit_log(created_at desc);
create index if not exists exam_collation_audit_action_idx on public.exam_collation_audit_log(action);

alter table public.exam_collation_deadlines enable row level security;
alter table public.exam_collation_submissions enable row level security;
alter table public.exam_collation_submission_versions enable row level security;
alter table public.exam_collation_audit_log enable row level security;

insert into storage.buckets (id, name, public)
values ('exam-collation', 'exam-collation', false)
on conflict (id) do nothing;

drop policy if exists "exam collation files are read by the site" on storage.objects;
create policy "exam collation files are read by the site"
  on storage.objects for select to anon
  using (bucket_id = 'exam-collation');

drop policy if exists "exam collation files are written by the site" on storage.objects;
create policy "exam collation files are written by the site"
  on storage.objects for insert to anon
  with check (bucket_id = 'exam-collation');

-- Example 2nd Term CA dates supplied by the owner. Management can change them in the module.
insert into public.exam_collation_deadlines (academic_session, term_name, category, deadline_at)
values
  ('2026/2027', '2nd Term', 'CA1', (date '2027-01-20' + time '23:59:59') at time zone 'Africa/Lagos'),
  ('2026/2027', '2nd Term', 'CA2', (date '2027-02-02' + time '23:59:59') at time zone 'Africa/Lagos')
on conflict (academic_session, term_name, category) do nothing;

create or replace function wts_internal.exam_collation_actor(p_session_id uuid, p_session_secret text)
returns jsonb
language plpgsql
security definer
set search_path = public, wts_internal
as $$
declare
  ctx jsonb;
  who uuid;
  cal jsonb;
  prof record;
  mgmt boolean := false;
  off boolean := false;
  v_portfolio text;
begin
  ctx := public.school_identity_session_validate(p_session_id, p_session_secret, 'staff_self_service');
  if coalesce((ctx ->> 'ok')::boolean, false) is not true then
    return jsonb_build_object('ok', false, 'code', coalesce(ctx ->> 'code', 'STAFF_SESSION_REQUIRED'));
  end if;
  who := (ctx ->> 'person_id')::uuid;
  cal := public.school_academic_current();
  select full_name, staff_number, designation into prof
  from public.staff_attendance_profiles where central_person_id = who limit 1;

  if exists (
    select 1 from public.school_people p
    where p.id = who and p.person_status = 'active' and p.institutional_classification = 'proprietor'
  ) then
    mgmt := true;
  end if;

  select c.portfolio_name into v_portfolio
  from public.school_portfolio_assignments a
  join public.school_portfolio_catalog c on c.portfolio_code = a.portfolio_code
  where a.holder_person_id = who and a.assignment_status = 'active'
    and coalesce(a.academic_session, cal ->> 'academic_session') = cal ->> 'academic_session'
    and (c.portfolio_name = 'Vice Principal' or a.office_name = 'Vice Principal')
  limit 1;
  if v_portfolio is not null then mgmt := true; end if;

  if exists (
    select 1 from public.school_access_grants g
    where g.person_id = who and g.app_code = 'exam_collation' and g.grant_status = 'active'
      and (g.valid_from is null or g.valid_from <= now())
      and (g.valid_until is null or g.valid_until > now())
      and 'exam_collation.manage' = any(g.permissions)
  ) then
    off := true;
  end if;

  return jsonb_build_object(
    'ok', true,
    'person_id', who,
    'full_name', coalesce(prof.full_name, 'Staff member'),
    'staff_number', coalesce(prof.staff_number, ''),
    'designation', coalesce(nullif(trim(coalesce(prof.designation,'')),''), v_portfolio, case when mgmt then 'Management' else 'Staff' end),
    'academic_session', cal ->> 'academic_session',
    'term', cal ->> 'term',
    'term_status', cal ->> 'term_status',
    'is_management', mgmt,
    'is_exam_officer', off,
    'can_manage', mgmt or off,
    'can_extract', mgmt or off
  );
end $$;

create or replace function wts_internal.exam_collation_teacher_subjects(p_person uuid, p_session text, p_term text)
returns table (class_key text, class_label text, class_sort integer, subject_index integer, subject_name text)
language sql
stable
security definer
set search_path = public, wts_internal
as $$
  select distinct on (a.class_key, a.subject_index)
    a.class_key,
    coalesce(c.display_name, a.class_key) as class_label,
    coalesce(c.sort_order, 999) as class_sort,
    a.subject_index,
    coalesce(rc.subject_name, 'Subject ' || a.subject_index) as subject_name
  from public.school_staff_subject_allocations a
  left join public.school_classes c on c.class_key = a.class_key
  left join public.result_subject_catalog rc on rc.class_key = a.class_key and rc.subject_index = a.subject_index
  where a.person_id = p_person
    and a.allocation_status = 'active'
    and a.effective_from <= now()
    and (a.effective_until is null or a.effective_until > now())
    and coalesce(a.academic_session, p_session) = p_session
    and coalesce(a.term_name, p_term) = p_term
  order by a.class_key, a.subject_index, a.effective_from desc
$$;

create or replace function wts_internal.exam_collation_log(
  p_actor jsonb, p_action text, p_session text, p_term text, p_submission uuid,
  p_class_key text, p_subject_index integer, p_category text, p_detail jsonb
) returns void
language sql
security definer
set search_path = public, wts_internal
as $$
  insert into public.exam_collation_audit_log(
    actor_person_id, actor_name, action, academic_session, term_name, submission_id,
    class_key, subject_index, category, detail
  ) values (
    nullif(p_actor ->> 'person_id','')::uuid, coalesce(p_actor ->> 'full_name',''), p_action,
    p_session, p_term, p_submission, p_class_key, p_subject_index, p_category, coalesce(p_detail, '{}'::jsonb)
  );
$$;

create or replace function public.exam_collation_me(p_session_id uuid, p_session_secret text)
returns jsonb
language plpgsql
security definer
set search_path = public, wts_internal
as $$
declare
  actor jsonb;
  yr text;
  tm text;
  items jsonb;
begin
  actor := wts_internal.exam_collation_actor(p_session_id, p_session_secret);
  if coalesce((actor ->> 'ok')::boolean, false) is not true then return actor; end if;
  yr := actor ->> 'academic_session';
  tm := actor ->> 'term';

  with mine as (
    select * from wts_internal.exam_collation_teacher_subjects((actor ->> 'person_id')::uuid, yr, tm)
  ), deadline_rows as (
    select * from public.exam_collation_deadlines where academic_session = yr and term_name = tm
  ), slots as (
    select m.*, cat.category,
      dl.deadline_at,
      s.id as submission_id, s.teacher_name, s.submitted_at, s.submitted_date_lagos,
      s.input_method, s.file_name, s.version, s.late, s.vetting_status, s.vetting_note,
      s.unlocked, s.text_content,
      (dl.deadline_at is not null and now() >= dl.deadline_at and s.id is not null
        and not s.unlocked and s.vetting_status <> 'returned') as locked,
      (dl.deadline_at is not null and now() >= dl.deadline_at) as deadline_reached
    from mine m
    cross join (values ('CA1'), ('CA2'), ('Exam')) cat(category)
    left join deadline_rows dl on dl.category = cat.category
    left join public.exam_collation_submissions s
      on s.academic_session = yr and s.term_name = tm
      and s.class_key = m.class_key and s.subject_index = m.subject_index and s.category = cat.category
  )
  select coalesce(jsonb_agg(jsonb_build_object(
    'class_key', x.class_key,
    'class_label', x.class_label,
    'subject_index', x.subject_index,
    'subject_name', x.subject_name,
    'category', x.category,
    'deadline_at', x.deadline_at,
    'deadline_reached', coalesce(x.deadline_reached, false),
    'locked', coalesce(x.locked, false),
    'can_submit', (x.submission_id is null or not coalesce(x.locked, false)),
    'submission', case when x.submission_id is null then null else jsonb_build_object(
      'id', x.submission_id,
      'teacher_name', x.teacher_name,
      'submitted_at', x.submitted_at,
      'submitted_date', x.submitted_date_lagos,
      'input_method', x.input_method,
      'file_name', x.file_name,
      'version', x.version,
      'late', x.late,
      'vetting_status', x.vetting_status,
      'vetting_note', x.vetting_note,
      'unlocked', x.unlocked,
      'text_content', case when x.input_method = 'text' then x.text_content else null end,
      'versions', (
        select coalesce(jsonb_agg(jsonb_build_object(
          'version', v.version, 'input_method', v.input_method, 'file_name', v.file_name,
          'submitted_at', v.submitted_at, 'late', v.late, 'teacher_name', v.teacher_name,
          'text_content', case when v.input_method = 'text' then v.text_content else null end
        ) order by v.version desc), '[]'::jsonb)
        from public.exam_collation_submission_versions v where v.submission_id = x.submission_id
      )
    ) end
  ) order by x.class_sort, x.class_key, x.subject_index,
    array_position(array['CA1','CA2','Exam'], x.category)), '[]'::jsonb)
  into items from slots x;

  return jsonb_build_object(
    'ok', true,
    'actor', actor,
    'academic_session', yr,
    'term', tm,
    'deadlines', (select coalesce(jsonb_agg(jsonb_build_object('category', category, 'deadline_at', deadline_at) order by array_position(array['CA1','CA2','Exam'], category)), '[]'::jsonb) from public.exam_collation_deadlines where academic_session = yr and term_name = tm),
    'subjects', items
  );
end $$;

create or replace function public.exam_collation_dashboard(p_session_id uuid, p_session_secret text)
returns jsonb
language plpgsql
security definer
set search_path = public, wts_internal
as $$
declare
  actor jsonb;
  yr text;
  tm text;
  rows jsonb;
begin
  actor := wts_internal.exam_collation_actor(p_session_id, p_session_secret);
  if coalesce((actor ->> 'ok')::boolean, false) is not true then return actor; end if;
  yr := actor ->> 'academic_session';
  tm := actor ->> 'term';

  with base as (
    select c.class_key, coalesce(sc.display_name, c.class_key) as class_label,
      coalesce(sc.sort_order, 999) as class_sort, c.subject_index, c.subject_name,
      t.teacher_name, t.teacher_ids
    from public.result_subject_catalog c
    join public.school_classes sc on sc.class_key = c.class_key and sc.is_active
    left join lateral (
      select string_agg(distinct coalesce(p.full_name, 'Staff member'), ', ' order by coalesce(p.full_name, 'Staff member')) as teacher_name,
             array_agg(distinct a.person_id) as teacher_ids
      from public.school_staff_subject_allocations a
      left join public.staff_attendance_profiles p on p.central_person_id = a.person_id
      where a.class_key = c.class_key and a.subject_index = c.subject_index
        and a.allocation_status = 'active' and a.effective_from <= now()
        and (a.effective_until is null or a.effective_until > now())
        and coalesce(a.academic_session, yr) = yr and coalesce(a.term_name, tm) = tm
    ) t on true
    where c.active
  )
  select coalesce(jsonb_agg(jsonb_build_object(
    'class_key', b.class_key, 'class_label', b.class_label,
    'subject_index', b.subject_index, 'subject_name', b.subject_name,
    'teacher_name', b.teacher_name,
    'unallocated', b.teacher_name is null,
    'cells', jsonb_build_object(
      'CA1', (select jsonb_build_object('status', case when s.vetting_status = 'returned' then 'returned' else 'submitted' end, 'submitted_at', s.submitted_at, 'submitted_date', s.submitted_date_lagos, 'teacher_name', s.teacher_name, 'late', s.late, 'vetting_status', s.vetting_status, 'vetting_note', s.vetting_note, 'unlocked', s.unlocked, 'submission_id', s.id) from public.exam_collation_submissions s where s.academic_session = yr and s.term_name = tm and s.class_key = b.class_key and s.subject_index = b.subject_index and s.category = 'CA1'),
      'CA2', (select jsonb_build_object('status', case when s.vetting_status = 'returned' then 'returned' else 'submitted' end, 'submitted_at', s.submitted_at, 'submitted_date', s.submitted_date_lagos, 'teacher_name', s.teacher_name, 'late', s.late, 'vetting_status', s.vetting_status, 'vetting_note', s.vetting_note, 'unlocked', s.unlocked, 'submission_id', s.id) from public.exam_collation_submissions s where s.academic_session = yr and s.term_name = tm and s.class_key = b.class_key and s.subject_index = b.subject_index and s.category = 'CA2'),
      'Exam', (select jsonb_build_object('status', case when s.vetting_status = 'returned' then 'returned' else 'submitted' end, 'submitted_at', s.submitted_at, 'submitted_date', s.submitted_date_lagos, 'teacher_name', s.teacher_name, 'late', s.late, 'vetting_status', s.vetting_status, 'vetting_note', s.vetting_note, 'unlocked', s.unlocked, 'submission_id', s.id) from public.exam_collation_submissions s where s.academic_session = yr and s.term_name = tm and s.class_key = b.class_key and s.subject_index = b.subject_index and s.category = 'Exam')
    )
  ) order by b.class_sort, b.class_key, b.subject_index), '[]'::jsonb)
  into rows from base b;

  return jsonb_build_object(
    'ok', true, 'actor', actor, 'academic_session', yr, 'term', tm,
    'deadlines', (select coalesce(jsonb_agg(jsonb_build_object('category', category, 'deadline_at', deadline_at) order by array_position(array['CA1','CA2','Exam'], category)), '[]'::jsonb) from public.exam_collation_deadlines where academic_session = yr and term_name = tm),
    'rows', rows
  );
end $$;

create or replace function public.exam_collation_submit(p_session_id uuid, p_session_secret text, p_payload jsonb)
returns jsonb
language plpgsql
security definer
set search_path = public, wts_internal
as $$
declare
  actor jsonb;
  yr text;
  tm text;
  who uuid;
  v_class text := nullif(trim(coalesce(p_payload ->> 'class_key','')), '');
  v_subject integer;
  v_category text := trim(coalesce(p_payload ->> 'category',''));
  v_method text := lower(trim(coalesce(p_payload ->> 'input_method','')));
  v_text text := nullif(trim(coalesce(p_payload ->> 'text_content','')), '');
  v_file_path text := nullif(trim(coalesce(p_payload ->> 'file_path','')), '');
  v_file_name text := nullif(trim(coalesce(p_payload ->> 'file_name','')), '');
  v_file_size bigint := nullif(p_payload ->> 'file_size','')::bigint;
  dl timestamptz;
  existing public.exam_collation_submissions%rowtype;
  sub public.exam_collation_submissions%rowtype;
  alloc record;
  now_ts timestamptz := now();
  is_late boolean := false;
  v_version integer;
  v_action text;
begin
  actor := wts_internal.exam_collation_actor(p_session_id, p_session_secret);
  if coalesce((actor ->> 'ok')::boolean, false) is not true then return actor; end if;
  yr := actor ->> 'academic_session';
  tm := actor ->> 'term';
  who := (actor ->> 'person_id')::uuid;

  if v_category not in ('CA1','CA2','Exam') then
    return jsonb_build_object('ok', false, 'code', 'INVALID_CATEGORY');
  end if;
  begin v_subject := (p_payload ->> 'subject_index')::integer; exception when others then return jsonb_build_object('ok', false, 'code', 'INVALID_SUBJECT'); end;
  if v_class is null or v_subject is null then return jsonb_build_object('ok', false, 'code', 'INVALID_SLOT'); end if;

  select * into alloc from wts_internal.exam_collation_teacher_subjects(who, yr, tm) t
  where t.class_key = v_class and t.subject_index = v_subject limit 1;
  if not found then return jsonb_build_object('ok', false, 'code', 'NOT_ALLOCATED'); end if;

  if v_method not in ('text','docx','pdf') then return jsonb_build_object('ok', false, 'code', 'INVALID_METHOD'); end if;
  if v_method = 'text' and (v_text is null or length(v_text) = 0) then
    return jsonb_build_object('ok', false, 'code', 'CONTENT_REQUIRED');
  end if;
  if v_method in ('docx','pdf') and (v_file_path is null or v_file_name is null) then
    return jsonb_build_object('ok', false, 'code', 'FILE_REQUIRED');
  end if;
  if v_method = 'docx' and lower(v_file_name) !~ '\.docx$' then
    return jsonb_build_object('ok', false, 'code', 'INVALID_FILE_TYPE');
  end if;
  if v_method = 'pdf' and lower(v_file_name) !~ '\.pdf$' then
    return jsonb_build_object('ok', false, 'code', 'INVALID_FILE_TYPE');
  end if;
  v_text := left(v_text, 200000);

  select deadline_at into dl from public.exam_collation_deadlines
  where academic_session = yr and term_name = tm and category = v_category;
  is_late := dl is not null and now_ts >= dl;

  select * into existing from public.exam_collation_submissions
  where academic_session = yr and term_name = tm and class_key = v_class and subject_index = v_subject and category = v_category
  for update;

  if found then
    if dl is not null and now_ts >= dl and not existing.unlocked and existing.vetting_status <> 'returned' then
      return jsonb_build_object('ok', false, 'code', 'SLOT_LOCKED');
    end if;
    v_version := existing.version + 1;
    v_action := 'replacement';
    update public.exam_collation_submissions set
      teacher_person_id = who,
      teacher_name = actor ->> 'full_name',
      class_label = alloc.class_label,
      subject_name = alloc.subject_name,
      input_method = v_method,
      file_path = v_file_path,
      file_name = v_file_name,
      file_size = v_file_size,
      text_content = case when v_method = 'text' then v_text else null end,
      submitted_at = now_ts,
      submitted_date_lagos = (now_ts at time zone 'Africa/Lagos')::date,
      late = is_late,
      version = v_version,
      unlocked = false,
      unlocked_at = null,
      unlocked_by_person_id = null,
      vetting_status = 'pending',
      vetting_note = null,
      vetted_by_person_id = null,
      vetted_at = null,
      updated_at = now_ts
    where id = existing.id returning * into sub;
  else
    v_version := 1;
    v_action := 'upload';
    insert into public.exam_collation_submissions(
      academic_session, term_name, class_key, subject_index, category,
      teacher_person_id, teacher_name, class_label, subject_name,
      input_method, file_path, file_name, file_size, text_content,
      submitted_at, submitted_date_lagos, late, version
    ) values (
      yr, tm, v_class, v_subject, v_category,
      who, actor ->> 'full_name', alloc.class_label, alloc.subject_name,
      v_method, v_file_path, v_file_name, v_file_size,
      case when v_method = 'text' then v_text else null end,
      now_ts, (now_ts at time zone 'Africa/Lagos')::date, is_late, 1
    ) returning * into sub;
  end if;

  insert into public.exam_collation_submission_versions(
    submission_id, version, input_method, file_path, file_name, file_size, text_content,
    teacher_person_id, teacher_name, submitted_at, late
  ) values (
    sub.id, v_version, v_method, v_file_path, v_file_name, v_file_size,
    case when v_method = 'text' then v_text else null end,
    who, actor ->> 'full_name', now_ts, is_late
  );

  perform wts_internal.exam_collation_log(actor, v_action, yr, tm, sub.id, v_class, v_subject, v_category,
    jsonb_build_object('version', v_version, 'input_method', v_method, 'file_name', v_file_name, 'late', is_late));

  return jsonb_build_object('ok', true, 'submission_id', sub.id, 'version', v_version, 'late', is_late, 'vetting_status', sub.vetting_status);
end $$;

create or replace function public.exam_collation_manage(p_session_id uuid, p_session_secret text, p_action text, p_payload jsonb)
returns jsonb
language plpgsql
security definer
set search_path = public, wts_internal
as $$
declare
  actor jsonb;
  yr text;
  tm text;
  who uuid;
  act text := lower(trim(coalesce(p_action,'')));
  v_id uuid;
  v_sub public.exam_collation_submissions%rowtype;
  v_target uuid;
  v_term text;
  v_date date;
  v_cat text;
  v_decision text;
  v_note text;
  v_ts timestamptz;
begin
  actor := wts_internal.exam_collation_actor(p_session_id, p_session_secret);
  if coalesce((actor ->> 'ok')::boolean, false) is not true then return actor; end if;
  if coalesce((actor ->> 'can_manage')::boolean, false) is not true then
    return jsonb_build_object('ok', false, 'code', 'FORBIDDEN');
  end if;
  yr := actor ->> 'academic_session';
  tm := actor ->> 'term';
  who := (actor ->> 'person_id')::uuid;

  if act = 'set_deadline' then
    v_cat := trim(coalesce(p_payload ->> 'category',''));
    if v_cat not in ('CA1','CA2','Exam') then return jsonb_build_object('ok', false, 'code', 'INVALID_CATEGORY'); end if;
    v_term := coalesce(nullif(trim(coalesce(p_payload ->> 'term_name','')), ''), tm);
    begin v_date := (p_payload ->> 'deadline_date')::date; exception when others then return jsonb_build_object('ok', false, 'code', 'INVALID_DATE'); end;
    if v_date is null then return jsonb_build_object('ok', false, 'code', 'INVALID_DATE'); end if;
    v_ts := (v_date + time '23:59:59') at time zone 'Africa/Lagos';
    insert into public.exam_collation_deadlines(academic_session, term_name, category, deadline_at, set_by_person_id, updated_at)
    values (yr, v_term, v_cat, v_ts, who, now())
    on conflict (academic_session, term_name, category)
    do update set deadline_at = excluded.deadline_at, set_by_person_id = excluded.set_by_person_id, updated_at = now();
    perform wts_internal.exam_collation_log(actor, 'deadline_set', yr, v_term, null, null, null, v_cat,
      jsonb_build_object('deadline_date', v_date, 'deadline_at', v_ts));
    return jsonb_build_object('ok', true, 'term_name', v_term, 'category', v_cat, 'deadline_at', v_ts);
  end if;

  if act in ('vet','unlock') then
    begin v_id := (p_payload ->> 'submission_id')::uuid; exception when others then return jsonb_build_object('ok', false, 'code', 'INVALID_SUBMISSION'); end;
    if v_id is null then return jsonb_build_object('ok', false, 'code', 'INVALID_SUBMISSION'); end if;
    select * into v_sub from public.exam_collation_submissions where id = v_id for update;
    if not found then return jsonb_build_object('ok', false, 'code', 'SUBMISSION_NOT_FOUND'); end if;

    if act = 'vet' then
      v_decision := lower(trim(coalesce(p_payload ->> 'decision','')));
      v_note := nullif(trim(coalesce(p_payload ->> 'note','')), '');
      if v_decision not in ('vetted','returned') then return jsonb_build_object('ok', false, 'code', 'INVALID_DECISION'); end if;
      if v_decision = 'returned' and v_note is null then return jsonb_build_object('ok', false, 'code', 'NOTE_REQUIRED'); end if;
      update public.exam_collation_submissions set
        vetting_status = v_decision,
        vetting_note = v_note,
        vetted_by_person_id = who,
        vetted_at = now(),
        unlocked = (v_decision = 'returned'),
        unlocked_at = case when v_decision = 'returned' then now() else unlocked_at end,
        unlocked_by_person_id = case when v_decision = 'returned' then who else unlocked_by_person_id end,
        updated_at = now()
      where id = v_id;
      perform wts_internal.exam_collation_log(actor, case when v_decision = 'returned' then 'returns' else 'vetting' end,
        v_sub.academic_session, v_sub.term_name, v_sub.id, v_sub.class_key, v_sub.subject_index, v_sub.category,
        jsonb_build_object('decision', v_decision, 'note', v_note));
      return jsonb_build_object('ok', true, 'vetting_status', v_decision, 'note', v_note);
    end if;

    v_note := nullif(trim(coalesce(p_payload ->> 'note','')), '');
    update public.exam_collation_submissions set
      unlocked = true,
      unlocked_at = now(),
      unlocked_by_person_id = who,
      vetting_status = case when vetting_status = 'vetted' then 'pending' else vetting_status end,
      updated_at = now()
    where id = v_id;
    perform wts_internal.exam_collation_log(actor, 'unlock', v_sub.academic_session, v_sub.term_name, v_sub.id,
      v_sub.class_key, v_sub.subject_index, v_sub.category, jsonb_build_object('note', v_note));
    return jsonb_build_object('ok', true, 'unlocked', true);
  end if;

  if act in ('grant_officer','revoke_officer') then
    begin v_target := (p_payload ->> 'person_id')::uuid; exception when others then return jsonb_build_object('ok', false, 'code', 'INVALID_PERSON'); end;
    if v_target is null or not exists (select 1 from public.school_people where id = v_target) then
      return jsonb_build_object('ok', false, 'code', 'INVALID_PERSON');
    end if;
    if act = 'grant_officer' then
      insert into public.school_access_grants(person_id, app_code, access_role, permissions, grant_status, valid_from, granted_by_person_id, reason, created_at, updated_at)
      values (v_target, 'exam_collation', 'exam_officer', array['exam_collation.manage'], 'active', now(), who, coalesce(nullif(trim(coalesce(p_payload ->> 'reason','')), ''), 'Exam collation officer'), now(), now())
      on conflict (person_id, app_code) do update set
        access_role = excluded.access_role, permissions = excluded.permissions, grant_status = 'active',
        valid_from = now(), valid_until = null, granted_by_person_id = excluded.granted_by_person_id,
        revoked_by_person_id = null, revoked_at = null, revocation_reason = null,
        reason = excluded.reason, updated_at = now();
      perform wts_internal.exam_collation_log(actor, 'officer_grant', yr, tm, null, null, null, null, jsonb_build_object('person_id', v_target));
      return jsonb_build_object('ok', true, 'person_id', v_target, 'exam_officer', true);
    else
      update public.school_access_grants set grant_status = 'revoked', revoked_at = now(), revoked_by_person_id = who,
        revocation_reason = coalesce(nullif(trim(coalesce(p_payload ->> 'reason','')), ''), 'Exam collation officer removed'), updated_at = now()
      where person_id = v_target and app_code = 'exam_collation';
      perform wts_internal.exam_collation_log(actor, 'officer_revoke', yr, tm, null, null, null, null, jsonb_build_object('person_id', v_target));
      return jsonb_build_object('ok', true, 'person_id', v_target, 'exam_officer', false);
    end if;
  end if;

  return jsonb_build_object('ok', false, 'code', 'UNKNOWN_ACTION');
end $$;

create or replace function public.exam_collation_setup(p_session_id uuid, p_session_secret text)
returns jsonb
language plpgsql
security definer
set search_path = public, wts_internal
as $$
declare
  actor jsonb;
  yr text;
  tm text;
begin
  actor := wts_internal.exam_collation_actor(p_session_id, p_session_secret);
  if coalesce((actor ->> 'ok')::boolean, false) is not true then return actor; end if;
  if coalesce((actor ->> 'can_manage')::boolean, false) is not true then
    return jsonb_build_object('ok', false, 'code', 'FORBIDDEN');
  end if;
  yr := actor ->> 'academic_session';
  tm := actor ->> 'term';
  return jsonb_build_object(
    'ok', true,
    'actor', actor,
    'academic_session', yr,
    'term', tm,
    'terms', (select coalesce(jsonb_agg(jsonb_build_object('session', academic_session, 'term', term_name, 'status', term_status)
      order by academic_session desc, array_position(array['1st Term','2nd Term','3rd Term'], term_name)), '[]'::jsonb)
      from public.school_academic_terms where academic_session = yr),
    'deadlines', (select coalesce(jsonb_agg(jsonb_build_object('session', academic_session, 'term', term_name, 'category', category, 'deadline_at', deadline_at)
      order by term_name, array_position(array['CA1','CA2','Exam'], category)), '[]'::jsonb)
      from public.exam_collation_deadlines where academic_session = yr),
    'officers', (select coalesce(jsonb_agg(jsonb_build_object('person_id', g.person_id, 'full_name', coalesce(p.full_name, 'Staff member'), 'staff_number', coalesce(p.staff_number,''), 'designation', coalesce(p.designation,'')))
      order by p.full_name), '[]'::jsonb)
      from public.school_access_grants g left join public.staff_attendance_profiles p on p.central_person_id = g.person_id
      where g.app_code = 'exam_collation' and g.grant_status = 'active'),
    'staff', (select coalesce(jsonb_agg(jsonb_build_object('person_id', p.central_person_id, 'staff_id', p.id, 'full_name', p.full_name, 'staff_number', coalesce(p.staff_number,''), 'designation', coalesce(p.designation, p.staff_category, 'Staff')))
      order by p.full_name), '[]'::jsonb)
      from public.staff_attendance_profiles p
      where p.central_person_id is not null and coalesce(p.employment_status,'active') = 'active' and coalesce(p.registration_status,'active') = 'active'
    )
  );
end $$;

create or replace function public.exam_collation_extraction_data(p_session_id uuid, p_session_secret text)
returns jsonb
language plpgsql
security definer
set search_path = public, wts_internal
as $$
declare
  actor jsonb;
  yr text;
  tm text;
  subjects jsonb;
  submissions jsonb;
begin
  actor := wts_internal.exam_collation_actor(p_session_id, p_session_secret);
  if coalesce((actor ->> 'ok')::boolean, false) is not true then return actor; end if;
  if coalesce((actor ->> 'can_extract')::boolean, false) is not true then
    return jsonb_build_object('ok', false, 'code', 'FORBIDDEN');
  end if;
  yr := actor ->> 'academic_session';
  tm := actor ->> 'term';

  with base as (
    select c.class_key, coalesce(sc.display_name, c.class_key) as class_label,
      coalesce(sc.sort_order, 999) as class_sort, c.subject_index, c.subject_name,
      t.teacher_name
    from public.result_subject_catalog c
    join public.school_classes sc on sc.class_key = c.class_key and sc.is_active
    left join lateral (
      select string_agg(distinct coalesce(p.full_name, 'Staff member'), ', ' order by coalesce(p.full_name, 'Staff member')) as teacher_name
      from public.school_staff_subject_allocations a
      left join public.staff_attendance_profiles p on p.central_person_id = a.person_id
      where a.class_key = c.class_key and a.subject_index = c.subject_index
        and a.allocation_status = 'active' and a.effective_from <= now()
        and (a.effective_until is null or a.effective_until > now())
        and coalesce(a.academic_session, yr) = yr and coalesce(a.term_name, tm) = tm
    ) t on true
    where c.active
  )
  select coalesce(jsonb_agg(jsonb_build_object('class_key', class_key, 'class_label', class_label, 'subject_index', subject_index, 'subject_name', subject_name, 'teacher_name', teacher_name) order by class_sort, class_key, subject_index), '[]'::jsonb)
  into subjects from base;

  select coalesce(jsonb_agg(jsonb_build_object(
    'id', s.id, 'class_key', s.class_key, 'class_label', s.class_label,
    'subject_index', s.subject_index, 'subject_name', s.subject_name, 'category', s.category,
    'teacher_person_id', s.teacher_person_id, 'teacher_name', s.teacher_name,
    'input_method', s.input_method, 'file_path', s.file_path, 'file_name', s.file_name, 'file_size', s.file_size,
    'text_content', s.text_content, 'submitted_at', s.submitted_at, 'late', s.late,
    'vetting_status', s.vetting_status, 'version', s.version, 'unlocked', s.unlocked
  ) order by s.class_key, s.subject_index, s.category), '[]'::jsonb)
  into submissions
  from public.exam_collation_submissions s
  where s.academic_session = yr and s.term_name = tm;

  return jsonb_build_object(
    'ok', true, 'actor', actor, 'academic_session', yr, 'term', tm,
    'deadlines', (select coalesce(jsonb_agg(jsonb_build_object('category', category, 'deadline_at', deadline_at) order by array_position(array['CA1','CA2','Exam'], category)), '[]'::jsonb) from public.exam_collation_deadlines where academic_session = yr and term_name = tm),
    'subjects', subjects, 'submissions', submissions
  );
end $$;

create or replace function public.exam_collation_file(p_session_id uuid, p_session_secret text, p_submission_id uuid, p_version integer default null)
returns jsonb
language plpgsql
security definer
set search_path = public, wts_internal
as $$
declare
  actor jsonb;
  sub public.exam_collation_submissions%rowtype;
  ver public.exam_collation_submission_versions%rowtype;
  out_path text; out_name text; out_method text; out_text text; out_version integer;
begin
  actor := wts_internal.exam_collation_actor(p_session_id, p_session_secret);
  if coalesce((actor ->> 'ok')::boolean, false) is not true then return actor; end if;
  select * into sub from public.exam_collation_submissions where id = p_submission_id;
  if not found then return jsonb_build_object('ok', false, 'code', 'SUBMISSION_NOT_FOUND'); end if;
  if sub.teacher_person_id::text <> actor ->> 'person_id' and coalesce((actor ->> 'can_extract')::boolean, false) is not true then
    return jsonb_build_object('ok', false, 'code', 'FORBIDDEN');
  end if;
  if p_version is not null then
    select * into ver from public.exam_collation_submission_versions where submission_id = p_submission_id and version = p_version;
    if not found then return jsonb_build_object('ok', false, 'code', 'VERSION_NOT_FOUND'); end if;
    out_path := ver.file_path; out_name := ver.file_name; out_method := ver.input_method;
    out_text := ver.text_content; out_version := ver.version;
  else
    out_path := sub.file_path; out_name := sub.file_name; out_method := sub.input_method;
    out_text := sub.text_content; out_version := sub.version;
  end if;
  if out_method in ('docx','pdf') and out_path is not null then
    perform wts_internal.exam_collation_log(actor, 'downloads', sub.academic_session, sub.term_name, sub.id,
      sub.class_key, sub.subject_index, sub.category,
      jsonb_build_object('kind', 'submission_file', 'version', out_version, 'file_name', out_name));
  end if;
  return jsonb_build_object('ok', true, 'submission_id', sub.id, 'version', out_version,
    'input_method', out_method, 'file_path', out_path, 'file_name', out_name, 'text_content', out_text,
    'teacher_name', sub.teacher_name, 'class_label', sub.class_label, 'subject_name', sub.subject_name, 'category', sub.category);
end $$;

create or replace function public.exam_collation_submission_detail(p_session_id uuid, p_session_secret text, p_submission_id uuid)
returns jsonb
language plpgsql
security definer
set search_path = public, wts_internal
as $$
declare
  actor jsonb;
  sub public.exam_collation_submissions%rowtype;
begin
  actor := wts_internal.exam_collation_actor(p_session_id, p_session_secret);
  if coalesce((actor ->> 'ok')::boolean, false) is not true then return actor; end if;
  select * into sub from public.exam_collation_submissions where id = p_submission_id;
  if not found then return jsonb_build_object('ok', false, 'code', 'SUBMISSION_NOT_FOUND'); end if;
  if sub.teacher_person_id::text <> actor ->> 'person_id' and coalesce((actor ->> 'can_extract')::boolean, false) is not true then
    return jsonb_build_object('ok', false, 'code', 'FORBIDDEN');
  end if;
  return jsonb_build_object('ok', true, 'submission', jsonb_build_object(
    'id', sub.id, 'class_key', sub.class_key, 'class_label', sub.class_label,
    'subject_index', sub.subject_index, 'subject_name', sub.subject_name, 'category', sub.category,
    'teacher_name', sub.teacher_name, 'teacher_person_id', sub.teacher_person_id,
    'input_method', sub.input_method, 'file_name', sub.file_name, 'file_path', sub.file_path,
    'text_content', sub.text_content, 'submitted_at', sub.submitted_at, 'submitted_date', sub.submitted_date_lagos,
    'late', sub.late, 'version', sub.version, 'unlocked', sub.unlocked, 'vetting_status', sub.vetting_status,
    'vetting_note', sub.vetting_note, 'vetted_at', sub.vetted_at,
    'versions', (select coalesce(jsonb_agg(jsonb_build_object(
      'version', v.version, 'input_method', v.input_method, 'file_name', v.file_name,
      'text_content', v.text_content, 'submitted_at', v.submitted_at, 'late', v.late, 'teacher_name', v.teacher_name
    ) order by v.version desc), '[]'::jsonb) from public.exam_collation_submission_versions v where v.submission_id = sub.id)
  ));
end $$;

create or replace function public.exam_collation_log_download(p_session_id uuid, p_session_secret text, p_detail jsonb)
returns jsonb
language plpgsql
security definer
set search_path = public, wts_internal
as $$
declare
  actor jsonb;
begin
  actor := wts_internal.exam_collation_actor(p_session_id, p_session_secret);
  if coalesce((actor ->> 'ok')::boolean, false) is not true then return actor; end if;
  if coalesce((actor ->> 'can_extract')::boolean, false) is not true then
    return jsonb_build_object('ok', false, 'code', 'FORBIDDEN');
  end if;
  perform wts_internal.exam_collation_log(actor, 'downloads', actor ->> 'academic_session', actor ->> 'term', null, null, null, null, coalesce(p_detail, '{}'::jsonb));
  return jsonb_build_object('ok', true);
end $$;

grant execute on function public.exam_collation_me(uuid, text) to anon, authenticated, service_role;
grant execute on function public.exam_collation_dashboard(uuid, text) to anon, authenticated, service_role;
grant execute on function public.exam_collation_submit(uuid, text, jsonb) to anon, authenticated, service_role;
grant execute on function public.exam_collation_manage(uuid, text, text, jsonb) to anon, authenticated, service_role;
grant execute on function public.exam_collation_setup(uuid, text) to anon, authenticated, service_role;
grant execute on function public.exam_collation_extraction_data(uuid, text) to anon, authenticated, service_role;
grant execute on function public.exam_collation_file(uuid, text, uuid, integer) to anon, authenticated, service_role;
grant execute on function public.exam_collation_submission_detail(uuid, text, uuid) to anon, authenticated, service_role;
grant execute on function public.exam_collation_log_download(uuid, text, jsonb) to anon, authenticated, service_role;

create or replace function public.exam_collation_audit(p_session_id uuid, p_session_secret text)
returns jsonb
language plpgsql
security definer
set search_path = public, wts_internal
as $$
declare actor jsonb;
begin
  actor := wts_internal.exam_collation_actor(p_session_id, p_session_secret);
  if coalesce((actor ->> 'ok')::boolean, false) is not true then return actor; end if;
  if coalesce((actor ->> 'can_manage')::boolean, false) is not true then return jsonb_build_object('ok', false, 'code', 'FORBIDDEN'); end if;
  return jsonb_build_object('ok', true, 'rows', (select coalesce(jsonb_agg(jsonb_build_object('id', a.id, 'created_at', a.created_at, 'actor_name', a.actor_name, 'action', a.action, 'academic_session', a.academic_session, 'term', a.term_name, 'class_key', a.class_key, 'subject_index', a.subject_index, 'category', a.category, 'detail', a.detail) order by a.created_at desc), '[]'::jsonb) from (select * from public.exam_collation_audit_log order by created_at desc limit 60) a));
end $$;
grant execute on function public.exam_collation_audit(uuid, text) to anon, authenticated, service_role;
