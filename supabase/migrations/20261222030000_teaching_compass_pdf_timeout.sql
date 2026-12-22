-- Teaching Compass PDF/subject RPCs run through the anon role, whose
-- statement_timeout is 3s. Under load (e.g. right after a seed migration)
-- teaching_compass_subject exceeded it and the PDF route returned
-- TEACHING_COMPASS_PDF_UNAVAILABLE (57014, subject 240, 22 Dec 2026).
-- Give these functions their own budget and trim the subject query:
-- progress UI was removed, so drop the per-week progress lateral join,
-- and let management bypass the allocation check.
alter function public.teaching_compass_subject(uuid, text, bigint) set statement_timeout = '20s';
alter function public.teaching_compass_state(uuid, text) set statement_timeout = '20s';
alter function public.teaching_compass_actor_core(uuid, text) set statement_timeout = '20s';

create or replace function public.teaching_compass_subject(p_session_id uuid, p_session_secret text, p_subject_id bigint)
returns jsonb language plpgsql security definer set search_path = public, pg_catalog
set statement_timeout = '20s' as $$
declare
  a jsonb; who uuid; v_mgmt boolean; v_session text; v_term text;
  subj record; v_weeks jsonb;
begin
  a := public.teaching_compass_actor_core(p_session_id, p_session_secret);
  if coalesce((a ->> 'ok')::boolean, false) is not true then return a; end if;
  who := (a ->> 'person_id')::uuid;
  v_mgmt := coalesce((a ->> 'is_management')::boolean, false);
  v_session := a ->> 'academic_session';
  v_term := a ->> 'term_name';
  select s.id, s.class_key, s.subject_key, s.subject_name, s.has_notes, s.scheme_headers, s.admin_flags,
         s.term_name, c.display_name, c.curriculum_label
    into subj
  from public.teaching_compass_subjects s
  join public.teaching_compass_classes c on c.class_key = s.class_key
  where s.id = p_subject_id and s.term_name = v_term
    and (v_mgmt or public.teaching_compass_can_subject(who, v_mgmt, s.class_key, s.sort_order, v_session));
  if subj.id is null then
    return jsonb_build_object('ok', false, 'code', 'FORBIDDEN', 'error', 'This class is not assigned to your account.');
  end if;

  select coalesce(jsonb_agg(jsonb_build_object(
    'id', w.id, 'week_no', w.week_no, 'topic', w.topic,
    'scheme_row', w.scheme_row, 'breakdown', w.breakdown, 'notes', w.notes,
    'progress', null
  ) order by w.week_no), '[]'::jsonb) into v_weeks
  from public.teaching_compass_weeks w
  where w.subject_id = subj.id;

  return jsonb_build_object(
    'ok', true,
    'subject', jsonb_build_object(
      'id', subj.id, 'class_key', subj.class_key, 'display_name', subj.display_name,
      'curriculum_label', subj.curriculum_label, 'subject_key', subj.subject_key,
      'subject_name', subj.subject_name, 'has_notes', subj.has_notes,
      'scheme_headers', subj.scheme_headers,
      'flags', case when v_mgmt then subj.admin_flags else null end
    ),
    'weeks', v_weeks
  );
end $$;

revoke all on function public.teaching_compass_subject(uuid, text, bigint) from public, authenticated;
grant execute on function public.teaching_compass_subject(uuid, text, bigint) to anon, authenticated, service_role;
