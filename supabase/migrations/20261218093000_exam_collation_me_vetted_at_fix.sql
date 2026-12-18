-- Follow-up: exam_collation_me read x.vetted_at in the returned json but the slots CTE did
-- not select s.vetted_at, so the RPC raised 42703 at runtime and every teacher saw
-- 'The Examination Collation service is temporarily unavailable.'
-- Functions only; no records touched.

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
