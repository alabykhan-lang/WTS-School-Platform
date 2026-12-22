-- Fix runtime references to staff fields that live on staff_attendance_profiles,
-- not school_people. Keep school_people as the authoritative identity record.
create or replace function public.staff_assistant_context(p_session_id uuid, p_session_secret text)
returns jsonb language plpgsql security definer set search_path = pg_catalog, public, wts_internal as $$
declare
  v_actor jsonb; v_person uuid; v_profile jsonb; v_alloc jsonb; v_finance jsonb;
  v_session text; v_term text; v_used integer;
begin
  v_actor := wts_internal.staff_assistant_actor(p_session_id, p_session_secret);
  if coalesce((v_actor ->> 'ok')::boolean, false) is not true then return v_actor; end if;
  v_person := (v_actor ->> 'person_id')::uuid;
  select value into v_session from public.settings where key = 'session';
  select value into v_term from public.settings where key = 'term';

  select jsonb_build_object(
      'person_id', p.id,
      'full_name', coalesce(nullif(trim(sa.full_name), ''), nullif(trim(p.full_name), ''), 'Staff member'),
      'staff_number', coalesce(sa.staff_number, p.institutional_number),
      'designation', coalesce(nullif(trim(sa.designation), ''), sa.staff_category, 'School staff'),
      'classification', p.institutional_classification)
    into v_profile
  from public.school_people p
  left join public.staff_attendance_profiles sa on sa.central_person_id = p.id
  where p.id = v_person;

  select jsonb_build_object(
    'classes', coalesce((select jsonb_agg(jsonb_build_object(
        'class_key', a.class_key, 'responsibility', a.responsibility) order by a.class_key)
      from public.school_staff_class_allocations a
      where a.person_id = v_person and a.allocation_status = 'active'
        and coalesce(a.academic_session, v_session) = v_session), '[]'::jsonb),
    'subjects', coalesce((select jsonb_agg(jsonb_build_object(
        'class_key', a.class_key, 'subject_index', a.subject_index,
        'subject_name', coalesce(c.subject_name, 'Subject ' || a.subject_index))
        order by a.class_key, a.subject_index)
      from public.school_staff_subject_allocations a
      left join public.result_subject_catalog c
        on c.class_key = a.class_key and c.subject_index = a.subject_index
      where a.person_id = v_person and a.allocation_status = 'active'
        and coalesce(a.academic_session, v_session) = v_session), '[]'::jsonb),
    'portfolios', coalesce((select jsonb_agg(distinct portfolio_code)
      from public.school_portfolio_assignments
      where holder_person_id = v_person and assignment_status = 'active'
        and effective_from <= now() and (effective_until is null or effective_until > now())), '[]'::jsonb))
    into v_alloc;

  select jsonb_build_object('role', coalesce(r.role, 'none'),
      'site', case r.role when 'temporary_bursar' then 'Temporary Site'
                          when 'permanent_bursar' then 'Permanent Site' else null end)
    into v_finance
  from (select 1) one
  left join public.finance_roles r on r.person_id = v_person
  order by case r.role when 'proprietor' then 0 when 'temporary_bursar' then 1
                       when 'permanent_bursar' then 2 else 3 end
  limit 1;

  select coalesce(turns, 0) into v_used from wts_internal.staff_assistant_usage
  where person_id = v_person and day = (now() at time zone 'Africa/Lagos')::date;
  v_used := coalesce(v_used, 0);

  return jsonb_build_object('ok', true,
    'person', v_profile,
    'is_management', v_actor -> 'is_management',
    'roles', v_actor -> 'roles',
    'policy', wts_internal.staff_assistant_resolved_policy(v_person, v_actor -> 'roles'),
    'usage', jsonb_build_object('used_today', v_used),
    'allocations', v_alloc,
    'finance', coalesce(v_finance, jsonb_build_object('role', 'none', 'site', null)),
    'academic_session', v_session, 'term', v_term);
end $$;

create or replace function public.staff_assistant_config_read(p_session_id uuid, p_session_secret text)
returns jsonb language plpgsql security definer set search_path = pg_catalog, public, wts_internal as $$
declare v_actor jsonb;
begin
  v_actor := wts_internal.staff_assistant_actor(p_session_id, p_session_secret);
  if coalesce((v_actor ->> 'ok')::boolean, false) is not true then return v_actor; end if;
  if coalesce((v_actor ->> 'is_management')::boolean, false) is not true then
    return jsonb_build_object('ok', false, 'code', 'MANAGEMENT_ACCESS_REQUIRED');
  end if;
  return jsonb_build_object('ok', true,
    'default', (select jsonb_build_object('enabled', enabled, 'reads_enabled', reads_enabled,
        'writes_enabled', writes_enabled, 'daily_cap', daily_cap)
      from wts_internal.staff_assistant_policy where id = 1),
    'roles', coalesce((select jsonb_agg(jsonb_build_object('role_code', role_code,
        'enabled', enabled, 'reads_enabled', reads_enabled,
        'writes_enabled', writes_enabled, 'daily_cap', daily_cap) order by role_code)
      from wts_internal.staff_assistant_role_policy), '[]'::jsonb),
    'known_roles', coalesce((select jsonb_agg(distinct role_code)
      from public.school_staff_role_assignments where assignment_status = 'active'), '[]'::jsonb),
    'accounts', coalesce((select jsonb_agg(jsonb_build_object(
        'person_id', p.id, 'full_name', p.full_name,
        'staff_number', coalesce(sa.staff_number, p.institutional_number),
        'designation', coalesce(nullif(trim(sa.designation), ''), sa.staff_category, ''),
        'override', case when a.person_id is null then null else jsonb_build_object(
          'enabled', a.enabled, 'reads_enabled', a.reads_enabled,
          'writes_enabled', a.writes_enabled, 'daily_cap', a.daily_cap) end)
        order by p.full_name)
      from public.school_people p
      left join public.staff_attendance_profiles sa on sa.central_person_id = p.id
      left join wts_internal.staff_assistant_account_policy a on a.person_id = p.id
      where p.person_status = 'active' and p.institutional_number is not null), '[]'::jsonb));
end $$;

notify pgrst, 'reload schema';
