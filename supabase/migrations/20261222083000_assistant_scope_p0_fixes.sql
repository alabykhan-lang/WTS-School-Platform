-- Close the three audited assistant P0 exposure paths. The browser-facing
-- assistant uses signed session RPCs; imports are service-role only and exam
-- files are accessed through the server's privileged storage helper.

revoke all on function public.teaching_compass_import_subject(jsonb)
  from public, anon, authenticated;
grant execute on function public.teaching_compass_import_subject(jsonb)
  to service_role;

-- Remove broad site-wide anonymous access to private exam files. API routes
-- use the service role after the session-scoped exam RPC has authorized access.
drop policy if exists "exam collation files are read by the site" on storage.objects;
drop policy if exists "exam collation files are written by the site" on storage.objects;

-- Dashboard is a status surface for teachers. Keep returned notes in the
-- restricted submission-detail RPC, but never include them in the dashboard.
do $migration$
declare
  v_definition text;
  v_changed text;
begin
  v_definition := pg_get_functiondef('public.exam_collation_dashboard(uuid,text)'::regprocedure);
  v_changed := replace(v_definition, ', ''vetting_note'', s.vetting_note', '');
  if v_changed = v_definition then
    raise exception 'Expected dashboard vetting_note projection was not found; refusing to apply';
  end if;
  execute v_changed;
end
$migration$;

notify pgrst, 'reload schema';
