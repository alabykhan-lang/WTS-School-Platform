-- Teaching Compass: JSS1 class and subject-teacher scope.
-- Class teachers and management keep whole-class access; JSS1 subject allocations
-- grant only the matching subject (sort_order is aligned to the JSS1 subject catalog index + 1).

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
    or exists (
      select 1 from public.school_staff_subject_allocations sa
      where sa.person_id = p_person and sa.allocation_status = 'active'
        and sa.academic_session = p_session and sa.class_key = p_class_key
    )
$$;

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
      p_class_key = 'jss1' and exists (
        select 1 from public.school_staff_subject_allocations sa
        where sa.person_id = p_person and sa.allocation_status = 'active'
          and sa.academic_session = p_session and sa.class_key = p_class_key
          and sa.subject_index = p_sort_order - 1
      )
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
        and (v_mgmt or public.teaching_compass_can_subject(who, v_mgmt, c.class_key, s.sort_order, v_session))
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
    and public.teaching_compass_can_subject(who, v_mgmt, s.class_key, s.sort_order, v_session);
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
    and public.teaching_compass_can_subject(who, v_mgmt, s.class_key, s.sort_order, v_session);
  if wk.id is null then
    return jsonb_build_object('ok', false, 'code', 'FORBIDDEN', 'error', 'This week is outside your assigned class/subject.');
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

revoke all on function public.teaching_compass_can_subject(uuid, boolean, text, integer, text) from public, authenticated;
revoke all on function public.teaching_compass_state(uuid, text) from public, authenticated;
revoke all on function public.teaching_compass_subject(uuid, text, bigint) from public, authenticated;
revoke all on function public.teaching_compass_set_progress(uuid, text, bigint, text, date) from public, authenticated;
grant execute on function public.teaching_compass_state(uuid, text) to anon, authenticated, service_role;
grant execute on function public.teaching_compass_subject(uuid, text, bigint) to anon, authenticated, service_role;
grant execute on function public.teaching_compass_set_progress(uuid, text, bigint, text, date) to anon, authenticated, service_role;
