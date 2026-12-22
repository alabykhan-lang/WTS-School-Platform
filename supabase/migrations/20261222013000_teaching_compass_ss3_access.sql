-- Teaching Compass: SS3 subject-teacher scope.
-- SS3 is one Teaching Compass class ('ss3', 18 union subjects, sort_order 1..18)
-- covering Science/Arts/Business departments. Result allocations live under
-- ss3-science / ss3-arts / ss3-business with per-department subject_index, so
-- map each union sort_order to its (class_key, subject_index) pairs:
--  1 English 0/0/0, 2 Maths 1/1/1, 3 Digital sci2/arts8/bus2,
--  4 Economics sci3/arts2/bus3, 5 Citizenship sci4/arts3/bus4,
--  6 Biology sci5, 7 Physics sci6, 8 Chemistry sci7, 9 Literature arts4,
-- 10 Government arts5/bus7, 11 Islamic arts6, 12 Accounting bus5,
-- 13 Commerce bus6, 14 Geography sci10, 15 Agric sci8,
-- 16 Livestock sci9/arts9/bus8, 17 Yoruba arts7, 18 Marketing bus9.
-- Indexes verified live from result_subject_catalog 22 Dec 2026.
-- Department class teachers see their department's subjects only.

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
    or (
      p_class_key = 'ss3' and exists (
        select 1
        from (values
          (1,'ss3-science',0),(1,'ss3-arts',0),(1,'ss3-business',0),
          (2,'ss3-science',1),(2,'ss3-arts',1),(2,'ss3-business',1),
          (3,'ss3-science',2),(3,'ss3-arts',8),(3,'ss3-business',2),
          (4,'ss3-science',3),(4,'ss3-arts',2),(4,'ss3-business',3),
          (5,'ss3-science',4),(5,'ss3-arts',3),(5,'ss3-business',4),
          (6,'ss3-science',5),(7,'ss3-science',6),(8,'ss3-science',7),
          (9,'ss3-arts',4),(10,'ss3-arts',5),(10,'ss3-business',7),
          (11,'ss3-arts',6),(12,'ss3-business',5),(13,'ss3-business',6),
          (14,'ss3-science',10),(15,'ss3-science',8),
          (16,'ss3-science',9),(16,'ss3-arts',9),(16,'ss3-business',8),
          (17,'ss3-arts',7),(18,'ss3-business',9)
        ) as m(sort_order, class_key, subject_index)
        join public.school_staff_subject_allocations sa
          on sa.class_key = m.class_key and sa.subject_index = m.subject_index
        where m.sort_order = p_sort_order
          and sa.person_id = p_person and sa.allocation_status = 'active'
          and sa.academic_session = p_session
      )
    )
    or (
      p_class_key = 'ss3' and exists (
        select 1 from public.school_staff_class_allocations a
        where a.person_id = p_person and a.allocation_status = 'active'
          and a.academic_session = p_session
          and a.responsibility in ('class_teacher','assistant_class_teacher')
          and (
            (a.class_key = 'ss3-science'  and p_sort_order in (1,2,3,4,5,6,7,8,14,15,16)) or
            (a.class_key = 'ss3-arts'     and p_sort_order in (1,2,3,4,5,9,10,11,16,17)) or
            (a.class_key = 'ss3-business' and p_sort_order in (1,2,3,4,5,10,12,13,16,18))
          )
      )
    )
    or (
      p_class_key = 'ss2' and exists (
        select 1
        from (values
          (1,'ss2-science',0),(1,'ss2-arts',0),(1,'ss2-business',0),
          (2,'ss2-science',1),(2,'ss2-arts',1),(2,'ss2-business',1),
          (3,'ss2-science',2),(3,'ss2-arts',2),(3,'ss2-business',2),
          (4,'ss2-science',3),(4,'ss2-arts',3),(4,'ss2-business',3),
          (5,'ss2-science',4),(5,'ss2-arts',4),(5,'ss2-business',4),
          (6,'ss2-science',5),(7,'ss2-science',6),(8,'ss2-science',7),
          (9,'ss2-arts',5),(10,'ss2-arts',6),(10,'ss2-business',7),
          (11,'ss2-arts',7),(12,'ss2-business',5),(13,'ss2-business',6),
          (14,'ss2-science',10),(15,'ss2-science',8),
          (16,'ss2-science',9),(16,'ss2-arts',9),(16,'ss2-business',8),
          (17,'ss2-arts',8),(18,'ss2-business',9)
        ) as m(sort_order, class_key, subject_index)
        join public.school_staff_subject_allocations sa
          on sa.class_key = m.class_key and sa.subject_index = m.subject_index
        where m.sort_order = p_sort_order
          and sa.person_id = p_person and sa.allocation_status = 'active'
          and sa.academic_session = p_session
      )
    )
    or (
      p_class_key = 'ss2' and exists (
        select 1 from public.school_staff_class_allocations a
        where a.person_id = p_person and a.allocation_status = 'active'
          and a.academic_session = p_session
          and a.responsibility in ('class_teacher','assistant_class_teacher')
          and (
            (a.class_key = 'ss2-science'  and p_sort_order in (1,2,3,4,5,6,7,8,14,15,16)) or
            (a.class_key = 'ss2-arts'     and p_sort_order in (1,2,3,4,5,9,10,11,16,17)) or
            (a.class_key = 'ss2-business' and p_sort_order in (1,2,3,4,5,10,12,13,16,18))
          )
      )
    )
$$;

revoke all on function public.teaching_compass_can_subject(uuid, boolean, text, integer, text) from public, authenticated;
grant execute on function public.teaching_compass_can_subject(uuid, boolean, text, integer, text) to anon, authenticated, service_role;
