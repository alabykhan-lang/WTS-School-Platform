-- Personalised staff assistant: management default policy, per-role and
-- per-account overrides, per-account daily metering and an audit trail.
-- Scope itself is NOT decided here: every data tool still goes through the
-- existing session-scoped RPCs (Teaching Compass, finance, notices, term
-- analysis), which enforce the signed-in account's own allocations/site.
-- New accounts inherit the default policy automatically (no row needed).
-- Defaults: assistant on, reads on, writes OFF, 30 turns/account/day.
-- Proprietor / Vice Principal / system owner are management and are not
-- restricted by this policy; their existing full assistant is unchanged.

create schema if not exists wts_internal;

create table if not exists wts_internal.staff_assistant_policy (
  id integer primary key check (id = 1),
  enabled boolean not null default true,
  reads_enabled boolean not null default true,
  writes_enabled boolean not null default false,
  daily_cap integer not null default 30 check (daily_cap between 0 and 10000),
  updated_by uuid,
  updated_at timestamptz not null default now()
);
insert into wts_internal.staff_assistant_policy (id) values (1) on conflict (id) do nothing;

create table if not exists wts_internal.staff_assistant_role_policy (
  role_code text primary key,
  enabled boolean,
  reads_enabled boolean,
  writes_enabled boolean,
  daily_cap integer check (daily_cap is null or daily_cap between 0 and 10000),
  updated_by uuid,
  updated_at timestamptz not null default now()
);

create table if not exists wts_internal.staff_assistant_account_policy (
  person_id uuid primary key references public.school_people(id) on delete cascade,
  enabled boolean,
  reads_enabled boolean,
  writes_enabled boolean,
  daily_cap integer check (daily_cap is null or daily_cap between 0 and 10000),
  updated_by uuid,
  updated_at timestamptz not null default now()
);

create table if not exists wts_internal.staff_assistant_usage (
  person_id uuid not null references public.school_people(id) on delete cascade,
  day date not null default (now() at time zone 'Africa/Lagos')::date,
  turns integer not null default 0,
  primary key (person_id, day)
);

create table if not exists wts_internal.staff_assistant_audit (
  id uuid primary key default gen_random_uuid(),
  person_id uuid not null,
  action text not null,
  tool text,
  detail jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);
create index if not exists staff_assistant_audit_person_idx
  on wts_internal.staff_assistant_audit (person_id, created_at desc);

alter table wts_internal.staff_assistant_policy enable row level security;
alter table wts_internal.staff_assistant_role_policy enable row level security;
alter table wts_internal.staff_assistant_account_policy enable row level security;
alter table wts_internal.staff_assistant_usage enable row level security;
alter table wts_internal.staff_assistant_audit enable row level security;
revoke all on wts_internal.staff_assistant_policy, wts_internal.staff_assistant_role_policy,
  wts_internal.staff_assistant_account_policy, wts_internal.staff_assistant_usage,
  wts_internal.staff_assistant_audit from public, anon, authenticated;

-- Who is calling, and are they management (Proprietor / VP / system owner)?
create or replace function wts_internal.staff_assistant_actor(p_session_id uuid, p_session_secret text)
returns jsonb language plpgsql security definer set search_path = pg_catalog, public, wts_internal as $$
declare
  v_session jsonb; v_person uuid; v_mgmt boolean; v_roles jsonb;
begin
  v_session := public.school_identity_session_validate(p_session_id, p_session_secret, 'staff_self_service');
  if coalesce((v_session ->> 'ok')::boolean, false) is not true then return v_session; end if;
  v_person := (v_session ->> 'person_id')::uuid;
  v_mgmt := (coalesce((v_session -> 'institutional_authority' ->> 'active')::boolean, false)
      and v_session -> 'institutional_authority' ->> 'classification' in ('proprietor', 'system_owner'))
    or exists (select 1 from public.school_staff_role_assignments
      where person_id = v_person and role_code in ('vice_principal', 'proprietor')
        and assignment_status = 'active' and effective_from <= now()
        and (effective_until is null or effective_until > now()))
    or exists (select 1 from public.school_portfolio_assignments
      where holder_person_id = v_person and portfolio_code in ('vice_principal', 'proprietor')
        and assignment_status = 'active' and effective_from <= now()
        and (effective_until is null or effective_until > now()));
  select coalesce(jsonb_agg(distinct role_code), '[]'::jsonb) into v_roles
  from public.school_staff_role_assignments
  where person_id = v_person and assignment_status = 'active'
    and effective_from <= now() and (effective_until is null or effective_until > now());
  return jsonb_build_object('ok', true, 'person_id', v_person,
    'is_management', coalesce(v_mgmt, false), 'roles', v_roles);
end $$;

-- Resolved policy: account override (when set) wins, otherwise the most
-- restrictive of default + the account's role policies. Cap is the minimum.
create or replace function wts_internal.staff_assistant_resolved_policy(p_person uuid, p_roles jsonb)
returns jsonb language plpgsql stable security definer set search_path = pg_catalog, public, wts_internal as $$
declare
  d record; a record; v_enabled boolean; v_reads boolean; v_writes boolean; v_cap integer;
begin
  select * into d from wts_internal.staff_assistant_policy where id = 1;
  select * into a from wts_internal.staff_assistant_account_policy where person_id = p_person;
  select d.enabled and coalesce(bool_and(coalesce(r.enabled, true)), true),
         d.reads_enabled and coalesce(bool_and(coalesce(r.reads_enabled, true)), true),
         d.writes_enabled and coalesce(bool_and(coalesce(r.writes_enabled, true)), true),
         least(d.daily_cap, coalesce(min(r.daily_cap), d.daily_cap))
    into v_enabled, v_reads, v_writes, v_cap
  from wts_internal.staff_assistant_role_policy r
  where r.role_code in (select jsonb_array_elements_text(coalesce(p_roles, '[]'::jsonb)));
  if v_enabled is null then
    v_enabled := d.enabled; v_reads := d.reads_enabled; v_writes := d.writes_enabled; v_cap := d.daily_cap;
  end if;
  return jsonb_build_object(
    'enabled', coalesce(a.enabled, v_enabled),
    'reads_enabled', coalesce(a.reads_enabled, v_reads),
    'writes_enabled', coalesce(a.writes_enabled, v_writes),
    'daily_cap', coalesce(a.daily_cap, v_cap),
    'source', case when a.person_id is not null then 'account' else 'default_or_role' end);
end $$;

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
      'staff_number', p.staff_number,
      'designation', coalesce(nullif(trim(p.designation), ''), p.staff_category, 'School staff'),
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

-- Atomic per-account daily metering. Management is recorded but not capped
-- by the caller; staff are refused once the cap is reached.
create or replace function public.staff_assistant_meter(
  p_session_id uuid, p_session_secret text, p_cap integer, p_enforce boolean default true)
returns jsonb language plpgsql security definer set search_path = pg_catalog, public, wts_internal as $$
declare v_actor jsonb; v_person uuid; v_used integer; v_day date;
begin
  v_actor := wts_internal.staff_assistant_actor(p_session_id, p_session_secret);
  if coalesce((v_actor ->> 'ok')::boolean, false) is not true then return v_actor; end if;
  v_person := (v_actor ->> 'person_id')::uuid;
  v_day := (now() at time zone 'Africa/Lagos')::date;
  insert into wts_internal.staff_assistant_usage (person_id, day, turns)
  values (v_person, v_day, 0) on conflict (person_id, day) do nothing;
  update wts_internal.staff_assistant_usage
     set turns = turns + 1
   where person_id = v_person and day = v_day
     and (not coalesce(p_enforce, true) or turns < greatest(coalesce(p_cap, 0), 0))
  returning turns into v_used;
  if v_used is null then
    select turns into v_used from wts_internal.staff_assistant_usage
    where person_id = v_person and day = v_day;
    return jsonb_build_object('ok', false, 'code', 'STAFF_ASSISTANT_DAILY_CAP',
      'used_today', coalesce(v_used, 0), 'daily_cap', p_cap);
  end if;
  return jsonb_build_object('ok', true, 'used_today', v_used, 'daily_cap', p_cap);
end $$;

create or replace function public.staff_assistant_audit(
  p_session_id uuid, p_session_secret text, p_action text, p_tool text, p_detail jsonb default '{}'::jsonb)
returns jsonb language plpgsql security definer set search_path = pg_catalog, public, wts_internal as $$
declare v_actor jsonb;
begin
  v_actor := wts_internal.staff_assistant_actor(p_session_id, p_session_secret);
  if coalesce((v_actor ->> 'ok')::boolean, false) is not true then return v_actor; end if;
  insert into wts_internal.staff_assistant_audit (person_id, action, tool, detail)
  values ((v_actor ->> 'person_id')::uuid, left(coalesce(p_action, ''), 80),
          left(coalesce(p_tool, ''), 80), coalesce(p_detail, '{}'::jsonb));
  return jsonb_build_object('ok', true);
end $$;

-- Management configuration: default + role overrides + account overrides.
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
        'person_id', p.id, 'full_name', p.full_name, 'staff_number', p.staff_number,
        'designation', coalesce(nullif(trim(p.designation), ''), p.staff_category, ''),
        'override', case when a.person_id is null then null else jsonb_build_object(
          'enabled', a.enabled, 'reads_enabled', a.reads_enabled,
          'writes_enabled', a.writes_enabled, 'daily_cap', a.daily_cap) end)
        order by p.full_name)
      from public.school_people p
      left join wts_internal.staff_assistant_account_policy a on a.person_id = p.id
      where p.person_status = 'active' and p.staff_number is not null), '[]'::jsonb));
end $$;

create or replace function public.staff_assistant_config_save(
  p_session_id uuid, p_session_secret text, p_scope text, p_key text, p_policy jsonb)
returns jsonb language plpgsql security definer set search_path = pg_catalog, public, wts_internal as $$
declare v_actor jsonb; v_by uuid;
  v_enabled boolean; v_reads boolean; v_writes boolean; v_cap integer;
begin
  v_actor := wts_internal.staff_assistant_actor(p_session_id, p_session_secret);
  if coalesce((v_actor ->> 'ok')::boolean, false) is not true then return v_actor; end if;
  if coalesce((v_actor ->> 'is_management')::boolean, false) is not true then
    return jsonb_build_object('ok', false, 'code', 'MANAGEMENT_ACCESS_REQUIRED');
  end if;
  v_by := (v_actor ->> 'person_id')::uuid;
  v_enabled := case when p_policy ? 'enabled' and p_policy -> 'enabled' <> 'null'::jsonb
                    then (p_policy ->> 'enabled')::boolean end;
  v_reads := case when p_policy ? 'reads_enabled' and p_policy -> 'reads_enabled' <> 'null'::jsonb
                  then (p_policy ->> 'reads_enabled')::boolean end;
  v_writes := case when p_policy ? 'writes_enabled' and p_policy -> 'writes_enabled' <> 'null'::jsonb
                   then (p_policy ->> 'writes_enabled')::boolean end;
  v_cap := case when p_policy ? 'daily_cap' and p_policy -> 'daily_cap' <> 'null'::jsonb
                then greatest(0, least(10000, (p_policy ->> 'daily_cap')::integer)) end;

  if p_scope = 'default' then
    update wts_internal.staff_assistant_policy set
      enabled = coalesce(v_enabled, enabled),
      reads_enabled = coalesce(v_reads, reads_enabled),
      writes_enabled = coalesce(v_writes, writes_enabled),
      daily_cap = coalesce(v_cap, daily_cap),
      updated_by = v_by, updated_at = now()
    where id = 1;
  elsif p_scope = 'role' and coalesce(trim(p_key), '') <> '' then
    insert into wts_internal.staff_assistant_role_policy
      (role_code, enabled, reads_enabled, writes_enabled, daily_cap, updated_by)
    values (trim(p_key), v_enabled, v_reads, v_writes, v_cap, v_by)
    on conflict (role_code) do update set enabled = excluded.enabled,
      reads_enabled = excluded.reads_enabled, writes_enabled = excluded.writes_enabled,
      daily_cap = excluded.daily_cap, updated_by = v_by, updated_at = now();
  elsif p_scope = 'account' and p_key ~ '^[0-9a-fA-F-]{36}$' then
    if v_enabled is null and v_reads is null and v_writes is null and v_cap is null then
      delete from wts_internal.staff_assistant_account_policy where person_id = p_key::uuid;
    else
      insert into wts_internal.staff_assistant_account_policy
        (person_id, enabled, reads_enabled, writes_enabled, daily_cap, updated_by)
      values (p_key::uuid, v_enabled, v_reads, v_writes, v_cap, v_by)
      on conflict (person_id) do update set enabled = excluded.enabled,
        reads_enabled = excluded.reads_enabled, writes_enabled = excluded.writes_enabled,
        daily_cap = excluded.daily_cap, updated_by = v_by, updated_at = now();
    end if;
  else
    return jsonb_build_object('ok', false, 'code', 'STAFF_ASSISTANT_CONFIG_INVALID');
  end if;

  insert into wts_internal.staff_assistant_audit (person_id, action, tool, detail)
  values (v_by, 'config_save', p_scope,
          jsonb_build_object('key', p_key, 'policy', p_policy));
  return jsonb_build_object('ok', true);
end $$;

revoke all on function wts_internal.staff_assistant_actor(uuid, text),
  wts_internal.staff_assistant_resolved_policy(uuid, jsonb) from public, anon, authenticated;
revoke all on function public.staff_assistant_context(uuid, text),
  public.staff_assistant_meter(uuid, text, integer, boolean),
  public.staff_assistant_audit(uuid, text, text, text, jsonb),
  public.staff_assistant_config_read(uuid, text),
  public.staff_assistant_config_save(uuid, text, text, text, jsonb) from public, authenticated;
grant execute on function public.staff_assistant_context(uuid, text),
  public.staff_assistant_meter(uuid, text, integer, boolean),
  public.staff_assistant_audit(uuid, text, text, text, jsonb),
  public.staff_assistant_config_read(uuid, text),
  public.staff_assistant_config_save(uuid, text, text, text, jsonb) to anon, service_role;

notify pgrst, 'reload schema';
