-- Examination Collation rules (owner review, 18 December 2026).
-- 1. Creche to Primary 5 class teachers submit EXAM QUESTIONS ONLY. No CA1/CA2 slot exists for them
--    and CA is never counted outstanding for Primary.
-- 2. Secondary subject teachers keep CA1, CA2 and Exam. A secondary class teacher submits only their
--    own allocated subjects, and can see collation status for their class (actor.class_teacher_of).
-- 3. Rejections/returns are recorded with the manager name and reason; teacher and management read them.
-- Records are untouched: functions only.

create or replace function wts_internal.exam_collation_categories(p_class_key text)
returns text[]
language sql
stable
security definer
set search_path = public, wts_internal
as $$
  select case
    when exists (
      select 1 from public.school_classes c
      where c.class_key = p_class_key and coalesce(c.stage_code, '') = 'secondary'
    ) then array['CA1','CA2','Exam']
    else array['Exam']
  end
$$;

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
  dead jsonb;
  who uuid;
begin
  actor := wts_internal.exam_collation_actor(p_session_id, p_session_secret);
  if coalesce((actor ->> 'ok')::boolean, false) is not true then return actor; end if;
  yr := actor ->> 'academic_session';
  tm := actor ->> 'term';
  who := (actor ->> 'person_id')::uuid;

  with mine as (
    select * from wts_internal.exam_collation_teacher_subjects(who, yr, tm)
  ), deadline_rows as (
    select * from public.exam_collation_deadlines where academic_session = yr and term_name = tm
  ), slots as (
    select m.*,
      cat.category,
      dl.deadline_at,
      s.id as submission_id, s.teacher_name, s.submitted_at, s.submitted_date_lagos,
      s.input_method, s.file_name, s.version, s.late, s.vetting_status, s.vetting_note,
      s.unlocked, s.text_content, s.vetted_at,
      coalesce(
        (select p.full_name from public.staff_attendance_profiles p where p.central_person_id = s.vetted_by_person_id limit 1),
        case when s.vetted_by_person_id is not null then 'Management' end
      ) as vetted_by_name,
      (dl.deadline_at is not null and now() >= dl.deadline_at and s.id is not null
        and not s.unlocked and s.vetting_status <> 'returned') as locked,
      (dl.deadline_at is not null and now() >= dl.deadline_at) as deadline_reached
    from mine m
    -- Primary and early childhood: Exam only. Secondary: CA1, CA2 and Exam.
    cross join lateral unnest(wts_internal.exam_collation_categories(m.class_key)) as cat(category)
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
    'categories', wts_internal.exam_collation_categories(x.class_key),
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
      'vetted_at', x.vetted_at,
      'vetted_by_name', x.vetted_by_name,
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

  -- Only deadlines for categories this teacher actually has slots for.
  select coalesce(jsonb_agg(jsonb_build_object('category', d.category, 'deadline_at', d.deadline_at)
    order by array_position(array['CA1','CA2','Exam'], d.category)), '[]'::jsonb)
  into dead
  from public.exam_collation_deadlines d
  where d.academic_session = yr and d.term_name = tm
    and exists (
      select 1 from wts_internal.exam_collation_teacher_subjects(who, yr, tm) ts
      where d.category = any(wts_internal.exam_collation_categories(ts.class_key))
    );

  return jsonb_build_object(
    'ok', true,
    'actor', actor,
    'academic_session', yr,
    'term', tm,
    'deadlines', dead,
    'subjects', items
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

  -- Primary and early childhood class teachers submit Exam questions only.
  if not (v_category = any(wts_internal.exam_collation_categories(v_class))) then
    return jsonb_build_object('ok', false, 'code', 'CATEGORY_NOT_REQUIRED', 'class_key', v_class, 'category', v_category);
  end if;

  if v_method not in ('text','docx','pdf') then return jsonb_build_object('ok', false, 'code', 'INVALID_METHOD'); end if;
  if v_method = 'text' and (v_text is null or length(v_text) = 0) then
    return jsonb_build_object('ok', false, 'code', 'CONTENT_REQUIRED');
  end if;
  if v_method in ('docx','pdf') and (v_file_path is null or v_file_name is null) then
    return jsonb_build_object('ok', false, 'code', 'FILE_REQUIRED');
  end if;
  if v_method = 'docx' and (length(v_file_name) < 5 or lower(right(v_file_name, 5)) <> '.docx') then
    return jsonb_build_object('ok', false, 'code', 'INVALID_FILE_TYPE');
  end if;
  if v_method = 'pdf' and (length(v_file_name) < 4 or lower(right(v_file_name, 4)) <> '.pdf') then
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
      t.teacher_name,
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
    where c.active
  )
  select coalesce(jsonb_agg(jsonb_build_object('class_key', class_key, 'class_label', class_label, 'subject_index', subject_index, 'subject_name', subject_name, 'teacher_name', teacher_name, 'categories', categories) order by class_sort, class_key, subject_index), '[]'::jsonb)
  into subjects from base;

  -- Primary CA documents were removed, so Primary CA rows are ignored even if an old one exists.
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
  where s.academic_session = yr and s.term_name = tm
    and s.category = any(wts_internal.exam_collation_categories(s.class_key));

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
  -- The submitter, management/extraction, or a co-teacher who shares the same slot (Primary class teachers).
  if sub.teacher_person_id::text <> actor ->> 'person_id'
     and coalesce((actor ->> 'can_extract')::boolean, false) is not true
     and not exists (
       select 1 from wts_internal.exam_collation_teacher_subjects((actor ->> 'person_id')::uuid, sub.academic_session, sub.term_name) ts
       where ts.class_key = sub.class_key and ts.subject_index = sub.subject_index
     ) then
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
  hist jsonb;
  can_view boolean := false;
begin
  actor := wts_internal.exam_collation_actor(p_session_id, p_session_secret);
  if coalesce((actor ->> 'ok')::boolean, false) is not true then return actor; end if;
  select * into sub from public.exam_collation_submissions where id = p_submission_id;
  if not found then return jsonb_build_object('ok', false, 'code', 'SUBMISSION_NOT_FOUND'); end if;
  can_view := sub.teacher_person_id::text = actor ->> 'person_id'
    or coalesce((actor ->> 'can_extract')::boolean, false) is true
    or exists (
      select 1 from wts_internal.exam_collation_teacher_subjects((actor ->> 'person_id')::uuid, sub.academic_session, sub.term_name) ts
      where ts.class_key = sub.class_key and ts.subject_index = sub.subject_index
    );
  if not can_view then
    return jsonb_build_object('ok', false, 'code', 'FORBIDDEN');
  end if;
  -- Vetting / return history with the manager's reason (status trail; no record is changed).
  select coalesce(jsonb_agg(jsonb_build_object(
    'id', a.id, 'created_at', a.created_at, 'action', a.action, 'actor_name', a.actor_name,
    'note', coalesce(a.detail ->> 'note', ''), 'decision', coalesce(a.detail ->> 'decision', ''), 'version', a.detail -> 'version'
  ) order by a.created_at desc), '[]'::jsonb)
  into hist
  from public.exam_collation_audit_log a
  where a.submission_id = sub.id;

  return jsonb_build_object('ok', true, 'submission', jsonb_build_object(
    'id', sub.id, 'class_key', sub.class_key, 'class_label', sub.class_label,
    'subject_index', sub.subject_index, 'subject_name', sub.subject_name, 'category', sub.category,
    'categories', wts_internal.exam_collation_categories(sub.class_key),
    'teacher_name', sub.teacher_name, 'teacher_person_id', sub.teacher_person_id,
    'input_method', sub.input_method, 'file_name', sub.file_name, 'file_path', sub.file_path,
    'text_content', sub.text_content, 'submitted_at', sub.submitted_at, 'submitted_date', sub.submitted_date_lagos,
    'late', sub.late, 'version', sub.version, 'unlocked', sub.unlocked, 'vetting_status', sub.vetting_status,
    'vetting_note', sub.vetting_note, 'vetted_at', sub.vetted_at,
    'versions', (select coalesce(jsonb_agg(jsonb_build_object(
      'version', v.version, 'input_method', v.input_method, 'file_name', v.file_name,
      'text_content', v.text_content, 'submitted_at', v.submitted_at, 'late', v.late, 'teacher_name', v.teacher_name
    ) order by v.version desc), '[]'::jsonb) from public.exam_collation_submission_versions v where v.submission_id = sub.id),
    'history', hist
  ));
end $$;
