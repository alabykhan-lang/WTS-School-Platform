-- Private, automatically maintained profile history. No existing policies or
-- identity contracts change. Only the session-checked reader is exposed.
begin;

create table wts_internal.staff_term_analyses (
  person_id uuid not null references public.school_people(id),
  academic_session text not null,
  term text not null,
  kind text not null check (kind in ('subject','class')),
  class_key text not null,
  subject_index integer not null,
  analysis jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (person_id, academic_session, term, kind, class_key, subject_index)
);

create function wts_internal.term_analysis_figures(p_class text, p_subject integer, p_session text, p_term text)
returns jsonb language sql stable security definer
set search_path = pg_catalog, public, wts_internal
as $$
with raw as (
  select sc.student_id, st.name, sc.subject_index, sc.ca1+sc.ca2+sc.ca3 ca,
    sc.exam, least(30, sc.ca1+sc.ca2+sc.ca3)+sc.exam total,
    sc.ca1 is not null and sc.ca2 is not null and sc.ca3 is not null and sc.exam is not null ready
  from public.scores sc join public.students st on st.id=sc.student_id
  where sc.class_key=p_class and sc.academic_session=p_session and sc.term=p_term
    and (p_subject=-1 or sc.subject_index=p_subject)
), pupils as (
  -- Class figures give each pupil equal weight, using their available complete subjects.
  select student_id, max(name) name, avg(total) score, avg(ca) ca, avg(exam) exam
  from raw where ready group by student_id
), ranked as (
  select *, dense_rank() over(order by score desc) best_rank,
    dense_rank() over(order by score) support_rank from pupils
), subject_keys as (
  select subject_index from public.result_subject_catalog where class_key=p_class and active
  union select subject_index from raw
), subject_stats as (
  select k.subject_index, coalesce(c.subject_name,'Subject '||k.subject_index) subject_name,
    count(r.student_id) filter(where r.ready) complete,
    round(avg(r.total) filter(where r.ready),1) average,
    round(100.0*count(*) filter(where r.ready and r.total>=40)/nullif(count(*) filter(where r.ready),0),1) pass_rate
  from subject_keys k left join raw r on r.subject_index=k.subject_index
  left join public.result_subject_catalog c on c.class_key=p_class and c.subject_index=k.subject_index
  group by k.subject_index,c.subject_name
)
select jsonb_build_object(
  'class_name',coalesce((select display_name from public.school_classes where class_key=p_class),p_class),
  'subject_name',case when p_subject=-1 then 'Full class overview' else coalesce((select subject_name from public.result_subject_catalog where class_key=p_class and subject_index=p_subject),'Subject '||p_subject) end,
  'expected',greatest(case when p_session=(select value from public.settings where key='session') and p_term=(select value from public.settings where key='term') then (select count(*) from public.students where class_key=p_class and not coalesce(archived,false)) else 0 end,(select count(distinct student_id) from raw)),
  'recorded',(select count(distinct student_id) from raw),
  'complete',(select count(*) from pupils),
  'average',(select round(avg(score),1) from pupils),
  'pass_rate',(select round(100.0*count(*) filter(where score>=40)/nullif(count(*),0),1) from pupils),
  'pass_mark',40,
  'highest',(select round(max(score),1) from pupils),
  'lowest',(select round(min(score),1) from pupils),
  'ca_average',(select round(avg(ca),1) from pupils),
  'exam_average',(select round(avg(exam),1) from pupils),
  'best_students',coalesce((select jsonb_agg(jsonb_build_object('name',name,'score',round(score,1)) order by score desc,name) from ranked where best_rank<=3),'[]'::jsonb),
  'support_students',coalesce((select jsonb_agg(jsonb_build_object('name',name,'score',round(score,1)) order by score,name) from ranked where support_rank<=3),'[]'::jsonb),
  'subjects',case when p_subject=-1 then coalesce((select jsonb_agg(to_jsonb(s) order by average nulls last,subject_name) from subject_stats s),'[]'::jsonb) else '[]'::jsonb end
);
$$;

-- Scope metadata is the period attribution. Untagged allocations begin with
-- the current period; old results are never assigned to a newly appointed teacher.
create function wts_internal.term_analysis_allocations(p_session text, p_term text)
returns table(person_id uuid, kind text, class_key text, subject_index integer)
language sql stable security definer set search_path = pg_catalog, public
as $$
  select distinct s.person_id,case when s.scope_type='subject' then 'subject' else 'class' end,
    s.class_key,case when s.scope_type='subject' then s.subject_index else -1 end
  from public.school_staff_access_scopes s
  where s.app_code='results' and s.scope_type in ('subject','class') and s.class_key is not null
    and (s.scope_type='class' or s.subject_index is not null)
    and s.scope_status='active' and s.effective_from<=now() and (s.effective_until is null or s.effective_until>now())
    and coalesce(nullif(trim(s.metadata->>'academic_session'),''),(select value from public.settings where key='session'))=p_session
    and coalesce(nullif(trim(s.metadata->>'term'),''),(select value from public.settings where key='term'))=p_term
    and (s.scope_type='subject' or exists (
      select 1 from public.school_staff_role_assignments r where r.person_id=s.person_id and r.role_code='class_teacher'
        and r.assignment_status='active' and r.effective_from<=now() and (r.effective_until is null or r.effective_until>now())
    ) or exists (
      select 1 from public.school_portfolio_assignments a where a.holder_person_id=s.person_id and a.portfolio_code='class_teacher'
        and a.assignment_status='active' and a.effective_from<=now() and (a.effective_until is null or a.effective_until>now())
        and a.class_key=s.class_key and a.academic_session=p_session
    ))
  union
  select a.person_id,'subject',a.class_key,a.subject_index
  from public.school_staff_subject_allocations a
  where a.person_id is not null and a.allocation_status='active' and a.effective_from<=now()
    and (a.effective_until is null or a.effective_until>now()
      or (a.academic_session,a.term_name) is distinct from ((select value from public.settings where key='session'),(select value from public.settings where key='term')))
    and coalesce(a.academic_session,(select value from public.settings where key='session'))=p_session
    and coalesce(a.term_name,(select value from public.settings where key='term'))=p_term
  union
  select a.person_id,'class',a.class_key,-1
  from public.school_staff_class_allocations a
  where a.person_id is not null and a.responsibility='class_teacher' and a.allocation_status='active' and a.effective_from<=now()
    and (a.effective_until is null or a.effective_until>now()
      or (a.academic_session,a.term_name) is distinct from ((select value from public.settings where key='session'),(select value from public.settings where key='term')))
    and coalesce(a.academic_session,(select value from public.settings where key='session'))=p_session
    and coalesce(a.term_name,(select value from public.settings where key='term'))=p_term;
$$;

create function wts_internal.term_analysis_refresh(p_class text,p_subject integer,p_session text,p_term text)
returns void language plpgsql security definer set search_path = pg_catalog, public, wts_internal
as $$
declare v_kind text; v_index integer; v_figures jsonb;
begin
  if p_session is null or p_term is null then return; end if;
  foreach v_kind in array array['subject','class'] loop
    v_index := case when v_kind='subject' then p_subject else -1 end;
    if exists(select 1 from wts_internal.term_analysis_allocations(p_session,p_term) a where a.class_key=p_class and a.kind=v_kind and a.subject_index=v_index)
      or exists(select 1 from wts_internal.staff_term_analyses a where a.class_key=p_class and a.kind=v_kind and a.subject_index=v_index and a.academic_session=p_session and a.term=p_term) then
      v_figures := wts_internal.term_analysis_figures(p_class,v_index,p_session,p_term);
      insert into wts_internal.staff_term_analyses as saved(person_id,academic_session,term,kind,class_key,subject_index,analysis)
      select a.person_id,p_session,p_term,v_kind,p_class,v_index,v_figures
      from (
        select person_id from wts_internal.term_analysis_allocations(p_session,p_term) where class_key=p_class and kind=v_kind and subject_index=v_index
        union
        select person_id from wts_internal.staff_term_analyses where class_key=p_class and kind=v_kind and subject_index=v_index and academic_session=p_session and term=p_term
      ) a
      on conflict(person_id,academic_session,term,kind,class_key,subject_index) do update
        set analysis=excluded.analysis, updated_at=now()
        where saved.analysis is distinct from excluded.analysis;
    end if;
  end loop;
end;
$$;

-- Statement transition tables avoid rebuilding an analysis for each pupil in a batch.
create function wts_internal.term_analysis_scores_changed()
returns trigger language plpgsql security definer set search_path = pg_catalog, public, wts_internal
as $$
declare r record;
begin
  if TG_OP='INSERT' then
    for r in select distinct class_key,subject_index,academic_session,term from new_scores loop
      perform wts_internal.term_analysis_refresh(r.class_key,r.subject_index,r.academic_session,r.term);
    end loop;
  elsif TG_OP='DELETE' then
    for r in select distinct class_key,subject_index,academic_session,term from old_scores loop
      perform wts_internal.term_analysis_refresh(r.class_key,r.subject_index,r.academic_session,r.term);
    end loop;
  else
    for r in select class_key,subject_index,academic_session,term from new_scores union select class_key,subject_index,academic_session,term from old_scores loop
      perform wts_internal.term_analysis_refresh(r.class_key,r.subject_index,r.academic_session,r.term);
    end loop;
  end if;
  return null;
end;
$$;
create trigger staff_term_analysis_insert after insert on public.scores referencing new table as new_scores for each statement execute function wts_internal.term_analysis_scores_changed();
create trigger staff_term_analysis_update after update on public.scores referencing old table as old_scores new table as new_scores for each statement execute function wts_internal.term_analysis_scores_changed();
create trigger staff_term_analysis_delete after delete on public.scores referencing old table as old_scores for each statement execute function wts_internal.term_analysis_scores_changed();

create function public.school_staff_term_analysis_read(p_session_id uuid,p_session_secret text,p_teacher_id uuid default null)
returns jsonb language plpgsql security definer set search_path = pg_catalog, extensions, public, wts_internal
as $$
declare v_session jsonb; v_person uuid; v_teacher uuid; v_all boolean; v_current_session text; v_current_term text; r record; v_teachers jsonb;
begin
  v_session:=public.school_identity_session_validate(p_session_id,p_session_secret,'staff_self_service');
  if coalesce((v_session->>'ok')::boolean,false) is not true then return v_session; end if;
  v_person:=(v_session->>'person_id')::uuid;
  v_teacher:=coalesce(p_teacher_id,v_person);
  v_all:=(coalesce((v_session->'institutional_authority'->>'active')::boolean,false)
      and v_session->'institutional_authority'->>'classification' in ('proprietor','system_owner'))
    or exists(select 1 from public.school_staff_role_assignments where person_id=v_person and role_code in ('vice_principal','proprietor') and assignment_status='active' and effective_from<=now() and (effective_until is null or effective_until>now()))
    or exists(select 1 from public.school_portfolio_assignments where holder_person_id=v_person and portfolio_code in ('vice_principal','proprietor') and assignment_status='active' and effective_from<=now() and (effective_until is null or effective_until>now()));
  if v_teacher<>v_person and not v_all then return jsonb_build_object('ok',false,'code','ANALYSIS_ACCESS_DENIED'); end if;
  select value into v_current_session from public.settings where key='session';
  select value into v_current_term from public.settings where key='term';
  -- Reconcile current allocations when a profile is opened, including pending subjects.
  for r in select distinct class_key,subject_index from wts_internal.term_analysis_allocations(v_current_session,v_current_term) where person_id=v_teacher loop
    perform wts_internal.term_analysis_refresh(r.class_key,r.subject_index,v_current_session,v_current_term);
  end loop;
  if v_all then
    select coalesce(jsonb_agg(jsonb_build_object('person_id',central_person_id,'full_name',full_name) order by full_name),'[]'::jsonb) into v_teachers
    from public.staff_attendance_profiles where central_person_id is not null
      and (employment_status='active' or exists(select 1 from wts_internal.staff_term_analyses a where a.person_id=central_person_id));
  else v_teachers:='[]'::jsonb; end if;
  return jsonb_build_object('ok',true,'can_view_all',v_all,'teachers',v_teachers,'person_id',v_teacher,
    'current_session',v_current_session,'current_term',v_current_term,
    'analyses',coalesce((select jsonb_agg(to_jsonb(a)-'person_id' order by academic_session desc,term desc,kind,class_key,subject_index) from wts_internal.staff_term_analyses a where person_id=v_teacher),'[]'::jsonb));
end;
$$;

-- Private schema has no browser USAGE. Explicitly restrict new helpers as well.
revoke all on wts_internal.staff_term_analyses from public,anon,authenticated;
revoke all on function wts_internal.term_analysis_figures(text,integer,text,text),wts_internal.term_analysis_allocations(text,text),wts_internal.term_analysis_refresh(text,integer,text,text),wts_internal.term_analysis_scores_changed() from public,anon,authenticated;
revoke all on function public.school_staff_term_analysis_read(uuid,text,uuid) from public;
grant execute on function public.school_staff_term_analysis_read(uuid,text,uuid) to anon,authenticated,service_role;

-- Backfill only periods supported by recorded allocation metadata (and the current period).
do $$ declare r record; begin
  for r in
    select distinct sc.class_key,sc.subject_index,sc.academic_session,sc.term from public.scores sc
    where exists(select 1 from wts_internal.term_analysis_allocations(sc.academic_session,sc.term) a where a.class_key=sc.class_key and (a.subject_index=sc.subject_index or a.subject_index=-1))
  loop perform wts_internal.term_analysis_refresh(r.class_key,r.subject_index,r.academic_session,r.term); end loop;
end $$;

notify pgrst,'reload schema';
commit;
