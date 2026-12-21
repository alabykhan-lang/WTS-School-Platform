-- Teaching Compass: structured scheme, weekly breakdown and content-only notes.
-- Content is stored once as text; the dashboard and the print view read the same rows.
-- Access is through session-validated RPCs only; tables have RLS and no public policies.

create table if not exists public.teaching_compass_classes (
  class_key text primary key,
  display_name text not null,
  curriculum_label text not null,
  sort_order integer not null default 0,
  term_name text not null default '2nd Term',
  created_at timestamptz not null default now()
);

create table if not exists public.teaching_compass_subjects (
  id bigserial primary key,
  class_key text not null references public.teaching_compass_classes(class_key),
  subject_key text not null,
  subject_name text not null,
  category text not null default '',
  sort_order integer not null default 0,
  has_notes boolean not null default false,
  scheme_headers jsonb not null default '[]'::jsonb,
  admin_flags jsonb not null default '[]'::jsonb,
  term_name text not null default '2nd Term',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (class_key, subject_key, term_name)
);

create table if not exists public.teaching_compass_weeks (
  id bigserial primary key,
  subject_id bigint not null references public.teaching_compass_subjects(id) on delete cascade,
  week_no integer not null check (week_no between 1 and 10),
  topic text not null,
  scheme_row jsonb not null default '[]'::jsonb,
  breakdown text not null default '',
  notes text,
  unique (subject_id, week_no)
);

create table if not exists public.teaching_compass_progress (
  id bigserial primary key,
  person_id uuid not null references public.school_people(id) on delete cascade,
  week_id bigint not null references public.teaching_compass_weeks(id) on delete cascade,
  class_key text not null,
  subject_id bigint not null references public.teaching_compass_subjects(id) on delete cascade,
  academic_session text not null,
  term_name text not null default '2nd Term',
  status text not null check (status in ('not_started','in_progress','completed')),
  completed_on date,
  updated_by_person_id uuid,
  updated_at timestamptz not null default now(),
  unique (person_id, week_id)
);

create index if not exists teaching_compass_subjects_class_idx on public.teaching_compass_subjects (class_key, sort_order);
create index if not exists teaching_compass_weeks_subject_idx on public.teaching_compass_weeks (subject_id, week_no);
create index if not exists teaching_compass_progress_week_idx on public.teaching_compass_progress (week_id, status);
create index if not exists teaching_compass_progress_person_idx on public.teaching_compass_progress (person_id, subject_id);

alter table public.teaching_compass_classes enable row level security;
alter table public.teaching_compass_subjects enable row level security;
alter table public.teaching_compass_weeks enable row level security;
alter table public.teaching_compass_progress enable row level security;

create or replace function public.teaching_compass_actor_core(p_session_id uuid, p_session_secret text)
returns jsonb language plpgsql security definer set search_path = public, pg_catalog as $$
declare
  ctx jsonb;
  who uuid;
  v_name text;
  v_mgmt boolean := false;
  v_session text;
  v_classes jsonb;
begin
  ctx := public.school_identity_session_validate(p_session_id, p_session_secret, 'staff_self_service');
  if coalesce((ctx ->> 'ok')::boolean, false) is not true then
    return jsonb_build_object('ok', false, 'code', coalesce(ctx ->> 'code', 'STAFF_SESSION_REQUIRED'));
  end if;
  who := (ctx ->> 'person_id')::uuid;
  select coalesce(nullif(trim(sa.full_name), ''), nullif(trim(p.full_name), '')) into v_name
  from public.school_people p
  left join public.staff_attendance_profiles sa on sa.central_person_id = p.id
  where p.id = who limit 1;
  select coalesce(p.institutional_classification in ('proprietor','system_owner'), false) into v_mgmt
  from public.school_people p where p.id = who;
  select coalesce((select academic_session from public.school_academic_terms where is_current order by id desc limit 1), '2026/2027') into v_session;
  return jsonb_build_object(
    'ok', true,
    'person_id', who,
    'name', coalesce(v_name, 'Staff member'),
    'is_management', v_mgmt,
    'academic_session', v_session,
    'term_name', '2nd Term'
  );
end $$;

create or replace function public.teaching_compass_actor(p_session_id uuid, p_session_secret text)
returns jsonb language sql security definer set search_path = public, pg_catalog as $$
  select public.teaching_compass_actor_core(p_session_id, p_session_secret)
$$;

-- True when the person may see this Primary/Nursery class in Teaching Compass.
create or replace function public.teaching_compass_can_class(p_person uuid, p_is_management boolean, p_class_key text, p_session text)
returns boolean language sql stable security definer set search_path = public, pg_catalog as $$
  select coalesce(p_is_management, false)
    or exists (
      select 1 from public.school_staff_class_allocations a
      where a.person_id = p_person and a.allocation_status = 'active'
        and a.academic_session = p_session and a.class_key = p_class_key
        and a.responsibility in ('class_teacher','assistant_class_teacher')
    )
    or exists (
      select 1 from public.school_staff_access_scopes s
      where s.person_id = p_person and s.scope_status = 'active'
        and s.app_code = 'results' and s.scope_type = 'class' and s.class_key = p_class_key
    )
$$;

create or replace function public.teaching_compass_state(p_session_id uuid, p_session_secret text)
returns jsonb language plpgsql security definer set search_path = public, pg_catalog as $$
declare
  a jsonb;
  who uuid; v_mgmt boolean; v_session text; v_term text; v_classes jsonb;
begin
  a := public.teaching_compass_actor_core(p_session_id, p_session_secret);
  if coalesce((a ->> 'ok')::boolean, false) is not true then return a; end if;
  who := (a ->> 'person_id')::uuid;
  v_mgmt := coalesce((a ->> 'is_management')::boolean, false);
  v_session := a ->> 'academic_session';
  v_term := a ->> 'term_name';

  select coalesce(jsonb_agg(jsonb_build_object(
    'class_key', c.class_key,
    'display_name', c.display_name,
    'curriculum_label', c.curriculum_label,
    'sort_order', c.sort_order,
    'subjects', coalesce((
      select jsonb_agg(jsonb_build_object(
        'id', s.id,
        'subject_key', s.subject_key,
        'subject_name', s.subject_name,
        'has_notes', s.has_notes,
        'sort_order', s.sort_order,
        'total_weeks', coalesce(x.total_weeks, 0),
        'completed', coalesce(x.completed, 0),
        'in_progress', coalesce(x.in_progress, 0),
        'not_started', greatest(coalesce(x.total_weeks, 0) - coalesce(x.completed, 0) - coalesce(x.in_progress, 0), 0),
        'updated_at', x.updated_at
      ) order by s.sort_order, s.subject_name)
      from public.teaching_compass_subjects s
      left join lateral (
        select
          (select count(*) from public.teaching_compass_weeks w where w.subject_id = s.id) as total_weeks,
          (select count(*) from public.teaching_compass_weeks w where w.subject_id = s.id
             and exists (select 1 from public.teaching_compass_progress pr
                         where pr.week_id = w.id and pr.academic_session = v_session and pr.term_name = v_term
                           and pr.status = 'completed' and (v_mgmt or pr.person_id = who))) as completed,
          (select count(*) from public.teaching_compass_weeks w where w.subject_id = s.id
             and not exists (select 1 from public.teaching_compass_progress pr
                         where pr.week_id = w.id and pr.academic_session = v_session and pr.term_name = v_term
                           and pr.status = 'completed' and (v_mgmt or pr.person_id = who))
             and exists (select 1 from public.teaching_compass_progress pr
                         where pr.week_id = w.id and pr.academic_session = v_session and pr.term_name = v_term
                           and pr.status = 'in_progress' and (v_mgmt or pr.person_id = who))) as in_progress,
          (select max(pr.updated_at) from public.teaching_compass_progress pr
             where pr.subject_id = s.id and pr.academic_session = v_session and pr.term_name = v_term
               and (v_mgmt or pr.person_id = who)) as updated_at
      ) x on true
      where s.class_key = c.class_key and s.term_name = v_term
    ), '[]'::jsonb)
  ) order by c.sort_order), '[]'::jsonb) into v_classes
  from public.teaching_compass_classes c
  where c.term_name = v_term
    and public.teaching_compass_can_class(who, v_mgmt, c.class_key, v_session);

  return jsonb_build_object(
    'ok', true,
    'actor', jsonb_build_object('person_id', who, 'name', a ->> 'name', 'is_management', v_mgmt,
      'role_label', case when v_mgmt then 'Management' else 'Class teacher' end),
    'academic_session', v_session,
    'term_name', v_term,
    'classes', v_classes
  );
end $$;

create or replace function public.teaching_compass_subject(p_session_id uuid, p_session_secret text, p_subject_id bigint)
returns jsonb language plpgsql security definer set search_path = public, pg_catalog as $$
declare
  a jsonb; who uuid; v_mgmt boolean; v_session text; v_term text;
  subj record; v_weeks jsonb;
begin
  a := public.teaching_compass_actor_core(p_session_id, p_session_secret);
  if coalesce((a ->> 'ok')::boolean, false) is not true then return a; end if;
  who := (a ->> 'person_id')::uuid;
  v_mgmt := coalesce((a ->> 'is_management')::boolean, false);
  v_session := a ->> 'academic_session';
  v_term := a ->> 'term_name';
  select s.id, s.class_key, s.subject_key, s.subject_name, s.has_notes, s.scheme_headers, s.admin_flags,
         s.term_name, c.display_name, c.curriculum_label
    into subj
  from public.teaching_compass_subjects s
  join public.teaching_compass_classes c on c.class_key = s.class_key
  where s.id = p_subject_id and s.term_name = v_term
    and public.teaching_compass_can_class(who, v_mgmt, s.class_key, v_session);
  if subj.id is null then
    return jsonb_build_object('ok', false, 'code', 'FORBIDDEN', 'error', 'This class is not assigned to your account.');
  end if;

  select coalesce(jsonb_agg(jsonb_build_object(
    'id', w.id, 'week_no', w.week_no, 'topic', w.topic,
    'scheme_row', w.scheme_row, 'breakdown', w.breakdown, 'notes', w.notes,
    'progress', case when pr.week_id is null then null else jsonb_build_object(
      'status', pr.status,
      'completed_on', case when pr.completed_on is null then null else to_char(pr.completed_on, 'YYYY-MM-DD') end,
      'updated_at', pr.updated_at,
      'teacher_name', case when v_mgmt then pr.teacher_name else null end
    ) end
  ) order by w.week_no), '[]'::jsonb) into v_weeks
  from public.teaching_compass_weeks w
  left join lateral (
    select pr.week_id, pr.status, pr.completed_on, pr.updated_at, p.full_name as teacher_name
    from public.teaching_compass_progress pr
    join public.school_people p on p.id = pr.person_id
    where pr.week_id = w.id and pr.academic_session = v_session and pr.term_name = v_term
      and (v_mgmt or pr.person_id = who)
    order by case when pr.status = 'completed' then 0 when pr.status = 'in_progress' then 1 else 2 end, pr.updated_at desc
    limit 1
  ) pr on true
  where w.subject_id = subj.id;

  return jsonb_build_object(
    'ok', true,
    'subject', jsonb_build_object(
      'id', subj.id, 'class_key', subj.class_key, 'display_name', subj.display_name,
      'curriculum_label', subj.curriculum_label, 'subject_key', subj.subject_key,
      'subject_name', subj.subject_name, 'has_notes', subj.has_notes,
      'scheme_headers', subj.scheme_headers,
      'flags', case when v_mgmt then subj.admin_flags else null end
    ),
    'weeks', v_weeks
  );
end $$;

create or replace function public.teaching_compass_set_progress(
  p_session_id uuid, p_session_secret text, p_week_id bigint, p_status text, p_completed_on date default null
) returns jsonb language plpgsql security definer set search_path = public, pg_catalog as $$
declare
  a jsonb; who uuid; v_mgmt boolean; v_session text; v_term text;
  wk record; v_progress record;
begin
  a := public.teaching_compass_actor_core(p_session_id, p_session_secret);
  if coalesce((a ->> 'ok')::boolean, false) is not true then return a; end if;
  if p_status not in ('not_started','in_progress','completed') then
    return jsonb_build_object('ok', false, 'code', 'INVALID_STATUS', 'error', 'Choose not started, in progress or completed.');
  end if;
  who := (a ->> 'person_id')::uuid;
  v_mgmt := coalesce((a ->> 'is_management')::boolean, false);
  v_session := a ->> 'academic_session';
  v_term := a ->> 'term_name';
  select w.id, w.subject_id, s.class_key into wk
  from public.teaching_compass_weeks w join public.teaching_compass_subjects s on s.id = w.subject_id
  where w.id = p_week_id and s.term_name = v_term
    and public.teaching_compass_can_class(who, v_mgmt, s.class_key, v_session);
  if wk.id is null then
    return jsonb_build_object('ok', false, 'code', 'FORBIDDEN', 'error', 'This week is outside your assigned class.');
  end if;

  insert into public.teaching_compass_progress
    (person_id, week_id, class_key, subject_id, academic_session, term_name, status, completed_on, updated_by_person_id, updated_at)
  values
    (who, p_week_id, wk.class_key, wk.subject_id, v_session, v_term, p_status,
     case when p_status = 'completed' then coalesce(p_completed_on, current_date) else null end, who, now())
  on conflict (person_id, week_id) do update set
    status = excluded.status,
    completed_on = excluded.completed_on,
    updated_by_person_id = excluded.updated_by_person_id,
    updated_at = now()
  returning id, status, completed_on, updated_at into v_progress;

  return jsonb_build_object('ok', true, 'progress', jsonb_build_object(
    'status', v_progress.status,
    'completed_on', case when v_progress.completed_on is null then null else to_char(v_progress.completed_on, 'YYYY-MM-DD') end,
    'updated_at', v_progress.updated_at
  ));
end $$;

create or replace function public.teaching_compass_import_subject(p_data jsonb)
returns jsonb language plpgsql security definer set search_path = public, pg_catalog as $$
declare
  s jsonb; w jsonb; sid bigint; n integer := 0;
begin
  s := p_data -> 'subject';
  insert into public.teaching_compass_classes (class_key, display_name, curriculum_label, sort_order, term_name)
  values (s ->> 'class_key', s ->> 'display_name', s ->> 'curriculum_label',
          coalesce((s ->> 'class_sort')::integer, 0), coalesce(s ->> 'term_name', '2nd Term'))
  on conflict (class_key) do update set display_name = excluded.display_name,
    curriculum_label = excluded.curriculum_label, sort_order = excluded.sort_order, term_name = excluded.term_name;

  insert into public.teaching_compass_subjects
    (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name, updated_at)
  values
    (s ->> 'class_key', s ->> 'subject_key', s ->> 'subject_name', coalesce(s ->> 'category', ''),
     coalesce((s ->> 'sort_order')::integer, 0), coalesce((s ->> 'has_notes')::boolean, false),
     coalesce(s -> 'scheme_headers', '[]'::jsonb), coalesce(s -> 'admin_flags', '[]'::jsonb),
     coalesce(s ->> 'term_name', '2nd Term'), now())
  on conflict (class_key, subject_key, term_name) do update set
    subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order,
    has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags,
    updated_at = now()
  returning id into sid;

  for w in select * from jsonb_array_elements(coalesce(p_data -> 'weeks', '[]'::jsonb)) loop
    insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes)
    values (sid, (w ->> 'week_no')::integer, coalesce(w ->> 'topic', ''),
            coalesce(w -> 'scheme_row', '[]'::jsonb), coalesce(w ->> 'breakdown', ''),
            nullif(w ->> 'notes', ''))
    on conflict (subject_id, week_no) do update set
      topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
    n := n + 1;
  end loop;
  return jsonb_build_object('ok', true, 'subject_id', sid, 'weeks', n);
end $$;

revoke all on table public.teaching_compass_classes, public.teaching_compass_subjects, public.teaching_compass_weeks, public.teaching_compass_progress from anon, authenticated;
revoke all on function public.teaching_compass_actor_core(uuid, text) from public, authenticated;
revoke all on function public.teaching_compass_actor(uuid, text) from public, authenticated;
revoke all on function public.teaching_compass_can_class(uuid, boolean, text, text) from public, authenticated;
revoke all on function public.teaching_compass_state(uuid, text) from public, authenticated;
revoke all on function public.teaching_compass_subject(uuid, text, bigint) from public, authenticated;
revoke all on function public.teaching_compass_set_progress(uuid, text, bigint, text, date) from public, authenticated;
revoke all on function public.teaching_compass_import_subject(jsonb) from public, authenticated;

grant execute on function public.teaching_compass_actor(uuid, text) to anon, authenticated, service_role;
grant execute on function public.teaching_compass_state(uuid, text) to anon, authenticated, service_role;
grant execute on function public.teaching_compass_subject(uuid, text, bigint) to anon, authenticated, service_role;
grant execute on function public.teaching_compass_set_progress(uuid, text, bigint, text, date) to anon, authenticated, service_role;
grant execute on function public.teaching_compass_import_subject(jsonb) to anon, authenticated, service_role;
