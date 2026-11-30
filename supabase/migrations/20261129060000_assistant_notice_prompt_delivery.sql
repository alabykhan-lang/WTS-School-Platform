-- Prompt web-push delivery: retry at once, and record why an attempt failed.
--
-- The old retry waited 30 s x attempts and the drainer runs on the minute, so a
-- single failed attempt cost one to two minutes and three attempts cost five to
-- ten. A notice is useful in seconds, so the next attempt is now due
-- immediately; the sender retries inline before it even hands the row back.

alter table wts_internal.assistant_push_subscriptions
  add column if not exists last_attempt_at timestamptz,
  add column if not exists last_status integer;

drop function if exists public.school_assistant_notification_delivery(uuid, text, boolean, uuid, boolean);

create or replace function public.school_assistant_notification_delivery(
  p_notification_id uuid,
  p_status text,
  p_retry boolean,
  p_subscription_id uuid,
  p_dead boolean,
  p_detail integer default null
)
returns jsonb
language plpgsql
security definer
set search_path = pg_catalog, public, wts_internal
as $$
declare
  v_attempts integer;
begin
  if p_status not in ('sent', 'skipped', 'failed') then
    return jsonb_build_object('ok', false, 'code', 'ASSISTANT_NOTIFY_STATUS_INVALID');
  end if;

  if p_dead and p_subscription_id is not null then
    -- 404/410: the endpoint is gone for good, so stop spending attempts on it.
    delete from wts_internal.assistant_push_subscriptions where subscription_id = p_subscription_id;
  elsif p_subscription_id is not null then
    update wts_internal.assistant_push_subscriptions
       set last_success_at = case when p_status = 'sent' then now() else last_success_at end,
           last_attempt_at = now(),
           last_status = case when p_status = 'sent' then 201 else p_detail end,
           failure_count = case when p_status = 'sent' then 0 else failure_count + 1 end
     where subscription_id = p_subscription_id;
  end if;

  select push_attempts into v_attempts from wts_internal.assistant_notifications where notification_id = p_notification_id;

  update wts_internal.assistant_notifications
     set push_status = case when p_retry and coalesce(v_attempts, 0) < 4 then 'pending' else p_status end,
         -- Due immediately: a retry that waits for the next cron minute is the
         -- delay this fixes.
         push_next_at = case when p_retry and coalesce(v_attempts, 0) < 4 then now() else push_next_at end,
         push_last_at = now()
   where notification_id = p_notification_id;

  return jsonb_build_object('ok', true);
end;
$$;
