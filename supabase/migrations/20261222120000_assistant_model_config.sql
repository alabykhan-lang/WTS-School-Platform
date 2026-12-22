-- Versatile assistant model configuration + unified model metering.
--
-- One saved config (staff primary + fallback, optional proprietor
-- override) replaces the single-model row. Keys are write-only: reads
-- without the server tick secret strip every key recursively and return
-- masked hints only. Every provider attempt from both assistants is
-- recorded in assistant_model_usage for the management panel summary.
--
-- The application also works before this migration is applied (encrypted
-- config in the legacy row, audit-trail metering); applying it moves
-- storage to these RPCs and enables the usage summary.

create table if not exists wts_internal.assistant_model_usage (
  id bigint generated always as identity primary key,
  scope text not null check (scope in ('staff', 'proprietor')),
  provider text not null default 'custom',
  model text not null default '',
  ok boolean not null default false,
  status integer not null default 0,
  code text not null default '',
  ms integer not null default 0,
  fallback boolean not null default false,
  input_tokens bigint not null default 0,
  output_tokens bigint not null default 0,
  created_at timestamptz not null default now()
);

create index if not exists assistant_model_usage_created_idx
  on wts_internal.assistant_model_usage (created_at desc, scope);

alter table wts_internal.assistant_model_usage enable row level security;
revoke all on table wts_internal.assistant_model_usage from public, anon, authenticated;

-- Strip keys from a slot and add masked hints.
create or replace function wts_internal.assistant_model_public_slot(p_slot jsonb)
returns jsonb
language sql
immutable
as $function$
  select case when p_slot is null or jsonb_typeof(p_slot) <> 'object' then null
    else (p_slot - 'key') || jsonb_build_object(
      'has_key', coalesce(p_slot ->> 'key', '') <> '',
      'key_masked', case
        when coalesce(p_slot ->> 'key', '') = '' then ''
        when length(p_slot ->> 'key') <= 4 then '••••'
        else '••••' || right(p_slot ->> 'key', 4)
      end)
  end;
$function$;

create or replace function wts_internal.assistant_model_public_config(p_config jsonb)
returns jsonb
language sql
immutable
as $function$
  select case when p_config is null then null else jsonb_build_object(
    'staff', jsonb_build_object(
      'primary', wts_internal.assistant_model_public_slot(p_config #> '{staff,primary}'),
      'fallback', wts_internal.assistant_model_public_slot(p_config #> '{staff,fallback}')),
    'proprietor', case when p_config -> 'proprietor' is null
        or jsonb_typeof(p_config -> 'proprietor') <> 'object' then null
      else jsonb_build_object(
        'primary', wts_internal.assistant_model_public_slot(p_config #> '{proprietor,primary}'),
        'fallback', wts_internal.assistant_model_public_slot(p_config #> '{proprietor,fallback}'))
      end,
    'updated_at', p_config -> 'updated_at',
    'updated_by', p_config -> 'updated_by')
  end;
$function$;

revoke all on function wts_internal.assistant_model_public_slot(jsonb),
  wts_internal.assistant_model_public_config(jsonb) from public, anon, authenticated;

create or replace function public.school_assistant_model_config_read(
  p_with_key boolean default false,
  p_secret text default null
)
returns jsonb
language plpgsql
security definer
set search_path to 'pg_catalog', 'public', 'wts_internal'
as $function$
declare
  v_value text;
  v_config jsonb;
  v_server_secret text;
begin
  select config_value into v_value
  from wts_internal.assistant_runtime_config
  where config_key = 'school_model_config';
  if coalesce(v_value, '') = '' then
    return null;
  end if;
  v_config := v_value::jsonb;

  select config_value into v_server_secret
  from wts_internal.assistant_runtime_config
  where config_key = 'tick_secret';

  -- Keys only with the server secret; everyone else gets masked hints.
  if p_with_key is true and coalesce(p_secret, '') <> ''
     and p_secret = v_server_secret then
    return v_config;
  end if;
  return wts_internal.assistant_model_public_config(v_config);
exception when others then
  return null;
end;
$function$;

create or replace function public.school_assistant_model_config_save(
  p_config jsonb,
  p_by text default null,
  p_secret text default null
)
returns jsonb
language plpgsql
security definer
set search_path to 'pg_catalog', 'public', 'wts_internal'
as $function$
declare
  v_server_secret text;
  v_next jsonb;
begin
  select config_value into v_server_secret
  from wts_internal.assistant_runtime_config
  where config_key = 'tick_secret';

  if coalesce(p_secret, '') = '' or p_secret <> v_server_secret then
    return jsonb_build_object('ok', false, 'code', 'ASSISTANT_ADMIN_REQUIRED');
  end if;
  if p_config is null or coalesce(p_config #>> '{staff,primary,model}', '') = '' then
    return jsonb_build_object('ok', false, 'code', 'ASSISTANT_MODEL_REQUIRED');
  end if;

  v_next := p_config || jsonb_build_object(
    'updated_at', now(),
    'updated_by', coalesce(p_by, ''));
  insert into wts_internal.assistant_runtime_config (config_key, config_value, updated_at)
  values ('school_model_config', v_next::text, now())
  on conflict (config_key) do update
    set config_value = excluded.config_value,
        updated_at = now();
  return jsonb_build_object(
    'ok', true,
    'config', wts_internal.assistant_model_public_config(v_next));
end;
$function$;

create or replace function public.school_assistant_model_config_clear(p_secret text default null)
returns jsonb
language plpgsql
security definer
set search_path to 'pg_catalog', 'public', 'wts_internal'
as $function$
declare
  v_server_secret text;
begin
  select config_value into v_server_secret
  from wts_internal.assistant_runtime_config
  where config_key = 'tick_secret';

  if coalesce(p_secret, '') = '' or p_secret <> v_server_secret then
    return jsonb_build_object('ok', false, 'code', 'ASSISTANT_ADMIN_REQUIRED');
  end if;

  delete from wts_internal.assistant_runtime_config where config_key = 'school_model_config';
  return jsonb_build_object('ok', true);
end;
$function$;

create or replace function public.school_assistant_model_usage_record(
  p_secret text,
  p_scope text,
  p_provider text,
  p_model text,
  p_ok boolean,
  p_status integer,
  p_code text,
  p_ms integer,
  p_fallback boolean,
  p_input_tokens bigint default 0,
  p_output_tokens bigint default 0
)
returns jsonb
language plpgsql
security definer
set search_path to 'pg_catalog', 'public', 'wts_internal'
as $function$
declare
  v_server_secret text;
begin
  select config_value into v_server_secret
  from wts_internal.assistant_runtime_config
  where config_key = 'tick_secret';

  if coalesce(p_secret, '') = '' or p_secret <> v_server_secret then
    return jsonb_build_object('ok', false, 'code', 'ASSISTANT_ADMIN_REQUIRED');
  end if;

  insert into wts_internal.assistant_model_usage
    (scope, provider, model, ok, status, code, ms, fallback, input_tokens, output_tokens)
  values (
    case when p_scope = 'proprietor' then 'proprietor' else 'staff' end,
    left(coalesce(p_provider, 'custom'), 60),
    left(coalesce(p_model, ''), 120),
    coalesce(p_ok, false),
    coalesce(p_status, 0),
    left(coalesce(p_code, ''), 80),
    greatest(0, coalesce(p_ms, 0)),
    coalesce(p_fallback, false),
    greatest(0, coalesce(p_input_tokens, 0)),
    greatest(0, coalesce(p_output_tokens, 0)));
  return jsonb_build_object('ok', true);
end;
$function$;

create or replace function public.school_assistant_model_usage_summary(
  p_secret text default null,
  p_days integer default 7
)
returns jsonb
language plpgsql
security definer
set search_path to 'pg_catalog', 'public', 'wts_internal'
as $function$
declare
  v_server_secret text;
  v_days integer := greatest(1, least(90, coalesce(p_days, 7)));
begin
  select config_value into v_server_secret
  from wts_internal.assistant_runtime_config
  where config_key = 'tick_secret';

  if coalesce(p_secret, '') = '' or p_secret <> v_server_secret then
    return jsonb_build_object('ok', false, 'code', 'ASSISTANT_ADMIN_REQUIRED');
  end if;

  return jsonb_build_object(
    'ok', true,
    'days', v_days,
    'rows', coalesce((
      select jsonb_agg(row_to_json(rows)::jsonb order by rows.scope, rows.calls desc)
      from (
        select scope, provider, model,
          count(*)::integer as calls,
          count(*) filter (where not ok)::integer as failures,
          count(*) filter (where fallback)::integer as fallbacks,
          coalesce(sum(input_tokens + output_tokens), 0)::bigint as total_tokens,
          coalesce(round(avg(ms))::integer, 0) as avg_ms
        from wts_internal.assistant_model_usage
        where created_at >= now() - make_interval(days => v_days)
        group by scope, provider, model
      ) rows
    ), '[]'::jsonb));
end;
$function$;

revoke all on function public.school_assistant_model_config_read(boolean, text),
  public.school_assistant_model_config_save(jsonb, text, text),
  public.school_assistant_model_config_clear(text),
  public.school_assistant_model_usage_record(text, text, text, text, boolean, integer, text, integer, boolean, bigint, bigint),
  public.school_assistant_model_usage_summary(text, integer)
  from public, authenticated;
grant execute on function public.school_assistant_model_config_read(boolean, text),
  public.school_assistant_model_config_save(jsonb, text, text),
  public.school_assistant_model_config_clear(text),
  public.school_assistant_model_usage_record(text, text, text, text, boolean, integer, text, integer, boolean, bigint, bigint),
  public.school_assistant_model_usage_summary(text, integer)
  to anon, service_role;

notify pgrst, 'reload schema';
