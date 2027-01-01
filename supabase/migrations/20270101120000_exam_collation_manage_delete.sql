-- Examination Collation: safe management-only DELETE for submissions.
-- Adds action 'delete' to public.exam_collation_manage. Exam officers (can_manage
-- without is_management) are refused with FORBIDDEN. The submission row is
-- deleted by id only; exam_collation_submission_versions cascades. Audit rows
-- (exam_collation_audit_log.submission_id has no FK) survive; the audit detail
-- never stores text_content. Storage objects are removed best-effort by the API
-- route (/api/exams/manage), so no blanket anon storage delete policy is added.

create or replace function public.exam_collation_manage(p_session_id uuid, p_session_secret text, p_action text, p_payload jsonb)
returns jsonb
language plpgsql
security definer
set search_path = public, wts_internal
as $$
declare
  actor jsonb;
  yr text;
  tm text;
  who uuid;
  act text := lower(trim(coalesce(p_action,'')));
  v_id uuid;
  v_sub public.exam_collation_submissions%rowtype;
  v_target uuid;
  v_term text;
  v_date date;
  v_cat text;
  v_decision text;
  v_note text;
  v_ts timestamptz;
  v_paths jsonb;
  v_versions integer;
begin
  actor := wts_internal.exam_collation_actor(p_session_id, p_session_secret);
  if coalesce((actor ->> 'ok')::boolean, false) is not true then return actor; end if;
  if coalesce((actor ->> 'can_manage')::boolean, false) is not true then
    return jsonb_build_object('ok', false, 'code', 'FORBIDDEN');
  end if;
  yr := actor ->> 'academic_session';
  tm := actor ->> 'term';
  who := (actor ->> 'person_id')::uuid;

  if act = 'set_deadline' then
    v_cat := trim(coalesce(p_payload ->> 'category',''));
    if v_cat not in ('CA1','CA2','Exam') then return jsonb_build_object('ok', false, 'code', 'INVALID_CATEGORY'); end if;
    v_term := coalesce(nullif(trim(coalesce(p_payload ->> 'term_name','')), ''), tm);
    begin v_date := (p_payload ->> 'deadline_date')::date; exception when others then return jsonb_build_object('ok', false, 'code', 'INVALID_DATE'); end;
    if v_date is null then return jsonb_build_object('ok', false, 'code', 'INVALID_DATE'); end if;
    v_ts := (v_date + time '23:59:59') at time zone 'Africa/Lagos';
    insert into public.exam_collation_deadlines(academic_session, term_name, category, deadline_at, set_by_person_id, updated_at)
    values (yr, v_term, v_cat, v_ts, who, now())
    on conflict (academic_session, term_name, category)
    do update set deadline_at = excluded.deadline_at, set_by_person_id = excluded.set_by_person_id, updated_at = now();
    perform wts_internal.exam_collation_log(actor, 'deadline_set', yr, v_term, null, null, null, v_cat,
      jsonb_build_object('deadline_date', v_date, 'deadline_at', v_ts));
    return jsonb_build_object('ok', true, 'term_name', v_term, 'category', v_cat, 'deadline_at', v_ts);
  end if;

  if act = 'delete' then
    -- Management only: exam officers have can_manage but must not delete submissions.
    if coalesce((actor ->> 'is_management')::boolean, false) is not true then
      return jsonb_build_object('ok', false, 'code', 'FORBIDDEN');
    end if;
    begin v_id := (p_payload ->> 'submission_id')::uuid; exception when others then return jsonb_build_object('ok', false, 'code', 'INVALID_SUBMISSION'); end;
    if v_id is null then return jsonb_build_object('ok', false, 'code', 'INVALID_SUBMISSION'); end if;
    v_note := nullif(trim(coalesce(p_payload ->> 'note','')), '');
    if v_note is null then return jsonb_build_object('ok', false, 'code', 'NOTE_REQUIRED'); end if;
    select * into v_sub from public.exam_collation_submissions where id = v_id for update;
    if not found then return jsonb_build_object('ok', false, 'code', 'SUBMISSION_NOT_FOUND'); end if;

    -- Collect every distinct non-null file path from the row and its version history.
    select coalesce(jsonb_agg(distinct fp order by fp), '[]'::jsonb) into v_paths
    from (
      select nullif(trim(v_sub.file_path), '') as fp
      union all
      select nullif(trim(v.file_path), '') as fp
      from public.exam_collation_submission_versions v
      where v.submission_id = v_id
    ) paths
    where fp is not null;

    select count(*) into v_versions
    from public.exam_collation_submission_versions
    where submission_id = v_id;

    -- Audit first (no FK on submission_id): the row survives the delete. No text_content in detail.
    perform wts_internal.exam_collation_log(actor, 'delete', v_sub.academic_session, v_sub.term_name, v_sub.id,
      v_sub.class_key, v_sub.subject_index, v_sub.category,
      jsonb_build_object(
        'note', v_note,
        'teacher_name', v_sub.teacher_name,
        'subject_name', v_sub.subject_name,
        'class_label', v_sub.class_label,
        'vetting_status', v_sub.vetting_status,
        'version', v_sub.version,
        'file_paths', v_paths
      ));

    delete from public.exam_collation_submissions where id = v_id;

    return jsonb_build_object('ok', true, 'deleted', true, 'submission_id', v_id,
      'file_paths', v_paths, 'versions_deleted', v_versions);
  end if;

  if act in ('vet','unlock') then
    begin v_id := (p_payload ->> 'submission_id')::uuid; exception when others then return jsonb_build_object('ok', false, 'code', 'INVALID_SUBMISSION'); end;
    if v_id is null then return jsonb_build_object('ok', false, 'code', 'INVALID_SUBMISSION'); end if;
    select * into v_sub from public.exam_collation_submissions where id = v_id for update;
    if not found then return jsonb_build_object('ok', false, 'code', 'SUBMISSION_NOT_FOUND'); end if;

    if act = 'vet' then
      v_decision := lower(trim(coalesce(p_payload ->> 'decision','')));
      v_note := nullif(trim(coalesce(p_payload ->> 'note','')), '');
      if v_decision not in ('vetted','returned') then return jsonb_build_object('ok', false, 'code', 'INVALID_DECISION'); end if;
      if v_decision = 'returned' and v_note is null then return jsonb_build_object('ok', false, 'code', 'NOTE_REQUIRED'); end if;
      update public.exam_collation_submissions set
        vetting_status = v_decision,
        vetting_note = v_note,
        vetted_by_person_id = who,
        vetted_at = now(),
        unlocked = (v_decision = 'returned'),
        unlocked_at = case when v_decision = 'returned' then now() else unlocked_at end,
        unlocked_by_person_id = case when v_decision = 'returned' then who else unlocked_by_person_id end,
        updated_at = now()
      where id = v_id;
      perform wts_internal.exam_collation_log(actor, case when v_decision = 'returned' then 'returns' else 'vetting' end,
        v_sub.academic_session, v_sub.term_name, v_sub.id, v_sub.class_key, v_sub.subject_index, v_sub.category,
        jsonb_build_object('decision', v_decision, 'note', v_note));
      return jsonb_build_object('ok', true, 'vetting_status', v_decision, 'note', v_note);
    end if;

    v_note := nullif(trim(coalesce(p_payload ->> 'note','')), '');
    update public.exam_collation_submissions set
      unlocked = true,
      unlocked_at = now(),
      unlocked_by_person_id = who,
      vetting_status = case when vetting_status = 'vetted' then 'pending' else vetting_status end,
      updated_at = now()
    where id = v_id;
    perform wts_internal.exam_collation_log(actor, 'unlock', v_sub.academic_session, v_sub.term_name, v_sub.id,
      v_sub.class_key, v_sub.subject_index, v_sub.category, jsonb_build_object('note', v_note));
    return jsonb_build_object('ok', true, 'unlocked', true);
  end if;

  if act in ('grant_officer','revoke_officer') then
    begin v_target := (p_payload ->> 'person_id')::uuid; exception when others then return jsonb_build_object('ok', false, 'code', 'INVALID_PERSON'); end;
    if v_target is null or not exists (select 1 from public.school_people where id = v_target) then
      return jsonb_build_object('ok', false, 'code', 'INVALID_PERSON');
    end if;
    if act = 'grant_officer' then
      insert into public.school_access_grants(person_id, app_code, access_role, permissions, grant_status, valid_from, granted_by_person_id, reason, created_at, updated_at)
      values (v_target, 'exam_collation', 'exam_officer', array['exam_collation.manage'], 'active', now(), who, coalesce(nullif(trim(coalesce(p_payload ->> 'reason','')), ''), 'Exam collation officer'), now(), now())
      on conflict (person_id, app_code) do update set
        access_role = excluded.access_role, permissions = excluded.permissions, grant_status = 'active',
        valid_from = now(), valid_until = null, granted_by_person_id = excluded.granted_by_person_id,
        revoked_by_person_id = null, revoked_at = null, revocation_reason = null,
        reason = excluded.reason, updated_at = now();
      perform wts_internal.exam_collation_log(actor, 'officer_grant', yr, tm, null, null, null, null, jsonb_build_object('person_id', v_target));
      return jsonb_build_object('ok', true, 'person_id', v_target, 'exam_officer', true);
    else
      update public.school_access_grants set grant_status = 'revoked', revoked_at = now(), revoked_by_person_id = who,
        revocation_reason = coalesce(nullif(trim(coalesce(p_payload ->> 'reason','')), ''), 'Exam collation officer removed'), updated_at = now()
      where person_id = v_target and app_code = 'exam_collation';
      perform wts_internal.exam_collation_log(actor, 'officer_revoke', yr, tm, null, null, null, null, jsonb_build_object('person_id', v_target));
      return jsonb_build_object('ok', true, 'person_id', v_target, 'exam_officer', false);
    end if;
  end if;

  return jsonb_build_object('ok', false, 'code', 'UNKNOWN_ACTION');
end $$;

grant execute on function public.exam_collation_manage(uuid, text, text, jsonb) to anon, authenticated, service_role;
