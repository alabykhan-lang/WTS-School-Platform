-- Teacher model: Early childhood + Primary = class teacher(s) cover all subjects (max 2).
-- Secondary = class teacher duty plus subject teachers for each subject.
-- Existing allocations are preserved and interpreted; no record or score is changed.

create or replace function wts_internal.term_analysis_allocations(p_session text, p_term text)
returns table(person_id uuid, kind text, class_key text, subject_index integer)
language sql
stable
security definer
set search_path = public, wts_internal
as $$
  select distinct s.person_id,
    case when s.scope_type = 'subject' then 'subject' else 'class' end,
    s.class_key,
    case when s.scope_type = 'subject' then s.subject_index else -1 end
  from public.school_staff_access_scopes s
  where s.app_code = 'results' and s.scope_type in ('subject','class') and s.class_key is not null
    and (s.scope_type = 'subject' or s.subject_index is not null)
    and s.scope_status = 'active' and s.effective_from <= now()
    and (s.effective_until is null or s.effective_until > now())
    and coalesce(nullif(trim(s.metadata->>'academic_session'),''),(select value from public.settings where key='session')) = p_session
    and coalesce(nullif(trim(s.metadata->>'term'),''),(select value from public.settings where key='term')) = p_term
    and (s.scope_type = 'subject' or exists (
      select 1 from public.school_staff_role_assignments r where r.person_id = s.person_id and r.role_code = 'class_teacher'
        and r.assignment_status = 'active' and r.effective_from <= now() and (r.effective_until is null or r.effective_until > now())
    ) or exists (
      select 1 from public.school_portfolio_assignments a where a.holder_person_id = s.person_id and a.portfolio_code = 'class_teacher'
        and a.assignment_status = 'active' and a.effective_from <= now() and (a.effective_until is null or a.effective_until > now())
        and a.class_key = s.class_key and a.academic_session = p_session
    ))
  union
  select a.person_id, 'subject', a.class_key, a.subject_index
  from public.school_staff_subject_allocations a
  where a.person_id is not null and a.allocation_status = 'active' and a.effective_from <= now()
    and (a.effective_until is null or a.effective_until > now()
      or (a.academic_session, a.term_name) is distinct from ((select value from public.settings where key='session'),(select value from public.settings where key='term')))
    and coalesce(a.academic_session,(select value from public.settings where key='session')) = p_session
    and coalesce(a.term_name,(select value from public.settings where key='term')) = p_term
  union
  select a.person_id, 'class', a.class_key, -1
  from public.school_staff_class_allocations a
  where a.person_id is not null and a.responsibility in ('class_teacher','assistant_class_teacher')
    and a.allocation_status = 'active' and a.effective_from <= now()
    and (a.effective_until is null or a.effective_until > now()
      or (a.academic_session, a.term_name) is distinct from ((select value from public.settings where key='session'),(select value from public.settings where key='term')))
    and coalesce(a.academic_session,(select value from public.settings where key='session')) = p_session
    and coalesce(a.term_name,(select value from public.settings where key='term')) = p_term
  union
  -- Primary class teachers cover every active subject of their class.
  select distinct a.person_id, 'subject', a.class_key, rc.subject_index
  from public.school_staff_class_allocations a
  join public.school_classes c on c.class_key = a.class_key and coalesce(c.stage_code,'') <> 'secondary'
  join public.result_subject_catalog rc on rc.class_key = a.class_key and rc.active
  where a.person_id is not null and a.responsibility in ('class_teacher','assistant_class_teacher')
    and a.allocation_status = 'active' and a.effective_from <= now()
    and (a.effective_until is null or a.effective_until > now()
      or (a.academic_session, a.term_name) is distinct from ((select value from public.settings where key='session'),(select value from public.settings where key='term')))
    and coalesce(a.academic_session,(select value from public.settings where key='session')) = p_session
    and coalesce(a.term_name,(select value from public.settings where key='term')) = p_term
$$;

create or replace function public.school_my_duty_display(p_session_id uuid, p_session_secret text)
returns jsonb
language plpgsql
security definer
set search_path = public, wts_internal
as $$
declare ctx jsonb; who uuid; cal jsonb; yr text; tm text; eligible boolean; granted boolean; items jsonb; past jsonb;
begin
ctx := public.school_identity_session_validate(p_session_id,p_session_secret,'staff_self_service');
if (ctx->>'ok')::boolean is not true then return jsonb_build_object('ok',false); end if;
who := (ctx->>'person_id')::uuid; cal := public.school_academic_current(); yr := cal->>'academic_session'; tm := cal->>'term';
select exists(select from public.school_result_staff_write_access w where w.person_id=who and w.app_code='results' and w.write_enabled and w.updated_by is not null) into granted;
select exists(select from public.school_access_grants g join public.staff_attendance_profiles p on p.central_person_id=g.person_id where g.person_id=who and g.app_code='results' and g.grant_status='active' and (g.valid_from is null or g.valid_from<=now()) and (g.valid_until is null or g.valid_until>now()) and (public.school_result_permission_allowed(g.permissions,'scores.enter') or (lower(trim(p.designation))='teacher' and public.school_result_permission_allowed(g.permissions,'results.view_assigned')) or public.school_result_permission_allowed(g.permissions,'results.manage'))) and cal->>'term_status'='open' and (public.school_result_write_gate_check((select operating_mode from public.school_module_operating_controls where app_code='results'),wts_internal.school_registry_is_protected_actor(who))->>'ok')::boolean into eligible;
with allocs as (
  select a.kind,a.class_key,a.subject_index from wts_internal.term_analysis_allocations(yr,tm) a where a.person_id=who
), duties as (
  select a.kind,a.class_key,a.subject_index from allocs a
  where a.kind='class'
     or not exists (select 1 from allocs c join public.school_classes sc on sc.class_key=c.class_key
       where c.kind='class' and c.class_key=a.class_key and coalesce(sc.stage_code,'')<>'secondary')
), sheets as materialized (
  select distinct d.class_key,c.subject_index,c.subject_name,
    public.school_result_settings_effective(who,d.class_key,c.subject_index,'results') cfg
  from duties d join public.result_subject_catalog c on c.class_key=d.class_key and c.active
  join public.school_classes sc on sc.class_key=d.class_key
  where (d.kind='class' and coalesce(sc.stage_code,'')<>'secondary') or (d.kind='subject' and d.subject_index=c.subject_index)
), flags as (
  select s.*, coalesce(eligible and (granted or ((cfg->'effective'->>'write.entry_enabled')::boolean and cfg->'provenance'->'write.entry_enabled'->>'layer'='result_override')) and exists(select from public.school_staff_access_scopes sc where sc.person_id=who and sc.app_code='results' and sc.scope_status='active' and sc.class_key=s.class_key and (sc.effective_from is null or sc.effective_from<=now()) and (sc.effective_until is null or sc.effective_until>now()) and public.school_result_scope_context_matches(sc.metadata,yr,tm) and ((sc.scope_type='subject' and sc.subject_index=s.subject_index) or (sc.scope_type='class' and exists(select from duties d join public.school_classes c2 on c2.class_key=d.class_key where d.class_key=s.class_key and d.kind='class' and coalesce(c2.stage_code,'')<>'secondary')))) and not exists(select from public.published_subjects ps where ps.academic_session=yr and ps.term=tm and ps.class_key=s.class_key and ps.subject_index=s.subject_index),false) can_enter
  from sheets s
)
select coalesce(jsonb_agg(jsonb_build_object('classKey',d.class_key,'label',
  case when d.kind='class' then case when coalesce(sc.stage_code,'')<>'secondary' then 'Class teacher — all subjects' else 'Class teacher' end
       else coalesce((select c.subject_name from public.result_subject_catalog c where c.class_key=d.class_key and c.subject_index=d.subject_index limit 1),'Subject teacher') end,
  'sheets',(select coalesce(jsonb_agg(jsonb_build_object('name',f.subject_name,'open',f.can_enter) order by f.subject_index),'[]') from flags f where f.class_key=d.class_key and ((d.kind='class' and coalesce(sc.stage_code,'')<>'secondary') or d.subject_index=f.subject_index))) order by d.kind,d.class_key,d.subject_index),'[]') into items
from duties d join public.school_classes sc on sc.class_key=d.class_key;
with previous as (select academic_session y,term_name t from public.school_academic_terms where (academic_session,term_name)<(yr,tm)),
old_duties as (
  select a.academic_session y,a.term_name t,a.class_key k,
    case when coalesce(c.stage_code,'')<>'secondary' then 'Class teacher — all subjects' else 'Class teacher' end title
  from public.school_staff_class_allocations a left join public.school_classes c on c.class_key=a.class_key
  where a.person_id=who and a.effective_from<=now() and a.responsibility in ('class_teacher','assistant_class_teacher')
  union
  select a.academic_session,a.term_name,a.class_key,rc.subject_name
  from public.school_staff_class_allocations a
  join public.school_classes c on c.class_key=a.class_key and coalesce(c.stage_code,'')<>'secondary'
  join public.result_subject_catalog rc on rc.class_key=a.class_key and rc.active
  where a.person_id=who and a.effective_from<=now() and a.responsibility in ('class_teacher','assistant_class_teacher')
  union
  select a.academic_session,a.term_name,a.class_key,coalesce(c.subject_name,'Subject teacher')
  from public.school_staff_subject_allocations a left join public.result_subject_catalog c using(class_key,subject_index)
  where a.person_id=who and a.effective_from<=now()
)
select coalesce(jsonb_agg(jsonb_build_object('session',p.y,'term',p.t,'duties',(select coalesce(jsonb_agg(jsonb_build_object('classKey',o.k,'label',o.title) order by o.k,o.title),'[]') from old_duties o where o.y=p.y and o.t=p.t)) order by p.y desc,p.t desc),'[]') into past from previous p;
return jsonb_build_object('ok',true,'session',yr,'term',tm,'current',items,'history',past);
end $$;

create or replace function public.school_registry_sync_allocation_scope(
  p_person_id uuid, p_staff_id uuid, p_scope_type text, p_class_key text, p_subject_index integer,
  p_academic_session text, p_term text, p_enabled boolean, p_actor_person_id uuid,
  p_allocation_id uuid, p_reason text
) returns void
language plpgsql
security definer
set search_path = public, wts_internal
as $$
declare v_scope_id uuid; r record;
begin
  if p_enabled then
    select s.id into v_scope_id
    from public.school_staff_access_scopes s
    where s.person_id = p_person_id and s.app_code = 'results' and s.scope_type = p_scope_type
      and s.class_key = p_class_key and s.subject_index is not distinct from p_subject_index
      and s.metadata ->> 'managed_from' = 'central_registry_allocations'
      and s.metadata ->> 'central_allocation_id' = p_allocation_id::text
    order by s.updated_at desc limit 1;
    if v_scope_id is null then
      insert into public.school_staff_access_scopes(person_id, app_code, scope_type, class_key, subject_index, scope_status, effective_from, assigned_by_person_id, assigned_at, reason, metadata)
      values (p_person_id, 'results', p_scope_type, p_class_key, p_subject_index, 'active', now(), p_actor_person_id, now(), p_reason,
        jsonb_build_object('managed_from','central_registry_allocations','central_allocation_id',p_allocation_id,'academic_session',p_academic_session,'term',p_term,'staff_id',p_staff_id));
    else
      update public.school_staff_access_scopes set scope_status='active', effective_from=now(), effective_until=null,
        assigned_by_person_id=p_actor_person_id, assigned_at=now(), revoked_by_person_id=null, revoked_at=null, revocation_reason=null,
        reason=p_reason, metadata=metadata||jsonb_build_object('academic_session',p_academic_session,'term',p_term,'staff_id',p_staff_id), updated_at=now()
      where id = v_scope_id;
    end if;

    -- Primary / early-childhood class teachers cover every active subject of their class.
    if p_scope_type = 'class' and exists (
      select 1 from public.school_classes c where c.class_key = p_class_key and coalesce(c.stage_code,'') <> 'secondary'
    ) then
      for r in select rc.subject_index from public.result_subject_catalog rc where rc.class_key = p_class_key and rc.active loop
        select s.id into v_scope_id
        from public.school_staff_access_scopes s
        where s.person_id = p_person_id and s.app_code = 'results' and s.scope_type = 'subject'
          and s.class_key = p_class_key and s.subject_index = r.subject_index
          and s.metadata ->> 'managed_from' = 'central_registry_allocations'
          and s.metadata ->> 'central_allocation_id' = p_allocation_id::text
        order by s.updated_at desc limit 1;
        if v_scope_id is null then
          insert into public.school_staff_access_scopes(person_id, app_code, scope_type, class_key, subject_index, scope_status, effective_from, assigned_by_person_id, assigned_at, reason, metadata)
          values (p_person_id, 'results', 'subject', p_class_key, r.subject_index, 'active', now(), p_actor_person_id, now(), p_reason,
            jsonb_build_object('managed_from','central_registry_allocations','central_allocation_id',p_allocation_id,'academic_session',p_academic_session,'term',p_term,'staff_id',p_staff_id,'covered_by_primary_class_teacher',true));
        else
          update public.school_staff_access_scopes set scope_status='active', effective_from=now(), effective_until=null,
            assigned_by_person_id=p_actor_person_id, assigned_at=now(), revoked_by_person_id=null, revoked_at=null, revocation_reason=null,
            reason=p_reason, metadata=metadata||jsonb_build_object('academic_session',p_academic_session,'term',p_term,'staff_id',p_staff_id,'covered_by_primary_class_teacher',true), updated_at=now()
          where id = v_scope_id;
        end if;
      end loop;
    end if;
  else
    update public.school_staff_access_scopes
    set scope_status='revoked', effective_until=coalesce(effective_until, now()), revoked_by_person_id=p_actor_person_id,
        revoked_at=now(), revocation_reason=p_reason, updated_at=now()
    where person_id = p_person_id and app_code = 'results'
      and metadata ->> 'managed_from' = 'central_registry_allocations'
      and metadata ->> 'central_allocation_id' = p_allocation_id::text
      and scope_status = 'active';
  end if;
end $$;

create or replace function wts_internal.exam_collation_teacher_subjects(p_person uuid, p_session text, p_term text)
returns table (class_key text, class_label text, class_sort integer, subject_index integer, subject_name text)
language sql
stable
security definer
set search_path = public, wts_internal
as $$
  select distinct on (x.class_key, x.subject_index)
    x.class_key, coalesce(c.display_name, x.class_key), coalesce(c.sort_order, 999), x.subject_index, x.subject_name
  from (
    select a.class_key, a.subject_index, coalesce(rc.subject_name, 'Subject ' || a.subject_index) subject_name
    from public.school_staff_subject_allocations a
    left join public.result_subject_catalog rc on rc.class_key = a.class_key and rc.subject_index = a.subject_index
    where a.person_id = p_person and a.allocation_status = 'active' and a.effective_from <= now()
      and (a.effective_until is null or a.effective_until > now())
      and coalesce(a.academic_session, p_session) = p_session and coalesce(a.term_name, p_term) = p_term
    union
    select a.class_key, rc.subject_index, rc.subject_name
    from public.school_staff_class_allocations a
    join public.school_classes c on c.class_key = a.class_key and coalesce(c.stage_code,'') <> 'secondary'
    join public.result_subject_catalog rc on rc.class_key = a.class_key and rc.active
    where a.person_id = p_person and a.allocation_status = 'active' and a.responsibility in ('class_teacher','assistant_class_teacher')
      and a.effective_from <= now() and (a.effective_until is null or a.effective_until > now())
      and coalesce(a.academic_session, p_session) = p_session and coalesce(a.term_name, p_term) = p_term
  ) x
  left join public.school_classes c on c.class_key = x.class_key
  order by x.class_key, x.subject_index, x.subject_name
$$;

-- Backfill subject scopes for current active Primary class teachers (interpretation only).
do $$
declare r record;
begin
  for r in
    select a.* from public.school_staff_class_allocations a
    join public.school_classes c on c.class_key = a.class_key and coalesce(c.stage_code,'') <> 'secondary'
    where a.allocation_status = 'active' and a.responsibility in ('class_teacher','assistant_class_teacher')
      and a.effective_from <= now() and (a.effective_until is null or a.effective_until > now())
      and a.academic_session = (public.school_academic_current()->>'academic_session')
      and a.term_name = (public.school_academic_current()->>'term')
  loop
    perform public.school_registry_sync_allocation_scope(r.person_id, r.staff_id, 'class', r.class_key, null,
      r.academic_session, r.term_name, true, r.assigned_by_person_id, r.id,
      coalesce(nullif(trim(r.reason),''),'Primary class teacher covers all class subjects'));
  end loop;
end $$;

-- Examination Collation: dashboard/extraction teacher assignment follows the same model.
do $$
declare d text; old_t text; new_t text;
begin
  foreach d in array array[
    pg_get_functiondef('public.exam_collation_dashboard(uuid,text)'::regprocedure),
    pg_get_functiondef('public.exam_collation_extraction_data(uuid,text)'::regprocedure)
  ] loop
    old_t := $old$    left join lateral (select string_agg(distinct coalesce(p.full_name, 'Staff member'), ', ' order by coalesce(p.full_name, 'Staff member')) as teacher_name from public.school_staff_subject_allocations a left join public.staff_attendance_profiles p on p.central_person_id = a.person_id where a.class_key = c.class_key and a.subject_index = c.subject_index and a.allocation_status = 'active' and a.effective_from <= now() and (a.effective_until is null or a.effective_until > now()) and coalesce(a.academic_session, yr) = yr and coalesce(a.term_name, tm) = tm) t on true$old$;
    new_t := $new$    left join lateral (select string_agg(distinct coalesce(p.full_name, 'Staff member'), ', ' order by coalesce(p.full_name, 'Staff member')) as teacher_name from public.staff_attendance_profiles p where p.central_person_id in (select a.person_id from public.school_staff_subject_allocations a where a.class_key = c.class_key and a.subject_index = c.subject_index and a.allocation_status = 'active' and a.effective_from <= now() and (a.effective_until is null or a.effective_until > now()) and coalesce(a.academic_session, yr) = yr and coalesce(a.term_name, tm) = tm union select a.person_id from public.school_staff_class_allocations a join public.school_classes cls on cls.class_key = a.class_key and coalesce(cls.stage_code,'') <> 'secondary' where a.class_key = c.class_key and a.responsibility in ('class_teacher','assistant_class_teacher') and a.allocation_status = 'active' and a.effective_from <= now() and (a.effective_until is null or a.effective_until > now()) and coalesce(a.academic_session, yr) = yr and coalesce(a.term_name, tm) = tm)) t on true$new$;
    if position(old_t in d) = 0 then raise exception 'EXAM_LATERAL_SNIPPET_NOT_FOUND'; end if;
    d := replace(d, old_t, new_t);
    execute d;
  end loop;
end $$;

-- Results: Primary class teachers (both) cover all class subjects; Secondary only subject teachers get subject entry scopes.
do $$
declare d text; old_t text; new_t text;
begin
  d := pg_get_functiondef('public.school_result_authorize(uuid,text,text,text,integer,text,text)'::regprocedure);
  old_t := $old$) or (v_teacher_read and v_action='scores.enter' and exists(
        select 1 from public.school_staff_class_allocations a
        where a.person_id=v_person_id and a.class_key=trim(p_class_key) and a.responsibility='class_teacher'
          and a.allocation_status='active' and a.academic_session=p_academic_session and a.term_name=p_term$old$;
  new_t := $new$) or (v_teacher_read and v_action='scores.enter' and exists(
        select 1 from public.school_staff_class_allocations a
        join public.school_classes cls on cls.class_key=a.class_key and coalesce(cls.stage_code,'') <> 'secondary'
        where a.person_id=v_person_id and a.class_key=trim(p_class_key) and a.responsibility in ('class_teacher','assistant_class_teacher')
          and a.allocation_status='active' and a.academic_session=p_academic_session and a.term_name=p_term$new$;
  if position(old_t in d) = 0 then raise exception 'AUTHORIZE_SNIPPET_NOT_FOUND'; end if;
  execute replace(d, old_t, new_t);

  d := pg_get_functiondef('public.school_result_staff_write_access_read(uuid,text)'::regprocedure);
  old_t := $old$      and ((s.scope_type='subject' and s.subject_index=c.subject_index) or (s.scope_type='class' and exists(
        select 1 from public.school_staff_class_allocations a where a.person_id=u.person_id and a.class_key=c.class_key and a.responsibility='class_teacher'
        and a.allocation_status='active' and a.academic_session=t.academic_session and a.term_name=t.term_name
        and (a.effective_from is null or a.effective_from<=now()) and (a.effective_until is null or a.effective_until>now()))))$old$;
  new_t := $new$      and ((s.scope_type='subject' and s.subject_index=c.subject_index) or (s.scope_type='class' and exists(
        select 1 from public.school_staff_class_allocations a join public.school_classes sc on sc.class_key=a.class_key and coalesce(sc.stage_code,'') <> 'secondary'
        where a.person_id=u.person_id and a.class_key=c.class_key and a.responsibility in ('class_teacher','assistant_class_teacher')
        and a.allocation_status='active' and a.academic_session=t.academic_session and a.term_name=t.term_name
        and (a.effective_from is null or a.effective_from<=now()) and (a.effective_until is null or a.effective_until>now()))))$new$;
  if position(old_t in d) = 0 then raise exception 'WRITE_ACCESS_READ_SNIPPET_NOT_FOUND'; end if;
  execute replace(d, old_t, new_t);
end $$;

-- Registry Allocations write validation: Primary max two class teachers; no separate primary subject allocations.
do $$
declare d text; old_t text; new_t text;
begin
  d := pg_get_functiondef('public.school_registry_write_v2(uuid,text,text,jsonb)'::regprocedure);
  old_t := $old$    v_current := public.school_academic_current();
    v_gate := public.school_academic_term_write_gate(v_current->>'academic_session',v_current->>'term');
    if coalesce((v_gate->>'ok')::boolean,false) is not true then return v_gate; end if;
    if lower(coalesce(p_payload->>'responsibility','class_teacher'))='class_teacher' then$old$;
  new_t := $new$    v_current := public.school_academic_current();
    v_gate := public.school_academic_term_write_gate(v_current->>'academic_session',v_current->>'term');
    if coalesce((v_gate->>'ok')::boolean,false) is not true then return v_gate; end if;
    if exists(select 1 from public.school_classes c where c.class_key=v_target_class and coalesce(c.stage_code,'') <> 'secondary')
       and (select count(distinct a.staff_id) from public.school_staff_class_allocations a
            where a.academic_session=v_current->>'academic_session' and a.term_name=v_current->>'term'
              and a.class_key=v_target_class and a.responsibility in ('class_teacher','assistant_class_teacher')
              and a.allocation_status='active' and a.staff_id <> v_staff_id) >= 2 then
      return jsonb_build_object('ok',false,'code','PRIMARY_CLASS_TEACHER_LIMIT');
    end if;
    if lower(coalesce(p_payload->>'responsibility','class_teacher'))='class_teacher' then$new$;
  if position(old_t in d) = 0 then raise exception 'CLASS_SET_SNIPPET_NOT_FOUND'; end if;
  d := replace(d, old_t, new_t);

  old_t := $old$    if not exists(select 1 from public.school_classes c where c.class_key=v_target_class and c.is_active and lower(c.class_key) not like 'archive-%') then return jsonb_build_object('ok',false,'code','ACTIVE_CLASS_NOT_FOUND'); end if;
    begin select coalesce(array_agg(distinct value::integer order by value::integer),array[]::integer[]) into v_subject_indexes$old$;
  new_t := $new$    if not exists(select 1 from public.school_classes c where c.class_key=v_target_class and c.is_active and lower(c.class_key) not like 'archive-%') then return jsonb_build_object('ok',false,'code','ACTIVE_CLASS_NOT_FOUND'); end if;
    if exists(select 1 from public.school_classes c where c.class_key=v_target_class and coalesce(c.stage_code,'') <> 'secondary') then
      return jsonb_build_object('ok',false,'code','PRIMARY_SUBJECTS_COVERED_BY_CLASS_TEACHER');
    end if;
    begin select coalesce(array_agg(distinct value::integer order by value::integer),array[]::integer[]) into v_subject_indexes$new$;
  if position(old_t in d) = 0 then raise exception 'SUBJECT_SET_SNIPPET_NOT_FOUND'; end if;
  execute replace(d, old_t, new_t);
end $$;
