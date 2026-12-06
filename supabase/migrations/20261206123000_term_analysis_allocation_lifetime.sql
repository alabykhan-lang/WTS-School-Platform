begin;

-- Use the same capped CA total in the component comparison and overall total.
create or replace function wts_internal.term_analysis_figures(p_class text, p_subject integer, p_session text, p_term text)
returns jsonb language sql stable security definer
set search_path = pg_catalog, public, wts_internal
as $$
with raw as (
  select sc.student_id, st.name, sc.subject_index, least(30,sc.ca1+sc.ca2+sc.ca3) ca,
    sc.exam, least(30,sc.ca1+sc.ca2+sc.ca3)+sc.exam total,
    sc.ca1 is not null and sc.ca2 is not null and sc.ca3 is not null and sc.exam is not null ready
  from public.scores sc join public.students st on st.id=sc.student_id
  where sc.class_key=p_class and sc.academic_session=p_session and sc.term=p_term
    and (p_subject=-1 or sc.subject_index=p_subject)
), pupils as (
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

-- Saved history remains readable, but a revoked allocation must not receive
-- any subsequent pupils or marks from its replacement teacher's work.
create or replace function wts_internal.term_analysis_refresh(p_class text,p_subject integer,p_session text,p_term text)
returns void language plpgsql security definer set search_path = pg_catalog, public, wts_internal
as $$
declare v_kind text; v_index integer; v_figures jsonb;
begin
  if p_session is null or p_term is null then return; end if;
  foreach v_kind in array array['subject','class'] loop
    v_index := case when v_kind='subject' then p_subject else -1 end;
    if exists(select 1 from wts_internal.term_analysis_allocations(p_session,p_term) a where a.class_key=p_class and a.kind=v_kind and a.subject_index=v_index) then
      v_figures := wts_internal.term_analysis_figures(p_class,v_index,p_session,p_term);
      insert into wts_internal.staff_term_analyses as saved(person_id,academic_session,term,kind,class_key,subject_index,analysis)
      select a.person_id,p_session,p_term,v_kind,p_class,v_index,v_figures
      from wts_internal.term_analysis_allocations(p_session,p_term) a
      where a.class_key=p_class and a.kind=v_kind and a.subject_index=v_index
      on conflict(person_id,academic_session,term,kind,class_key,subject_index) do update
        set analysis=excluded.analysis, updated_at=now()
        where saved.analysis is distinct from excluded.analysis;
    end if;
  end loop;
end;
$$;

commit;
