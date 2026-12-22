create table wts_internal.assistant_topics (
  account_id uuid not null references public.school_identity_accounts(id) on delete cascade,
  surface text not null check (surface in ('staff','management')),
  topic_id uuid not null,
  revision uuid not null default gen_random_uuid(),
  topic jsonb not null,
  changed_at timestamptz not null default now(),
  primary key(account_id,surface,topic_id)
);
alter table wts_internal.assistant_topics enable row level security;
revoke all on wts_internal.assistant_topics from public,anon,authenticated;

-- Only the server route may call this, after checking the appropriate assistant gate.
create function public.assistant_topics_api(p_session_id uuid,p_surface text,p_owner uuid,p_id uuid,p_revision uuid,p_topic jsonb)
returns jsonb language plpgsql security definer set search_path = pg_catalog as $$
declare a uuid; v uuid; items jsonb;
begin
  select identity_account_id into a from public.school_identity_sessions
    where id=p_session_id and revoked_at is null and expires_at>now();
  if a is null or p_surface not in ('staff','management') then return jsonb_build_object('ok',false); end if;
  if p_id is null then
    select coalesce(jsonb_agg(topic || jsonb_build_object('revision',revision) order by changed_at desc),'[]'::jsonb)
      into items from wts_internal.assistant_topics where account_id=a and surface=p_surface;
    return jsonb_build_object('ok',true,'owner',a,'threads',items);
  end if;
  if a is distinct from p_owner then return jsonb_build_object('ok',false); end if;
  if p_topic is null then
    delete from wts_internal.assistant_topics where account_id=a and surface=p_surface and topic_id=p_id and revision=p_revision returning revision into v;
  elsif p_revision is null then
    insert into wts_internal.assistant_topics(account_id,surface,topic_id,topic) values(a,p_surface,p_id,p_topic) on conflict do nothing returning revision into v;
  else
    update wts_internal.assistant_topics set topic=p_topic,changed_at=now(),revision=gen_random_uuid()
      where account_id=a and surface=p_surface and topic_id=p_id and revision=p_revision returning revision into v;
  end if;
  return jsonb_build_object('ok',v is not null,'revision',v);
end $$;
revoke all on function public.assistant_topics_api(uuid,text,uuid,uuid,uuid,jsonb) from public,anon,authenticated;
grant execute on function public.assistant_topics_api(uuid,text,uuid,uuid,uuid,jsonb) to service_role;
