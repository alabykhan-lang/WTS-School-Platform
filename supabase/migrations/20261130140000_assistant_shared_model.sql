-- One model for the whole school.
--
-- The developer account picks the model; its key is kept here, on the server,
-- so the proprietor's account answers through the same model. The key never
-- goes back to the browser: reads without p_with_key and p_secret drop it.

create or replace function public.school_assistant_model_read(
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
  where config_key = 'school_model';
  if coalesce(v_value, '') = '' then
    return null;
  end if;
  v_config := v_value::jsonb;

  select config_value into v_server_secret
  from wts_internal.assistant_runtime_config
  where config_key = 'tick_secret';

  -- Only reveal the provider key when explicitly requested AND verified
  -- with the server secret.
  if p_with_key is true and (coalesce(p_secret, '') = '' or p_secret <> v_server_secret) then
    v_config := v_config - 'key';
  elsif p_with_key is not true then
    v_config := v_config - 'key';
  end if;
  return v_config || jsonb_build_object('has_key', coalesce(v_value::jsonb ->> 'key', '') <> '');
exception when others then
  return null;
end;
$function$;

revoke all on function public.school_assistant_model_read(boolean, text) from public, authenticated;
grant execute on function public.school_assistant_model_read(boolean, text) to anon, service_role;

create or replace function public.school_assistant_model_save(
  p_model text,
  p_label text default null,
  p_url text default null,
  p_key text default null,
  p_effort text default null,
  p_by text default null,
  p_secret text default null
)
returns jsonb
language plpgsql
security definer
set search_path to 'pg_catalog', 'public', 'wts_internal'
as $function$
declare
  v_old jsonb;
  v_next jsonb;
  v_key text;
  v_server_secret text;
begin
  if coalesce(btrim(p_model), '') = '' then
    return jsonb_build_object('ok', false, 'code', 'ASSISTANT_MODEL_REQUIRED');
  end if;

  select config_value into v_server_secret
  from wts_internal.assistant_runtime_config
  where config_key = 'tick_secret';

  if coalesce(p_secret, '') = '' or p_secret <> v_server_secret then
    return jsonb_build_object('ok', false, 'code', 'ASSISTANT_ADMIN_REQUIRED');
  end if;

  v_old := public.school_assistant_model_read(true, v_server_secret);
  if v_old is null then
    v_old := '{}'::jsonb;
  end if;

  -- An empty key keeps the one already saved for the school.
  v_key := coalesce(nullif(btrim(p_key), ''), v_old ->> 'key', '');
  v_next := jsonb_build_object(
    'model', btrim(p_model),
    'label', coalesce(nullif(btrim(p_label), ''), btrim(p_model)),
    'url', coalesce(nullif(btrim(p_url), ''), v_old ->> 'url', ''),
    'key', v_key,
    'effort', coalesce(nullif(btrim(p_effort), ''), v_old ->> 'effort', ''),
    'updated_at', now(),
    'updated_by', coalesce(p_by, '')
  );
  insert into wts_internal.assistant_runtime_config (config_key, config_value, updated_at)
  values ('school_model', v_next::text, now())
  on conflict (config_key) do update
    set config_value = excluded.config_value,
        updated_at = now();
  return (v_next - 'key') || jsonb_build_object('ok', true, 'has_key', v_key <> '');
end;
$function$;

revoke all on function public.school_assistant_model_save(text, text, text, text, text, text, text) from public, authenticated;
grant execute on function public.school_assistant_model_save(text, text, text, text, text, text, text) to anon, service_role;

create or replace function public.school_assistant_model_clear(p_secret text default null)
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

  delete from wts_internal.assistant_runtime_config where config_key = 'school_model';
  return jsonb_build_object('ok', true);
end;
$function$;

revoke all on function public.school_assistant_model_clear(text) from public, authenticated;
grant execute on function public.school_assistant_model_clear(text) to anon, service_role;
