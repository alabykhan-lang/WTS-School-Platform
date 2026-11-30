-- One notice per recording, not one per learner.
--
-- A whole-class sheet is saved as one call per learner, and every call mints
-- its own request id, so the old batch key (request id + class) raised a
-- separate "1 learner" notice per learner. A score batch is now keyed by the
-- class, subject, session, term and recorder, and each save joins the open
-- batch until the dispatcher has been idle for 40 seconds.
--
-- A dispatch notifies only the audit rows it has not sent yet, so a genuine
-- second recording in the same bucket still gets its own notice, and a row
-- inserted while the dispatcher is running is picked up next time instead of
-- being lost.

alter table wts_internal.assistant_event_batches
  add column if not exists audit_ids uuid[] not null default '{}',
  add column if not exists dispatched_audit_ids uuid[] not null default '{}',
  add column if not exists dispatched_student_ids uuid[] not null default '{}';

-- A subscription made from the installed app outranks a leftover browser one
-- on the same phone, so the notice lands on the app that opens it.
alter table wts_internal.assistant_push_subscriptions
  add column if not exists is_app boolean not null default false;

drop function if exists public.school_assistant_push_subscribe(uuid, text, text, text, text, text);

create or replace function public.school_assistant_push_subscribe(
  p_session_id uuid,
  p_session_secret text,
  p_endpoint text,
  p_p256dh text,
  p_auth text,
  p_user_agent text default null,
  p_is_app boolean default false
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

  insert into wts_internal.assistant_push_subscriptions (person_id, endpoint, p256dh, auth, user_agent, is_app)
  values (v_person, left(p_endpoint, 600), p_p256dh, p_auth, left(coalesce(p_user_agent, ''), 300), coalesce(p_is_app, false))
  on conflict (endpoint) do update
    set person_id = v_person,
        p256dh = excluded.p256dh,
        auth = excluded.auth,
        user_agent = excluded.user_agent,
        is_app = excluded.is_app,
        last_seen_at = now(),
        failure_count = 0;

  return jsonb_build_object('ok', true);
end;
$function$;

revoke all on function public.school_assistant_push_subscribe(uuid, text, text, text, text, text, boolean) from public, authenticated;
grant execute on function public.school_assistant_push_subscribe(uuid, text, text, text, text, text, boolean) to anon;

create or replace function wts_internal.assistant_score_audit_notify()
returns trigger
language plpgsql
security definer
set search_path to 'pg_catalog', 'public', 'wts_internal'
as $function$
declare
  v_key text;
begin
  if new.success is not true then return new; end if;

  v_key := 'scores:'
    || coalesce(new.class_key, '') || ':'
    || coalesce(new.subject_index::text, '') || ':'
    || coalesce(new.academic_session, '') || ':'
    || coalesce(new.term, '') || ':'
    || coalesce(new.actor_person_id::text, '');

  insert into wts_internal.assistant_event_batches as b
    (batch_key, kind, class_key, subject_index, actor_person_id, student_ids, components, request_id, audit_ids, last_at)
  values
    (v_key, 'scores', new.class_key, new.subject_index, new.actor_person_id,
     array[new.student_id], array[new.component], new.request_id, array[new.id], now())
  on conflict (batch_key) do update
    set student_ids = array(select distinct unnest(b.student_ids || excluded.student_ids)),
        components = array(select distinct unnest(b.components || excluded.components)),
        audit_ids = b.audit_ids || excluded.audit_ids,
        request_id = coalesce(b.request_id, excluded.request_id),
        last_at = now(),
        dispatched_at = null;

  return new;
end;
$function$;

-- New learners keep their ids beside the names, and a dispatch only speaks for
-- the learners it has not announced yet.
create or replace function wts_internal.assistant_student_notify()
returns trigger
language plpgsql
security definer
set search_path to 'pg_catalog', 'public', 'wts_internal'
as $function$
begin
  if tg_op = 'INSERT' then
    insert into wts_internal.assistant_event_batches as b
      (batch_key, kind, class_key, actor_person_id, components, student_ids, last_at)
    values
      ('added:' || txid_current()::text || ':' || coalesce(new.class_key, ''),
       'student_added', new.class_key, null, array[new.name], array[new.id], now())
    on conflict (batch_key) do update
      set components = b.components || excluded.components,
          student_ids = b.student_ids || excluded.student_ids,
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
      new.class_key, null, new.id,
      jsonb_build_object('student', new.name, 'admno', new.admno));
  end if;
  return new;
end;
$function$;

-- The detail lists every mark on the notice, so a grouped notice shows all of
-- the recorded scores at once.
create or replace function public.school_assistant_notification_detail(
  p_session_id uuid,
  p_session_secret text,
  p_notification_id uuid
)
returns jsonb
language plpgsql
security definer
set search_path to 'pg_catalog', 'extensions', 'public', 'wts_internal'
as $function$
declare
  v_session jsonb;
  v_person_id uuid;
  v_n wts_internal.assistant_notifications%rowtype;
  v_class text;
  v_subject text;
  v_actor text;
  v_audit_ids uuid[];
  v_learners jsonb;
  v_changes jsonb;
begin
  v_session := public.school_identity_session_validate(p_session_id, p_session_secret, 'staff_self_service');
  if coalesce((v_session ->> 'ok')::boolean, false) is not true then
    return v_session;
  end if;
  v_person_id := (v_session ->> 'person_id')::uuid;

  select * into v_n
  from wts_internal.assistant_notifications
  where notification_id = p_notification_id
    and person_id = v_person_id;

  if not found then
    return jsonb_build_object('ok', false, 'code', 'ASSISTANT_NOTICE_NOT_FOUND');
  end if;

  v_class := coalesce(
    (select display_name from public.school_classes where class_key = v_n.class_key),
    v_n.class_key);
  v_subject := case when v_n.subject_index is null then null else
    (select subject_name from public.result_subject_catalog
      where class_key = v_n.class_key and subject_index = v_n.subject_index) end;

  v_actor := coalesce(nullif(v_n.meta ->> 'actor', ''), '');
  if v_actor = '' and v_n.student_id is not null then
    -- The Registry outcome beside the change names who did it.
    select p.full_name into v_actor
    from public.school_registry_request_outcomes o
    join public.school_people p on p.id = o.actor_person_id
    where o.outcome ->> 'studentId' = v_n.student_id::text
      and o.created_at between v_n.created_at - interval '3 minutes' and v_n.created_at + interval '3 minutes'
    order by o.created_at
    limit 1;
  end if;

  -- The learners this notice is about.
  select coalesce(jsonb_agg(jsonb_build_object('id', s.id, 'name', s.name, 'admno', s.admno) order by s.name), '[]'::jsonb)
  into v_learners
  from public.students s
  where s.id = v_n.student_id
     or s.id in (select jsonb_array_elements_text(coalesce(v_n.meta -> 'student_ids', '[]'::jsonb))::uuid);

  -- For a score batch, the exact marks, from the audit rows behind it.
  v_audit_ids := array(select jsonb_array_elements_text(coalesce(v_n.meta -> 'audit_ids', '[]'::jsonb))::uuid);

  if coalesce(array_length(v_audit_ids, 1), 0) > 0 then
    select coalesce(jsonb_agg(jsonb_build_object(
             'student', s.name,
             'component', a.component,
             'old', a.old_value,
             'new', a.new_value) order by s.name, a.component), '[]'::jsonb)
    into v_changes
    from public.school_result_score_audit a
    join public.students s on s.id = a.student_id
    where a.id = any(v_audit_ids);
  end if;

  update wts_internal.assistant_notifications
     set read_at = coalesce(read_at, now())
   where notification_id = v_n.notification_id;

  return jsonb_build_object(
    'ok', true,
    'notification_id', v_n.notification_id,
    'kind', v_n.kind,
    'title', v_n.title,
    'body', v_n.body,
    'created_at', v_n.created_at,
    'read', true,
    'class_key', v_n.class_key,
    'class_label', v_class,
    'subject', v_subject,
    'session', v_n.meta ->> 'session',
    'term', v_n.meta ->> 'term',
    'actor', nullif(v_actor, ''),
    'learners', v_learners,
    'changes', coalesce(v_changes, '[]'::jsonb)
  );
end;
$function$;

revoke all on function public.school_assistant_notification_detail(uuid, text, uuid) from public, authenticated;
grant execute on function public.school_assistant_notification_detail(uuid, text, uuid) to anon;

-- Dispatch: a batch speaks only for what it has not announced.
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
  v_students uuid[];
  v_new_ids uuid[];
  v_delta_components text[];
  v_new_students uuid[];
  v_names text[];
  v_batch_session text;
  v_batch_term text;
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
      -- Only the rows this notice has not sent yet. A row that arrives while
      -- this pass runs is left for the next one.
      select coalesce(array_agg(distinct a.student_id), '{}'::uuid[]),
             coalesce(array_agg(a.id), '{}'::uuid[]),
             coalesce(array_agg(distinct a.component), '{}'::text[]),
             max(a.academic_session), max(a.term)
        into v_students, v_new_ids, v_delta_components, v_batch_session, v_batch_term
        from public.school_result_score_audit a
       where a.id = any(v_batch.audit_ids)
         and not (a.id = any(v_batch.dispatched_audit_ids));

      if coalesce(array_length(v_new_ids, 1), 0) = 0 then
        update wts_internal.assistant_event_batches
           set dispatched_audit_ids = v_batch.audit_ids, dispatched_at = now()
         where batch_key = v_batch.batch_key;
        continue;
      end if;

      v_count := coalesce(array_length(v_students, 1), 0);
      v_subject := coalesce((select subject_name from public.result_subject_catalog
                              where class_key = v_batch.class_key and subject_index = v_batch.subject_index), '');
      v_components := array_to_string(array(select case component
                                               when 'ca1' then 'CA1' when 'ca2' then 'CA2' when 'ca3' then 'CA3'
                                               when 'exam' then 'Exam' else component end
                                             from unnest(v_delta_components) as component), ', ');
      v_actor := coalesce((select full_name from public.school_people where id = v_batch.actor_person_id), 'Someone');
      v_title := 'Scores recorded';
      v_body := v_class || case when v_subject <> '' then ' · ' || v_subject else '' end
        || ' — ' || v_count || case when v_count = 1 then ' learner' else ' learners' end
        || case when v_components <> '' then ' (' || v_components || ')' else '' end
        || ' by ' || v_actor || '.';
      v_made := wts_internal.assistant_notify('scores', v_title, v_body, v_batch.class_key, v_batch.subject_index, null,
        jsonb_build_object('learners', v_count, 'components', to_jsonb(v_delta_components), 'actor', v_actor,
          'session', v_batch_session, 'term', v_batch_term, 'subject', v_subject,
          'student_ids', to_jsonb(v_students), 'audit_ids', to_jsonb(v_new_ids)));

      update wts_internal.assistant_event_batches
         set dispatched_audit_ids = v_batch.audit_ids, dispatched_at = now()
       where batch_key = v_batch.batch_key;
    else
      select coalesce(array_agg(distinct s.id), '{}'::uuid[])
        into v_new_students
        from public.students s
       where s.id = any(v_batch.student_ids)
         and not (s.id = any(v_batch.dispatched_student_ids));

      if coalesce(array_length(v_new_students, 1), 0) = 0 then
        update wts_internal.assistant_event_batches
           set dispatched_student_ids = v_batch.student_ids, dispatched_at = now()
         where batch_key = v_batch.batch_key;
        continue;
      end if;

      select array_agg(s.name order by s.name) into v_names
        from public.students s where s.id = any(v_new_students);
      v_count := coalesce(array_length(v_new_students, 1), 0);
      v_title := case when v_count = 1 then 'New learner added' else 'New learners added' end;
      v_body := case when v_count = 1
        then coalesce(v_names[1], 'A learner') || ' joined ' || v_class || '.'
        else v_count || ' learners joined ' || v_class || ': '
          || array_to_string(v_names[1:3], ', ')
          || case when v_count > 3 then ' and ' || (v_count - 3) || ' more.' else '.' end
      end;
      v_made := wts_internal.assistant_notify('student_added', v_title, v_body, v_batch.class_key, null, null,
        jsonb_build_object('learners', v_count, 'names', to_jsonb(v_names[1:5]),
          'student_ids', to_jsonb(v_new_students)));

      update wts_internal.assistant_event_batches
         set dispatched_student_ids = v_batch.student_ids, dispatched_at = now()
       where batch_key = v_batch.batch_key;
    end if;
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
               and (s.is_app
                    or not exists (select 1 from wts_internal.assistant_push_subscriptions a
                                    where a.person_id = t.person_id and a.is_app))
           ), '[]'::jsonb)
         )), '[]'::jsonb)
    into v_rows
    from touched t;

  return jsonb_build_object('ok', true, 'items', v_rows);
end;
$function$;

revoke all on function public.school_assistant_notification_dispatch(integer) from public, authenticated;
grant execute on function public.school_assistant_notification_dispatch(integer) to anon;
