-- Notifications for the proprietor assistant, and durable background jobs.
--
-- Notifications are raised from the data layer (mark saves and learner
-- changes), never only from a screen, so an assistant action, a Results Portal
-- save and a Registry change all notify. Push delivery is drained by a worker
-- through pg_cron + pg_net, so a closed app loses nothing.

create extension if not exists pg_cron;
create extension if not exists pg_net;

-- ---------------------------------------------------------------------------
-- Storage
-- ---------------------------------------------------------------------------

create table if not exists wts_internal.assistant_push_subscriptions (
  subscription_id uuid primary key default gen_random_uuid(),
  person_id uuid not null references public.school_people(id) on delete cascade,
  endpoint text not null unique,
  p256dh text not null,
  auth text not null,
  user_agent text,
  created_at timestamptz not null default now(),
  last_seen_at timestamptz not null default now(),
  last_success_at timestamptz,
  failure_count integer not null default 0
);

create index if not exists idx_assistant_push_person
  on wts_internal.assistant_push_subscriptions (person_id);

create table if not exists wts_internal.assistant_notifications (
  notification_id uuid primary key default gen_random_uuid(),
  person_id uuid not null references public.school_people(id) on delete cascade,
  kind text not null,
  title text not null,
  body text not null,
  url text not null default '/assistant',
  class_key text,
  subject_index integer,
  student_id uuid,
  meta jsonb,
  created_at timestamptz not null default now(),
  read_at timestamptz,
  push_status text not null default 'pending' check (push_status in ('pending', 'sending', 'sent', 'skipped', 'failed')),
  push_attempts integer not null default 0,
  push_next_at timestamptz not null default now(),
  push_last_at timestamptz
);

create index if not exists idx_assistant_notifications_person
  on wts_internal.assistant_notifications (person_id, created_at desc);

create index if not exists idx_assistant_notifications_pending
  on wts_internal.assistant_notifications (push_next_at)
  where push_status = 'pending';

-- A score save writes one audit row per learner per component. Those rows are
-- folded into one batch per save, so one batch sends one summary.
create table if not exists wts_internal.assistant_event_batches (
  batch_key text primary key,
  kind text not null,
  class_key text,
  subject_index integer,
  actor_person_id uuid,
  student_ids uuid[] not null default '{}',
  components text[] not null default '{}',
  created_at timestamptz not null default now(),
  last_at timestamptz not null default now(),
  dispatched_at timestamptz
);

create index if not exists idx_assistant_batches_ripe
  on wts_internal.assistant_event_batches (last_at)
  where dispatched_at is null;

-- Worker authorisation for the pg_net call.
create table if not exists wts_internal.assistant_runtime_config (
  config_key text primary key,
  config_value text not null,
  updated_at timestamptz not null default now()
);

create or replace function wts_internal.assistant_recipients()
returns setof uuid
language sql
stable
security definer
set search_path to 'pg_catalog', 'public'
as $function$
  select p.id
  from public.school_people p
  where p.person_status = 'active'
    and p.institutional_classification in ('proprietor', 'system_owner')
  union
  select p.id
  from public.school_people p
  join public.school_identity_accounts a
    on a.person_id = p.id
   and a.account_status = 'active'
   and a.login_email in ('sambour12@gmail.com', 'alabykhan@gmail.com')
  where p.person_status = 'active';
$function$;

-- ---------------------------------------------------------------------------
-- Notification creation
-- ---------------------------------------------------------------------------

create or replace function wts_internal.assistant_notify(
  p_kind text,
  p_title text,
  p_body text,
  p_class_key text default null,
  p_subject_index integer default null,
  p_student_id uuid default null,
  p_meta jsonb default null
)
returns jsonb
language plpgsql
security definer
set search_path to 'pg_catalog', 'public', 'wts_internal'
as $function$
declare
  v_person uuid;
  v_id uuid;
begin
  for v_person in select wts_internal.assistant_recipients() loop
    insert into wts_internal.assistant_notifications
      (person_id, kind, title, body, class_key, subject_index, student_id, meta)
    values
      (v_person, p_kind, left(p_title, 90), left(p_body, 240), p_class_key, p_subject_index, p_student_id, p_meta)
    returning notification_id into v_id;

    update wts_internal.assistant_notifications
       set url = '/assistant?notice=' || v_id
     where notification_id = v_id;
  end loop;
  return jsonb_build_object('ok', true);
end;
$function$;

revoke all on function wts_internal.assistant_notify(text, text, text, text, integer, uuid, jsonb)
  from public, authenticated;
grant execute on function wts_internal.assistant_notify(text, text, text, text, integer, uuid, jsonb)
  to anon;

-- Marks saved in one save become one summary.
create or replace function wts_internal.assistant_score_audit_notify()
returns trigger
language plpgsql
security definer
set search_path to 'pg_catalog', 'public', 'wts_internal'
as $function$
begin
  if new.success is not true then return new; end if;

  insert into wts_internal.assistant_event_batches as b
    (batch_key, kind, class_key, subject_index, actor_person_id, student_ids, components, last_at)
  values
    (coalesce(nullif(new.request_id::text, ''), 'tx:' || txid_current()::text) || ':' || coalesce(new.class_key, ''),
     'scores', new.class_key, new.subject_index, new.actor_person_id,
     array[new.student_id], array[new.component], now())
  on conflict (batch_key) do update
    set student_ids = array(select distinct unnest(b.student_ids || excluded.student_ids)),
        components = array(select distinct unnest(b.components || excluded.components)),
        last_at = now(),
        dispatched_at = null;

  return new;
end;
$function$;

drop trigger if exists assistant_score_audit_notify on public.school_result_score_audit;
create trigger assistant_score_audit_notify
  after insert on public.school_result_score_audit
  for each row
  execute function wts_internal.assistant_score_audit_notify();

-- A new learner, batched per transaction and class; archive and restore alone.
create or replace function wts_internal.assistant_student_notify()
returns trigger
language plpgsql
security definer
set search_path to 'pg_catalog', 'public', 'wts_internal'
as $function$
begin
  if tg_op = 'INSERT' then
    insert into wts_internal.assistant_event_batches as b
      (batch_key, kind, class_key, actor_person_id, components, last_at)
    values
      ('added:' || txid_current()::text || ':' || coalesce(new.class_key, ''),
       'student_added', new.class_key, null, array[new.name], now())
    on conflict (batch_key) do update
      set components = b.components || excluded.components,
          last_at = now(),
          dispatched_at = null;
    return new;
  end if;

  if tg_op = 'UPDATE' and old.archived is distinct from new.archived then
    perform wts_internal.assistant_notify(
      case when new.archived then 'student_archived' else 'student_restored' end,
      case when new.archived then 'Learner archived' else 'Learner restored' end,
      case when new.archived
        then new.name || ' (' || coalesce((select display_name from public.school_classes where class_key = new.class_key), new.class_key) || ') was archived.'
        else new.name || ' (' || coalesce((select display_name from public.school_classes where class_key = new.class_key), new.class_key) || ') was restored.'
      end,
      new.class_key, null, new.id);
  end if;
  return new;
end;
$function$;

drop trigger if exists assistant_student_notify on public.students;
create trigger assistant_student_notify
  after insert or update of archived on public.students
  for each row
  execute function wts_internal.assistant_student_notify();

-- ---------------------------------------------------------------------------
-- Dispatch: ripe batches -> notifications, then claim a page for sending
-- ---------------------------------------------------------------------------

create or replace function public.school_assistant_notification_dispatch(p_limit integer default 40)
returns jsonb
language plpgsql
security definer
set search_path to 'pg_catalog', 'public', 'wts_internal'
as $function$
declare
  v_batch record;
  v_title text;
  v_body text;
  v_made jsonb;
  v_rows jsonb;
  v_components text;
  v_class text;
  v_subject text;
  v_actor text;
  v_count integer;
begin
  -- A killed sender must not hold a row forever.
  update wts_internal.assistant_notifications
     set push_status = 'pending', push_next_at = now()
   where push_status = 'sending' and push_last_at < now() - interval '5 minutes';

  for v_batch in
    select * from wts_internal.assistant_event_batches
     where dispatched_at is null and last_at < now() - interval '40 seconds'
     order by last_at
     limit 50
     for update skip locked
  loop
    v_class := coalesce((select display_name from public.school_classes where class_key = v_batch.class_key), v_batch.class_key, 'the school');

    if v_batch.kind = 'scores' then
      v_count := coalesce(array_length(v_batch.student_ids, 1), 0);
      v_subject := coalesce((select subject_name from public.result_subject_catalog
                              where class_key = v_batch.class_key and subject_index = v_batch.subject_index), '');
      v_components := array_to_string(array(select case component
                                               when 'ca1' then 'CA1' when 'ca2' then 'CA2' when 'ca3' then 'CA3'
                                               when 'exam' then 'Exam' else component end
                                             from unnest(v_batch.components) as component), ', ');
      v_actor := coalesce((select full_name from public.school_people where id = v_batch.actor_person_id), 'Someone');
      v_title := 'Scores recorded';
      v_body := v_class || case when v_subject <> '' then ' · ' || v_subject else '' end
        || ' — ' || v_count || case when v_count = 1 then ' learner' else ' learners' end
        || case when v_components <> '' then ' (' || v_components || ')' else '' end
        || ' by ' || v_actor || '.';
      v_made := wts_internal.assistant_notify('scores', v_title, v_body, v_batch.class_key, v_batch.subject_index, null,
        jsonb_build_object('learners', v_count, 'components', v_batch.components, 'actor', v_actor));
    else
      v_count := coalesce(array_length(v_batch.components, 1), 0);
      v_title := case when v_count = 1 then 'New learner added' else 'New learners added' end;
      v_body := case when v_count = 1
        then v_batch.components[1] || ' joined ' || v_class || '.'
        else v_count || ' learners joined ' || v_class || ': '
          || array_to_string(v_batch.components[1:3], ', ')
          || case when v_count > 3 then ' and ' || (v_count - 3) || ' more.' else '.' end
      end;
      v_made := wts_internal.assistant_notify('student_added', v_title, v_body, v_batch.class_key, null, null,
        jsonb_build_object('learners', v_count, 'names', v_batch.components[1:5]));
    end if;

    update wts_internal.assistant_event_batches set dispatched_at = now() where batch_key = v_batch.batch_key;
  end loop;

  with claimed as (
    select notification_id
      from wts_internal.assistant_notifications
     where push_status = 'pending' and push_next_at <= now()
     order by created_at
     limit greatest(1, least(coalesce(p_limit, 40), 100))
     for update skip locked
  ), touched as (
    update wts_internal.assistant_notifications n
       set push_status = 'sending', push_attempts = n.push_attempts + 1, push_last_at = now()
      from claimed c
     where n.notification_id = c.notification_id
    returning n.*
  )
  select coalesce(jsonb_agg(jsonb_build_object(
           'notification_id', t.notification_id,
           'person_id', t.person_id,
           'kind', t.kind,
           'title', t.title,
           'body', t.body,
           'url', t.url,
           'attempts', t.push_attempts,
           'subscriptions', coalesce((
             select jsonb_agg(jsonb_build_object(
               'subscription_id', s.subscription_id,
               'endpoint', s.endpoint,
               'p256dh', s.p256dh,
               'auth', s.auth))
             from wts_internal.assistant_push_subscriptions s
             where s.person_id = t.person_id
           ), '[]'::jsonb)
         )), '[]'::jsonb)
    into v_rows
    from touched t;

  return jsonb_build_object('ok', true, 'items', v_rows);
end;
$function$;

revoke all on function public.school_assistant_notification_dispatch(integer) from public, authenticated;
grant execute on function public.school_assistant_notification_dispatch(integer) to anon;

create or replace function public.school_assistant_notification_delivery(
  p_notification_id uuid,
  p_status text,
  p_retry boolean default false,
  p_subscription_id uuid default null,
  p_dead boolean default false
)
returns jsonb
language plpgsql
security definer
set search_path to 'pg_catalog', 'public', 'wts_internal'
as $function$
declare
  v_attempts integer;
begin
  if p_status not in ('sent', 'skipped', 'failed') then
    return jsonb_build_object('ok', false, 'code', 'ASSISTANT_NOTIFY_STATUS_INVALID');
  end if;

  if p_dead and p_subscription_id is not null then
    delete from wts_internal.assistant_push_subscriptions where subscription_id = p_subscription_id;
  elsif p_subscription_id is not null then
    update wts_internal.assistant_push_subscriptions
       set last_success_at = case when p_status = 'sent' then now() else last_success_at end,
           failure_count = case when p_status = 'sent' then 0 else failure_count + 1 end
     where subscription_id = p_subscription_id;
  end if;

  select push_attempts into v_attempts from wts_internal.assistant_notifications where notification_id = p_notification_id;

  update wts_internal.assistant_notifications
     set push_status = case when p_retry and coalesce(v_attempts, 0) < 3 then 'pending' else p_status end,
         push_next_at = case when p_retry and coalesce(v_attempts, 0) < 3
                             then now() + make_interval(secs => 30 * coalesce(v_attempts, 1)) else push_next_at end,
         push_last_at = now()
   where notification_id = p_notification_id;

  return jsonb_build_object('ok', true);
end;
$function$;

revoke all on function public.school_assistant_notification_delivery(uuid, text, boolean, uuid, boolean) from public, authenticated;
grant execute on function public.school_assistant_notification_delivery(uuid, text, boolean, uuid, boolean) to anon;

-- Creation from the worker (job finished / failed).
create or replace function public.school_assistant_notification_create(
  p_person_id uuid,
  p_kind text,
  p_title text,
  p_body text,
  p_url text default '/assistant',
  p_meta jsonb default null
)
returns jsonb
language plpgsql
security definer
set search_path to 'pg_catalog', 'public', 'wts_internal'
as $function$
declare
  v_id uuid;
begin
  insert into wts_internal.assistant_notifications (person_id, kind, title, body, url, meta)
  values (p_person_id, p_kind, left(p_title, 90), left(p_body, 240), coalesce(p_url, '/assistant'), p_meta)
  returning notification_id into v_id;
  return jsonb_build_object('ok', true, 'notification_id', v_id);
end;
$function$;

revoke all on function public.school_assistant_notification_create(uuid, text, text, text, text, jsonb) from public, authenticated;
grant execute on function public.school_assistant_notification_create(uuid, text, text, text, text, jsonb) to anon;

-- ---------------------------------------------------------------------------
-- Client RPCs (session scoped)
-- ---------------------------------------------------------------------------

create or replace function public.school_assistant_push_subscribe(
  p_session_id uuid,
  p_session_secret text,
  p_endpoint text,
  p_p256dh text,
  p_auth text,
  p_user_agent text default null
)
returns jsonb
language plpgsql
security definer
set search_path to 'pg_catalog', 'public', 'wts_internal'
as $function$
declare
  v_session jsonb;
  v_person uuid;
begin
  v_session := public.school_identity_session_validate(p_session_id, p_session_secret, 'staff_self_service');
  if coalesce((v_session ->> 'ok')::boolean, false) is not true then return v_session; end if;
  v_person := (v_session ->> 'person_id')::uuid;

  if coalesce(p_endpoint, '') = '' or coalesce(p_p256dh, '') = '' or coalesce(p_auth, '') = '' then
    return jsonb_build_object('ok', false, 'code', 'ASSISTANT_PUSH_SUBSCRIPTION_INVALID');
  end if;

  insert into wts_internal.assistant_push_subscriptions (person_id, endpoint, p256dh, auth, user_agent)
  values (v_person, left(p_endpoint, 600), p_p256dh, p_auth, left(coalesce(p_user_agent, ''), 300))
  on conflict (endpoint) do update
    set person_id = v_person,
        p256dh = excluded.p256dh,
        auth = excluded.auth,
        user_agent = excluded.user_agent,
        last_seen_at = now(),
        failure_count = 0;

  return jsonb_build_object('ok', true);
end;
$function$;

revoke all on function public.school_assistant_push_subscribe(uuid, text, text, text, text, text) from public, authenticated;
grant execute on function public.school_assistant_push_subscribe(uuid, text, text, text, text, text) to anon;

create or replace function public.school_assistant_push_unsubscribe(
  p_session_id uuid,
  p_session_secret text,
  p_endpoint text
)
returns jsonb
language plpgsql
security definer
set search_path to 'pg_catalog', 'public', 'wts_internal'
as $function$
declare
  v_session jsonb;
begin
  v_session := public.school_identity_session_validate(p_session_id, p_session_secret, 'staff_self_service');
  if coalesce((v_session ->> 'ok')::boolean, false) is not true then return v_session; end if;
  delete from wts_internal.assistant_push_subscriptions
   where endpoint = p_endpoint and person_id = (v_session ->> 'person_id')::uuid;
  return jsonb_build_object('ok', true);
end;
$function$;

revoke all on function public.school_assistant_push_unsubscribe(uuid, text, text) from public, authenticated;
grant execute on function public.school_assistant_push_unsubscribe(uuid, text, text) to anon;

create or replace function public.school_assistant_notifications_list(
  p_session_id uuid,
  p_session_secret text,
  p_limit integer default 40
)
returns jsonb
language plpgsql
security definer
set search_path to 'pg_catalog', 'public', 'wts_internal'
as $function$
declare
  v_session jsonb;
  v_person uuid;
  v_rows jsonb;
  v_unread integer;
begin
  v_session := public.school_identity_session_validate(p_session_id, p_session_secret, 'staff_self_service');
  if coalesce((v_session ->> 'ok')::boolean, false) is not true then return v_session; end if;
  v_person := (v_session ->> 'person_id')::uuid;

  select count(*) into v_unread
    from wts_internal.assistant_notifications
   where person_id = v_person and read_at is null;

  select coalesce(jsonb_agg(jsonb_build_object(
           'notification_id', n.notification_id,
           'kind', n.kind,
           'title', n.title,
           'body', n.body,
           'url', n.url,
           'class_key', n.class_key,
           'created_at', n.created_at,
           'read', n.read_at is not null)), '[]'::jsonb)
    into v_rows
    from (select * from wts_internal.assistant_notifications
           where person_id = v_person
           order by created_at desc
           limit greatest(1, least(coalesce(p_limit, 40), 100))) n;

  return jsonb_build_object('ok', true, 'unread', v_unread, 'items', v_rows);
end;
$function$;

revoke all on function public.school_assistant_notifications_list(uuid, text, integer) from public, authenticated;
grant execute on function public.school_assistant_notifications_list(uuid, text, integer) to anon;

create or replace function public.school_assistant_notifications_read(
  p_session_id uuid,
  p_session_secret text,
  p_notification_id uuid
)
returns jsonb
language plpgsql
security definer
set search_path to 'pg_catalog', 'public', 'wts_internal'
as $function$
declare
  v_session jsonb;
begin
  v_session := public.school_identity_session_validate(p_session_id, p_session_secret, 'staff_self_service');
  if coalesce((v_session ->> 'ok')::boolean, false) is not true then return v_session; end if;
  update wts_internal.assistant_notifications
     set read_at = coalesce(read_at, now())
   where notification_id = p_notification_id and person_id = (v_session ->> 'person_id')::uuid;
  return jsonb_build_object('ok', true);
end;
$function$;

revoke all on function public.school_assistant_notifications_read(uuid, text, uuid) from public, authenticated;
grant execute on function public.school_assistant_notifications_read(uuid, text, uuid) to anon;

create or replace function public.school_assistant_notifications_read_all(
  p_session_id uuid,
  p_session_secret text
)
returns jsonb
language plpgsql
security definer
set search_path to 'pg_catalog', 'public', 'wts_internal'
as $function$
declare
  v_session jsonb;
begin
  v_session := public.school_identity_session_validate(p_session_id, p_session_secret, 'staff_self_service');
  if coalesce((v_session ->> 'ok')::boolean, false) is not true then return v_session; end if;
  update wts_internal.assistant_notifications
     set read_at = coalesce(read_at, now())
   where person_id = (v_session ->> 'person_id')::uuid and read_at is null;
  return jsonb_build_object('ok', true);
end;
$function$;

revoke all on function public.school_assistant_notifications_read_all(uuid, text) from public, authenticated;
grant execute on function public.school_assistant_notifications_read_all(uuid, text) to anon;

-- ---------------------------------------------------------------------------
-- Durable jobs
-- ---------------------------------------------------------------------------

alter table wts_internal.assistant_jobs add column if not exists payload jsonb;
alter table wts_internal.assistant_jobs add column if not exists attempts integer not null default 0;
alter table wts_internal.assistant_jobs add column if not exists heartbeat_at timestamptz;
alter table wts_internal.assistant_jobs add column if not exists thread_id text;
alter table wts_internal.assistant_jobs add column if not exists next_attempt_at timestamptz not null default now();

do $$
begin
  alter table wts_internal.assistant_jobs drop constraint if exists assistant_jobs_status_check;
  alter table wts_internal.assistant_jobs
    add constraint assistant_jobs_status_check
    check (status in ('queued', 'running', 'done', 'error'));
end $$;

create index if not exists idx_assistant_jobs_claimable
  on wts_internal.assistant_jobs (next_attempt_at)
  where status in ('queued', 'running');

create or replace function public.school_assistant_job_enqueue(
  p_session_id uuid,
  p_session_secret text,
  p_job_id uuid,
  p_payload jsonb,
  p_thread_id text default null
)
returns jsonb
language plpgsql
security definer
set search_path to 'pg_catalog', 'extensions', 'public', 'wts_internal'
as $function$
declare
  v_session jsonb;
begin
  v_session := public.school_identity_session_validate(p_session_id, p_session_secret, 'staff_self_service');
  if coalesce((v_session ->> 'ok')::boolean, false) is not true then return v_session; end if;

  delete from wts_internal.assistant_jobs where created_at < now() - interval '2 days';

  insert into wts_internal.assistant_jobs (job_id, person_id, status, payload, thread_id, created_at, updated_at, next_attempt_at)
  values (p_job_id, (v_session ->> 'person_id')::uuid, 'queued', p_payload, p_thread_id, now(), now(), now())
  on conflict (job_id) do nothing;

  return jsonb_build_object('ok', true, 'job_id', p_job_id, 'status', 'queued');
end;
$function$;

revoke all on function public.school_assistant_job_enqueue(uuid, text, uuid, jsonb, text) from public, authenticated;
grant execute on function public.school_assistant_job_enqueue(uuid, text, uuid, jsonb, text) to anon;

-- Claim a queued job, or re-claim a running one whose worker stopped feeding a
-- heartbeat. Attempts are bounded so a poisoned job cannot loop forever.
create or replace function public.school_assistant_job_claim(
  p_session_id uuid,
  p_session_secret text,
  p_job_id uuid
)
returns jsonb
language plpgsql
security definer
set search_path to 'pg_catalog', 'extensions', 'public', 'wts_internal'
as $function$
declare
  v_session jsonb;
  v_person uuid;
  v_job wts_internal.assistant_jobs%rowtype;
begin
  v_session := public.school_identity_session_validate(p_session_id, p_session_secret, 'staff_self_service');
  if coalesce((v_session ->> 'ok')::boolean, false) is not true then return v_session; end if;
  v_person := (v_session ->> 'person_id')::uuid;

  update wts_internal.assistant_jobs
     set status = 'running',
         attempts = attempts + 1,
         heartbeat_at = now(),
         updated_at = now()
   where job_id = p_job_id
     and person_id = v_person
     and attempts < 3
     and (status = 'queued'
          or (status = 'running' and coalesce(heartbeat_at, updated_at) < now() - interval '90 seconds'))
  returning * into v_job;

  if not found then
    select * into v_job from wts_internal.assistant_jobs where job_id = p_job_id and person_id = v_person;
    if not found then return jsonb_build_object('ok', false, 'code', 'ASSISTANT_JOB_NOT_FOUND'); end if;
    return jsonb_build_object('ok', true, 'claimed', false, 'status', v_job.status, 'attempts', v_job.attempts);
  end if;

  return jsonb_build_object('ok', true, 'claimed', true, 'status', v_job.status, 'attempts', v_job.attempts,
    'payload', v_job.payload, 'thread_id', v_job.thread_id);
end;
$function$;

revoke all on function public.school_assistant_job_claim(uuid, text, uuid) from public, authenticated;
grant execute on function public.school_assistant_job_claim(uuid, text, uuid) to anon;

create or replace function public.school_assistant_job_heartbeat(
  p_session_id uuid,
  p_session_secret text,
  p_job_id uuid,
  p_progress text default null
)
returns jsonb
language plpgsql
security definer
set search_path to 'pg_catalog', 'extensions', 'public', 'wts_internal'
as $function$
declare
  v_session jsonb;
begin
  v_session := public.school_identity_session_validate(p_session_id, p_session_secret, 'staff_self_service');
  if coalesce((v_session ->> 'ok')::boolean, false) is not true then return v_session; end if;

  update wts_internal.assistant_jobs
     set heartbeat_at = now(),
         updated_at = now(),
         progress = coalesce(left(p_progress, 160), progress)
   where job_id = p_job_id
     and person_id = (v_session ->> 'person_id')::uuid
     and status = 'running';

  return jsonb_build_object('ok', true);
end;
$function$;

revoke all on function public.school_assistant_job_heartbeat(uuid, text, uuid, text) from public, authenticated;
grant execute on function public.school_assistant_job_heartbeat(uuid, text, uuid, text) to anon;

-- Stale jobs for the cron: queued and overdue, or running with no heartbeat.
create or replace function public.school_assistant_jobs_stale(p_limit integer default 10)
returns jsonb
language sql
security definer
set search_path to 'pg_catalog', 'public', 'wts_internal'
as $function$
  select coalesce(jsonb_agg(jsonb_build_object('job_id', job_id, 'person_id', person_id, 'attempts', attempts)), '[]'::jsonb)
  from (select job_id, person_id, attempts
          from wts_internal.assistant_jobs
         where attempts < 3
           and ((status = 'queued' and next_attempt_at <= now())
                or (status = 'running' and coalesce(heartbeat_at, updated_at) < now() - interval '2 minutes'))
         order by created_at
         limit greatest(1, least(coalesce(p_limit, 10), 50))) s;
$function$;

revoke all on function public.school_assistant_jobs_stale(integer) from public, authenticated;
grant execute on function public.school_assistant_jobs_stale(integer) to anon;

-- ---------------------------------------------------------------------------
-- Cron: every minute, ask the app to drain pushes and restart dead jobs
-- ---------------------------------------------------------------------------

create or replace function wts_internal.assistant_tick()
returns void
language plpgsql
security definer
set search_path to 'pg_catalog', 'public', 'wts_internal'
as $function$
declare
  v_secret text;
begin
  select config_value into v_secret from wts_internal.assistant_runtime_config where config_key = 'tick_secret';
  if coalesce(v_secret, '') = '' then return; end if;
  perform net.http_post(
    url := 'https://wts-school-platform.vercel.app/api/assistant/notifications/dispatch',
    headers := jsonb_build_object('Content-Type', 'application/json', 'x-assistant-tick', v_secret),
    body := '{}'::jsonb,
    timeout_milliseconds := 55000
  );
end;
$function$;

select cron.unschedule('assistant_notification_tick')
 where exists (select 1 from cron.job where jobname = 'assistant_notification_tick');

select cron.schedule('assistant_notification_tick', '* * * * *', 'select wts_internal.assistant_tick()');

-- Job reads carry the heartbeat, so the app can tell a working turn from a
-- stopped one and ask for a restart instead of spinning.
create or replace function public.school_assistant_job_read(
  p_session_id uuid,
  p_session_secret text,
  p_job_id uuid
)
returns jsonb
language plpgsql
security definer
set search_path to 'pg_catalog', 'extensions', 'public', 'wts_internal'
as $function$
declare
  v_session jsonb;
  v_person_id uuid;
  v_job wts_internal.assistant_jobs%rowtype;
begin
  v_session := public.school_identity_session_validate(p_session_id, p_session_secret, 'staff_self_service');
  if coalesce((v_session ->> 'ok')::boolean, false) is not true then
    return v_session;
  end if;

  v_person_id := (v_session ->> 'person_id')::uuid;

  select *
    into v_job
  from wts_internal.assistant_jobs
  where job_id = p_job_id
    and person_id = v_person_id;

  if not found then
    return jsonb_build_object('ok', false, 'code', 'ASSISTANT_JOB_NOT_FOUND');
  end if;

  return jsonb_build_object(
    'ok', true,
    'job_id', v_job.job_id,
    'status', v_job.status,
    'progress', v_job.progress,
    'attempts', v_job.attempts,
    'heartbeat_at', v_job.heartbeat_at,
    'result', v_job.result,
    'updated_at', v_job.updated_at
  );
end;
$function$;

revoke all on function public.school_assistant_job_read(uuid, text, uuid)
  from public, authenticated;
grant execute on function public.school_assistant_job_read(uuid, text, uuid)
  to anon;

-- Claim for the minute cron, which has no browser session. The stored session
-- in the payload is validated before the turn runs.
create or replace function public.school_assistant_job_claim_tick(p_job_id uuid)
returns jsonb
language plpgsql
security definer
set search_path to 'pg_catalog', 'extensions', 'public', 'wts_internal'
as $function$
declare
  v_job wts_internal.assistant_jobs%rowtype;
begin
  update wts_internal.assistant_jobs
     set status = 'running',
         attempts = attempts + 1,
         heartbeat_at = now(),
         updated_at = now()
   where job_id = p_job_id
     and attempts < 3
     and (status = 'queued'
          or (status = 'running' and coalesce(heartbeat_at, updated_at) < now() - interval '90 seconds'))
  returning * into v_job;

  if not found then
    return jsonb_build_object('ok', false, 'code', 'ASSISTANT_JOB_NOT_CLAIMABLE');
  end if;

  return jsonb_build_object('ok', true, 'claimed', true, 'attempts', v_job.attempts,
    'payload', v_job.payload, 'thread_id', v_job.thread_id);
end;
$function$;

revoke all on function public.school_assistant_job_claim_tick(uuid) from public, authenticated;
grant execute on function public.school_assistant_job_claim_tick(uuid) to anon;

-- The assistant session exposes the staff profile id, not the central person.
-- A notice may arrive with either, so resolve a staff profile to its person.
create or replace function public.school_assistant_notification_create(
  p_person_id uuid,
  p_kind text,
  p_title text,
  p_body text,
  p_url text default '/assistant',
  p_meta jsonb default null
)
returns jsonb
language plpgsql
security definer
set search_path to 'pg_catalog', 'public', 'wts_internal'
as $function$
declare
  v_person uuid := p_person_id;
  v_id uuid;
begin
  if v_person is null then
    return jsonb_build_object('ok', false, 'code', 'ASSISTANT_NOTICE_PERSON_REQUIRED');
  end if;

  if not exists (select 1 from public.school_people where id = v_person) then
    select central_person_id into v_person
    from public.staff_attendance_profiles
    where id = p_person_id;
  end if;

  if v_person is null or not exists (select 1 from public.school_people where id = v_person) then
    return jsonb_build_object('ok', false, 'code', 'ASSISTANT_NOTICE_PERSON_UNKNOWN');
  end if;

  insert into wts_internal.assistant_notifications (person_id, kind, title, body, url, meta)
  values (v_person, p_kind, left(p_title, 90), left(p_body, 240), coalesce(p_url, '/assistant'), p_meta)
  returning notification_id into v_id;

  return jsonb_build_object('ok', true, 'notification_id', v_id);
end;
$function$;

-- A retry goes back to the queue with a short backoff, so the minute driver
-- or the app can pick it up again without hammering a failing turn.
create or replace function public.school_assistant_job_upsert(
  p_session_id uuid,
  p_session_secret text,
  p_job_id uuid,
  p_status text,
  p_result jsonb default null
)
returns jsonb
language plpgsql
security definer
set search_path to 'pg_catalog', 'extensions', 'public', 'wts_internal'
as $function$
declare
  v_session jsonb;
  v_person_id uuid;
begin
  v_session := public.school_identity_session_validate(p_session_id, p_session_secret, 'staff_self_service');
  if coalesce((v_session ->> 'ok')::boolean, false) is not true then
    return v_session;
  end if;

  v_person_id := (v_session ->> 'person_id')::uuid;

  if p_status not in ('queued', 'running', 'done', 'error') then
    return jsonb_build_object('ok', false, 'code', 'ASSISTANT_JOB_STATUS_INVALID');
  end if;

  delete from wts_internal.assistant_jobs
  where created_at < now() - interval '1 day';

  insert into wts_internal.assistant_jobs (job_id, person_id, status, result, created_at, updated_at, next_attempt_at)
  values (p_job_id, v_person_id, p_status, p_result, now(), now(), now())
  on conflict (job_id) do update
    set status = excluded.status,
        result = excluded.result,
        updated_at = now(),
        next_attempt_at = case when excluded.status = 'queued' then now() + interval '5 seconds' else wts_internal.assistant_jobs.next_attempt_at end
    where wts_internal.assistant_jobs.person_id = v_person_id;

  return jsonb_build_object('ok', true, 'job_id', p_job_id, 'status', p_status);
end;
$function$;
