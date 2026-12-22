-- The portal uses the publishable key. Keep the ID-only RPC private.
create function public.assistant_topics_session(p_session_id uuid,p_session_secret text,p_surface text,p_owner uuid,p_id uuid,p_revision uuid,p_topic jsonb)
returns jsonb language plpgsql security definer set search_path = pg_catalog as $$
declare c jsonb; denied constant jsonb := jsonb_build_object('ok',false);
begin
  if nullif(p_session_secret,'') is null then return denied; end if;
  if p_surface='staff' then
    c := public.staff_assistant_context(p_session_id,p_session_secret);
    if c->>'ok' is distinct from 'true' then return denied; end if;
    if c->>'is_management' is distinct from 'true' and
      (c#>>'{policy,enabled}'='false' or c#>>'{policy,reads_enabled}'='false') then return denied; end if;
  elsif p_surface='management' then
    c := public.school_staff_workspace_read_session_api(p_session_id,p_session_secret);
    if c->>'ok' is distinct from 'true' then return denied; end if;
    if not (lower(coalesce(nullif(c#>>'{institutional_authority,classification}',''),c#>>'{summary,institutional_authority,classification}',''))='proprietor'
      and (coalesce(c#>>'{institutional_authority,active}','')='true' or coalesce(c#>>'{summary,institutional_authority,active}','')='true')) then
      c := public.school_profile_portfolios_read(p_session_id,p_session_secret,'staff',null,null,null,null);
      if c->>'ok' is distinct from 'true' or not exists (select 1 from jsonb_array_elements(c->'portfolios') x
        where lower(trim(coalesce(nullif(x->>'portfolio_name',''),nullif(x->>'name',''),x->>'office_name')))='vice principal') then return denied; end if;
    end if;
  else return denied; end if;
  return public.assistant_topics_api(p_session_id,p_surface,p_owner,p_id,p_revision,p_topic);
end $$;
revoke all on function public.assistant_topics_session(uuid,text,text,uuid,uuid,uuid,jsonb) from public,authenticated;
grant execute on function public.assistant_topics_session(uuid,text,text,uuid,uuid,uuid,jsonb) to anon,service_role;
notify pgrst,'reload schema';
