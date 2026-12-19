-- Open Floor #6: Secondary class teachers are no longer part of Exam Collation.
-- Class-teacher scope (class_teacher_of / class_teacher_name) applies only to
-- Creche to Primary 5; JSS1-SS3 subjects are owned and chased via their subject
-- teachers. Records and submissions are untouched.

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
  v_photo text;
  v_classes jsonb;
begin
  ctx := public.school_identity_session_validate(p_session_id, p_session_secret, 'staff_self_service');
  if coalesce((ctx ->> 'ok')::boolean, false) is not true then
    return jsonb_build_object('ok', false, 'code', coalesce(ctx ->> 'code', 'STAFF_SESSION_REQUIRED'));
  end if;
  who := (ctx ->> 'person_id')::uuid;
  cal := public.school_academic_current();
  select full_name, staff_number, designation, photo into prof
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

  -- Classes where this person is a class teacher (any stage): read-only collation status for the class.
  select coalesce(jsonb_agg(jsonb_build_object('class_key', x.class_key, 'class_label', x.class_label, 'stage_code', x.stage_code)
    order by x.sort_order, x.class_key), '[]'::jsonb)
  into v_classes
  from (
    select distinct a.class_key, coalesce(c.display_name, a.class_key) as class_label,
      coalesce(c.stage_code, '') as stage_code, coalesce(c.sort_order, 999) as sort_order
    from public.school_staff_class_allocations a
    left join public.school_classes c on c.class_key = a.class_key
    where a.person_id = who and a.responsibility in ('class_teacher','assistant_class_teacher')
      and a.allocation_status = 'active'
      and a.effective_from <= now()
      and (a.effective_until is null or a.effective_until > now())
      and coalesce(a.academic_session, cal ->> 'academic_session') = cal ->> 'academic_session'
      and coalesce(a.term_name, cal ->> 'term') = cal ->> 'term'
      and coalesce(c.stage_code, '') <> 'secondary'
  ) x;

  v_photo := case
    when coalesce(prof.photo, '') like 'http://%'
      or coalesce(prof.photo, '') like 'https://%'
      or coalesce(prof.photo, '') like '/%'
      or coalesce(prof.photo, '') like 'data:image/%'
    then prof.photo
    else null
  end;

  return jsonb_build_object(
    'ok', true,
    'person_id', who,
    'full_name', coalesce(prof.full_name, 'Staff member'),
    'staff_number', coalesce(prof.staff_number, ''),
    'photo_url', v_photo,
    'designation', coalesce(nullif(trim(coalesce(prof.designation,'')),''), v_portfolio, case when mgmt then 'Management' else 'Staff' end),
    'academic_session', cal ->> 'academic_session',
    'term', cal ->> 'term',
    'term_status', cal ->> 'term_status',
    'is_management', mgmt,
    'is_exam_officer', off,
    'can_manage', mgmt or off,
    'can_extract', mgmt or off,
    'class_teacher_of', v_classes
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
      t.teacher_name,
      ct.class_teacher_name,
      wts_internal.exam_collation_categories(c.class_key) as categories
    from public.result_subject_catalog c
    join public.school_classes sc on sc.class_key = c.class_key and sc.is_active
    left join lateral (
      select string_agg(distinct coalesce(p.full_name, 'Staff member'), ', ' order by coalesce(p.full_name, 'Staff member')) as teacher_name
      from public.staff_attendance_profiles p
      where p.central_person_id in (
        select a.person_id from public.school_staff_subject_allocations a
        where a.class_key = c.class_key and a.subject_index = c.subject_index
          and a.allocation_status = 'active' and a.effective_from <= now()
          and (a.effective_until is null or a.effective_until > now())
          and coalesce(a.academic_session, yr) = yr and coalesce(a.term_name, tm) = tm
        union
        select a.person_id from public.school_staff_class_allocations a
        join public.school_classes cls on cls.class_key = a.class_key and coalesce(cls.stage_code,'') <> 'secondary'
        where a.class_key = c.class_key and a.responsibility in ('class_teacher','assistant_class_teacher')
          and a.allocation_status = 'active' and a.effective_from <= now()
          and (a.effective_until is null or a.effective_until > now())
          and coalesce(a.academic_session, yr) = yr and coalesce(a.term_name, tm) = tm
      )
    ) t on true
    left join lateral (
      select string_agg(distinct coalesce(p.full_name, 'Staff member'), ', ' order by coalesce(p.full_name, 'Staff member')) as class_teacher_name
      from public.school_staff_class_allocations a
      join public.staff_attendance_profiles p on p.central_person_id = a.person_id
      join public.school_classes cls on cls.class_key = a.class_key and coalesce(cls.stage_code,'') <> 'secondary'
      where a.class_key = c.class_key and a.responsibility in ('class_teacher','assistant_class_teacher')
        and a.allocation_status = 'active' and a.effective_from <= now()
        and (a.effective_until is null or a.effective_until > now())
        and coalesce(a.academic_session, yr) = yr and coalesce(a.term_name, tm) = tm
    ) ct on true
    where c.active
  )
  select coalesce(jsonb_agg(jsonb_build_object(
    'class_key', b.class_key, 'class_label', b.class_label,
    'subject_index', b.subject_index, 'subject_name', b.subject_name,
    'teacher_name', b.teacher_name,
    'class_teacher_name', b.class_teacher_name,
    'categories', b.categories,
    'unallocated', b.teacher_name is null,
    'cells', jsonb_build_object(
      'CA1', case when 'CA1' = any(b.categories) then (select jsonb_build_object('status', case when s.vetting_status = 'returned' then 'returned' else 'submitted' end, 'submitted_at', s.submitted_at, 'submitted_date', s.submitted_date_lagos, 'teacher_name', s.teacher_name, 'late', s.late, 'vetting_status', s.vetting_status, 'vetting_note', s.vetting_note, 'unlocked', s.unlocked, 'submission_id', s.id, 'version', s.version, 'input_method', s.input_method, 'file_name', s.file_name) from public.exam_collation_submissions s where s.academic_session = yr and s.term_name = tm and s.class_key = b.class_key and s.subject_index = b.subject_index and s.category = 'CA1') else null end,
      'CA2', case when 'CA2' = any(b.categories) then (select jsonb_build_object('status', case when s.vetting_status = 'returned' then 'returned' else 'submitted' end, 'submitted_at', s.submitted_at, 'submitted_date', s.submitted_date_lagos, 'teacher_name', s.teacher_name, 'late', s.late, 'vetting_status', s.vetting_status, 'vetting_note', s.vetting_note, 'unlocked', s.unlocked, 'submission_id', s.id, 'version', s.version, 'input_method', s.input_method, 'file_name', s.file_name) from public.exam_collation_submissions s where s.academic_session = yr and s.term_name = tm and s.class_key = b.class_key and s.subject_index = b.subject_index and s.category = 'CA2') else null end,
      'Exam', case when 'Exam' = any(b.categories) then (select jsonb_build_object('status', case when s.vetting_status = 'returned' then 'returned' else 'submitted' end, 'submitted_at', s.submitted_at, 'submitted_date', s.submitted_date_lagos, 'teacher_name', s.teacher_name, 'late', s.late, 'vetting_status', s.vetting_status, 'vetting_note', s.vetting_note, 'unlocked', s.unlocked, 'submission_id', s.id, 'version', s.version, 'input_method', s.input_method, 'file_name', s.file_name) from public.exam_collation_submissions s where s.academic_session = yr and s.term_name = tm and s.class_key = b.class_key and s.subject_index = b.subject_index and s.category = 'Exam') else null end
    )
  ) order by b.class_sort, b.class_key, b.subject_index), '[]'::jsonb)
  into rows from base b;

  return jsonb_build_object(
    'ok', true, 'actor', actor, 'academic_session', yr, 'term', tm,
    'deadlines', (select coalesce(jsonb_agg(jsonb_build_object('category', category, 'deadline_at', deadline_at) order by array_position(array['CA1','CA2','Exam'], category)), '[]'::jsonb) from public.exam_collation_deadlines where academic_session = yr and term_name = tm),
    'rows', rows
  );
end $$;
