-- Term token budget: atomic state storage for both assistants.
--
-- The whole budget state (variable purse purchases, role-weighted
-- allowances, pricing table, per-account usage, reserve pool, weekly
-- settlements, audit log) is one JSONB row guarded by a revision
-- compare-and-swap: concurrent charges retry on conflict instead of
-- losing increments. The application works before this migration is
-- applied by storing the same state inside the saved model config
-- (dedicated RPC or encrypted legacy row); the first read through
-- these RPCs seeds the row from that state.
--
-- Only the server tick secret may read or write the state. No keys,
-- prompts, scores, records or finance data are stored here.

create schema if not exists wts_internal;

create table if not exists wts_internal.assistant_budget_state (
  id integer primary key check (id = 1),
  state jsonb not null,
  revision bigint not null default 0,
  updated_at timestamptz not null default now()
);

alter table wts_internal.assistant_budget_state enable row level security;
revoke all on table wts_internal.assistant_budget_state from public, anon, authenticated;

create or replace function public.school_assistant_budget_state_read(
  p_secret text default null
)
returns jsonb
language plpgsql
security definer
set search_path to 'pg_catalog', 'public', 'wts_internal'
as $function$
declare
  v_server_secret text;
  v_state jsonb;
  v_revision bigint;
begin
  select config_value into v_server_secret
  from wts_internal.assistant_runtime_config
  where config_key = 'tick_secret';

  if coalesce(p_secret, '') = '' or p_secret <> v_server_secret then
    return jsonb_build_object('ok', false, 'code', 'ASSISTANT_ADMIN_REQUIRED');
  end if;

  select state, revision into v_state, v_revision
  from wts_internal.assistant_budget_state
  where id = 1;

  if v_state is null then
    return jsonb_build_object('ok', true, 'state', null, 'revision', 0);
  end if;
  return jsonb_build_object('ok', true, 'state', v_state, 'revision', v_revision);
end;
$function$;

create or replace function public.school_assistant_budget_state_save(
  p_secret text,
  p_state jsonb,
  p_expected_revision bigint default 0
)
returns jsonb
language plpgsql
security definer
set search_path to 'pg_catalog', 'public', 'wts_internal'
as $function$
declare
  v_server_secret text;
  v_revision bigint;
begin
  select config_value into v_server_secret
  from wts_internal.assistant_runtime_config
  where config_key = 'tick_secret';

  if coalesce(p_secret, '') = '' or p_secret <> v_server_secret then
    return jsonb_build_object('ok', false, 'code', 'ASSISTANT_ADMIN_REQUIRED');
  end if;
  if p_state is null or jsonb_typeof(p_state) <> 'object' then
    return jsonb_build_object('ok', false, 'code', 'BUDGET_STATE_INVALID');
  end if;

  -- Compare-and-swap on revision: exactly one concurrent writer wins;
  -- the loser gets BUDGET_STATE_CONFLICT and retries on fresh state.
  insert into wts_internal.assistant_budget_state (id, state, revision, updated_at)
  values (1, p_state, coalesce(p_expected_revision, 0) + 1, now())
  on conflict (id) do update
    set state = excluded.state,
        revision = excluded.revision,
        updated_at = now()
    where wts_internal.assistant_budget_state.revision = coalesce(p_expected_revision, 0)
  returning revision into v_revision;

  if v_revision is null then
    return jsonb_build_object('ok', false, 'code', 'BUDGET_STATE_CONFLICT');
  end if;
  return jsonb_build_object('ok', true, 'revision', v_revision);
end;
$function$;

revoke all on function public.school_assistant_budget_state_read(text),
  public.school_assistant_budget_state_save(text, jsonb, bigint)
  from public, authenticated;
grant execute on function public.school_assistant_budget_state_read(text),
  public.school_assistant_budget_state_save(text, jsonb, bigint)
  to anon, service_role;

notify pgrst, 'reload schema';
