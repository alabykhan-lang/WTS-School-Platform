-- Both public workspace RPCs forward person from their legacy builders.
-- Project the already-loaded staff profile title without changing session checks.
-- Requires Registry migration 20261227100000_registration_title.
do $migration$
declare
  v_target record;
  v_definition text;
  v_replacement text;
begin
  if not exists (
    select 1 from pg_catalog.pg_attribute
    where attrelid = 'public.staff_attendance_profiles'::regclass
      and attname = 'title' and atttypid = 'text'::regtype
      and not attisdropped and not attnotnull
  ) then
    raise exception 'Workspace title requires nullable staff_attendance_profiles.title text';
  end if;

  for v_target in
    select * from (values
      ('public.school_staff_workspace_read_session_api_legacy(uuid,text)'::regprocedure,
       $sql$'full_name',v_staff.full_name,$sql$, $sql$'title',v_staff.title,$sql$),
      ('wts_internal.school_staff_workspace_read_summary_legacy(uuid,text)'::regprocedure,
       $sql$'full_name', v_staff.full_name,$sql$, $sql$'title', v_staff.title, $sql$)
    ) as targets(signature, anchor, title_field)
  loop
    v_definition := pg_get_functiondef(v_target.signature);
    v_replacement := v_target.title_field || v_target.anchor;

    if length(v_definition) - length(replace(v_definition, v_target.anchor, ''))
        <> length(v_target.anchor) then
      raise exception 'Workspace person projection drift: %', v_target.signature;
    end if;
    if strpos(v_definition, v_replacement) > 0 then
      continue;
    end if;
    if strpos(v_definition, quote_literal('title')) > 0 then
      raise exception 'Workspace title projection drift: %', v_target.signature;
    end if;

    execute replace(v_definition, v_target.anchor, v_replacement);
  end loop;
end;
$migration$;
