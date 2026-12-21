-- Teaching Compass: SS1 subject-teacher scope.
-- SS1 uses the canonical class key 'ss1-general'; teaching_compass_subjects.sort_order
-- is aligned to the SS1 result subject catalog index + 1 (all 17 active indices 0..16,
-- so sort_order 1..17). Subject allocations therefore match on subject_index = sort_order - 1.

create or replace function public.teaching_compass_can_subject(
  p_person uuid, p_is_management boolean, p_class_key text, p_sort_order integer, p_session text
) returns boolean language sql stable security definer set search_path = public, pg_catalog as $$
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
    or (
      p_class_key in ('jss1','jss2','jss3','ss1-general') and exists (
        select 1 from public.school_staff_subject_allocations sa
        where sa.person_id = p_person and sa.allocation_status = 'active'
          and sa.academic_session = p_session and sa.class_key = p_class_key
          and sa.subject_index = p_sort_order - 1
      )
    )
$$;

revoke all on function public.teaching_compass_can_subject(uuid, boolean, text, integer, text) from public, authenticated;
grant execute on function public.teaching_compass_can_subject(uuid, boolean, text, integer, text) to anon, authenticated, service_role;
