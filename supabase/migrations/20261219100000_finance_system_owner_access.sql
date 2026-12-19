-- Open Floor #2: the active system owner (Mubarak's own account) sees and opens
-- School Finance by default, like the Proprietor. Bursars still require finance_roles;
-- teachers still get no role and are refused server-side.
create or replace function public.finance_actor_core(p_session_id uuid, p_session_secret text)
returns jsonb language plpgsql security definer set search_path = public, pg_catalog as $$
declare
  ctx jsonb;
  who uuid;
  v_role text := 'none';
  v_name text;
  v_site text;
  v_people_name text;
begin
  ctx := public.school_identity_session_validate(p_session_id, p_session_secret, 'staff_self_service');
  if coalesce((ctx ->> 'ok')::boolean, false) is not true then
    return jsonb_build_object('ok', false, 'code', coalesce(ctx ->> 'code', 'STAFF_SESSION_REQUIRED'));
  end if;
  who := (ctx ->> 'person_id')::uuid;

  select coalesce(nullif(trim(sa.full_name), ''), nullif(trim(p.full_name), '')) into v_name
  from public.school_people p
  left join public.staff_attendance_profiles sa on sa.central_person_id = p.id
  where p.id = who
  limit 1;
  select full_name into v_people_name from public.school_people where id = who;

  if exists (select 1 from public.finance_roles r where r.person_id = who and r.role = 'proprietor')
     or exists (select 1 from public.school_people p where p.id = who and p.person_status = 'active'
                and p.institutional_classification in ('proprietor', 'system_owner')) then
    v_role := 'proprietor';
  elsif exists (select 1 from public.finance_roles r where r.person_id = who and r.role = 'temporary_bursar') then
    v_role := 'temporary_bursar';
  elsif exists (select 1 from public.finance_roles r where r.person_id = who and r.role = 'permanent_bursar') then
    v_role := 'permanent_bursar';
  end if;

  v_site := case v_role when 'temporary_bursar' then 'Temporary Site' when 'permanent_bursar' then 'Permanent Site' else null end;
  return jsonb_build_object(
    'ok', true,
    'person_id', who,
    'name', coalesce(v_name, v_people_name, 'Staff member'),
    'role', v_role,
    'site', v_site,
    'is_proprietor', v_role = 'proprietor',
    'is_bursar', v_role in ('temporary_bursar','permanent_bursar')
  );
end $$;

revoke all on function public.finance_actor_core(uuid, text) from public, authenticated;
grant execute on function public.finance_actor_core(uuid, text) to anon;
