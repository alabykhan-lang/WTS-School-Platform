-- A notice for work done in the chat stays in the chat: the answer is already
-- on the screen, so a phone push would only repeat it. Work done outside the
-- chat (recordings, background jobs, trigger changes) still pushes, and the
-- bell keeps every notice either way.

alter table wts_internal.assistant_notifications
  add column if not exists push_wanted boolean not null default true;

create index if not exists idx_assistant_notifications_pushable
  on wts_internal.assistant_notifications (push_next_at)
  where push_status = 'pending' and push_wanted;

-- The caller says whether the notice should reach the phone. A notice that is
-- not wanted is stored as skipped, so the drainer never picks it up.
drop function if exists public.school_assistant_notification_create(uuid, text, text, text, text, jsonb);

create or replace function public.school_assistant_notification_create(
  p_person_id uuid,
  p_kind text,
  p_title text,
  p_body text,
  p_url text default '/assistant',
  p_meta jsonb default null,
  p_push boolean default true
)
returns jsonb
language plpgsql
security definer
set search_path to 'pg_catalog', 'public', 'wts_internal'
as $function$
declare
  v_person uuid := p_person_id;
  v_push boolean := coalesce(p_push, true);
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

  insert into wts_internal.assistant_notifications (person_id, kind, title, body, url, meta, push_wanted, push_status)
  values (v_person, p_kind, left(p_title, 90), left(p_body, 240), coalesce(p_url, '/assistant'), p_meta, v_push,
          case when v_push then 'pending' else 'skipped' end)
  returning notification_id into v_id;

  return jsonb_build_object('ok', true, 'notification_id', v_id, 'push', v_push);
end;
$function$;

revoke all on function public.school_assistant_notification_create(uuid, text, text, text, text, jsonb, boolean) from public, authenticated;
grant execute on function public.school_assistant_notification_create(uuid, text, text, text, text, jsonb, boolean) to anon;

-- The drainer also honours the flag, so a re-queued row of either kind is safe.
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
   where push_status = 'sending' and push_last_at < now() - interval '5 minutes'
     and push_wanted;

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
     where push_status = 'pending' and push_wanted and push_next_at <= now()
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
