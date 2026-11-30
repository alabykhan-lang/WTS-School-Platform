-- A notice detail lists only what actually changed in the batch.
--
-- A score save writes an audit row for every component it touched, even when
-- the old and the new value are both empty. Those blank -> blank rows are not
-- a change and used to fill the detail. The detail now drops them and orders
-- the remaining marks CA1, CA2, CA3, Exam so the screen can put one learner on
-- one line.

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

  -- For a score batch, the exact marks that changed, from the audit rows
  -- behind it. A row whose old and new value are the same is not a change.
  v_audit_ids := array(select jsonb_array_elements_text(coalesce(v_n.meta -> 'audit_ids', '[]'::jsonb))::uuid);

  if coalesce(array_length(v_audit_ids, 1), 0) > 0 then
    select coalesce(jsonb_agg(jsonb_build_object(
             'student', s.name,
             'component', a.component,
             'old', a.old_value,
             'new', a.new_value)
             order by s.name,
                      array_position(array['ca1', 'ca2', 'ca3', 'exam'], a.component)), '[]'::jsonb)
    into v_changes
    from public.school_result_score_audit a
    join public.students s on s.id = a.student_id
    where a.id = any(v_audit_ids)
      and a.old_value is distinct from a.new_value;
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

-- A test notice for the signed-in person only, so notification setup can be
-- checked from inside the app. The route drains it at once.
create or replace function public.school_assistant_test_notification(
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
  v_person uuid;
  v_id uuid;
  v_devices integer;
begin
  v_session := public.school_identity_session_validate(p_session_id, p_session_secret, 'staff_self_service');
  if coalesce((v_session ->> 'ok')::boolean, false) is not true then return v_session; end if;
  v_person := (v_session ->> 'person_id')::uuid;

  insert into wts_internal.assistant_notifications (person_id, kind, title, body)
  values (v_person, 'test', 'Test notification',
          'This came from the WTS Assistant app. Tapping it opens this notice.')
  returning notification_id into v_id;

  update wts_internal.assistant_notifications
     set url = '/assistant?notice=' || v_id
   where notification_id = v_id;

  select count(*) into v_devices
  from wts_internal.assistant_push_subscriptions
  where person_id = v_person;

  return jsonb_build_object('ok', true, 'notification_id', v_id, 'devices', v_devices);
end;
$function$;

revoke all on function public.school_assistant_test_notification(uuid, text) from public, authenticated;
grant execute on function public.school_assistant_test_notification(uuid, text) to anon;
