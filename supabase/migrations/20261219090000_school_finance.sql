-- School Finance (live portal) — schema, helpers and RPCs.
-- Money in, money out only. Roles and site are locked server-side from the
-- signed-in Staff Portal session. Roster is read live from public.students.

create table if not exists public.finance_periods (
  id bigserial primary key,
  session text not null,
  term text not null,
  sort integer not null,
  is_current boolean not null default false
);

create table if not exists public.finance_charges (
  id bigserial primary key,
  name text not null,
  sort integer not null default 0,
  created_at timestamptz not null default now()
);

create table if not exists public.finance_level_charges (
  id bigserial primary key,
  period_id bigint not null references public.finance_periods(id),
  level text not null,
  charge_id bigint not null references public.finance_charges(id),
  amount bigint not null default 0,
  is_on boolean not null default true,
  unique (period_id, level, charge_id)
);

create table if not exists public.finance_payments (
  id bigserial primary key,
  pupil_id uuid not null references public.students(id),
  charge_id bigint not null default 0,
  amount bigint not null,
  date date not null,
  receipt_no text not null,
  received_by text not null,
  method text not null,
  period_id bigint not null references public.finance_periods(id),
  created_by uuid,
  created_at timestamptz not null default now()
);

create table if not exists public.finance_reversals (
  id bigserial primary key,
  payment_id bigint not null references public.finance_payments(id),
  amount bigint not null,
  date date not null,
  reason text not null check (reason in ('Error','Mistake')),
  note text not null default '',
  corrected_by text not null,
  created_by uuid,
  created_at timestamptz not null default now()
);

create table if not exists public.finance_money_out (
  id bigserial primary key,
  date date not null,
  paid_to text not null,
  purpose text not null,
  paid_from text not null,
  recorded_by text not null,
  amount bigint not null,
  period_id bigint not null references public.finance_periods(id),
  created_by uuid,
  created_at timestamptz not null default now()
);

create table if not exists public.finance_carryovers (
  id bigserial primary key,
  period_id bigint not null references public.finance_periods(id),
  pupil_id uuid not null references public.students(id),
  amount bigint not null,
  unique (period_id, pupil_id)
);

create table if not exists public.finance_grace_events (
  id bigserial primary key,
  pupil_id uuid not null references public.students(id),
  period_id bigint not null references public.finance_periods(id),
  action text not null check (action in ('activated','removed')),
  category text not null default '',
  note text not null default '',
  actor text not null,
  actor_person_id uuid,
  date date not null,
  created_at timestamptz not null default now()
);

create table if not exists public.finance_roles (
  person_id uuid primary key references public.school_people(id),
  role text not null check (role in ('proprietor','temporary_bursar','permanent_bursar')),
  assigned_by uuid,
  assigned_at timestamptz not null default now()
);

create table if not exists public.finance_meta (
  key text primary key,
  value text not null
);

create index if not exists finance_payments_pupil_idx on public.finance_payments (pupil_id, period_id);
create index if not exists finance_payments_period_date_idx on public.finance_payments (period_id, date);
create index if not exists finance_payments_receipt_idx on public.finance_payments (receipt_no);
create index if not exists finance_reversals_payment_idx on public.finance_reversals (payment_id);
create index if not exists finance_reversals_date_idx on public.finance_reversals (date);
create index if not exists finance_money_out_period_date_idx on public.finance_money_out (period_id, date);
create index if not exists finance_level_charges_period_idx on public.finance_level_charges (period_id, level);
create index if not exists finance_grace_pupil_idx on public.finance_grace_events (pupil_id);
create index if not exists finance_carryovers_period_idx on public.finance_carryovers (period_id);
create index if not exists students_class_active_idx on public.students (class_key) where coalesce(archived, false) = false;

alter table public.finance_periods enable row level security;
alter table public.finance_charges enable row level security;
alter table public.finance_level_charges enable row level security;
alter table public.finance_payments enable row level security;
alter table public.finance_reversals enable row level security;
alter table public.finance_money_out enable row level security;
alter table public.finance_carryovers enable row level security;
alter table public.finance_grace_events enable row level security;
alter table public.finance_roles enable row level security;
alter table public.finance_meta enable row level security;

-- Class labels and level groups: exact prototype labels.
create or replace function public.finance_class_label(p_class_key text)
returns text language sql immutable as $$
  select case lower(coalesce(p_class_key, ''))
    when 'creche' then 'Creche'
    when 'kg1' then 'KG 1'
    when 'kg2' then 'KG 2'
    when 'nursery1' then 'Nursery 1'
    when 'nursery2' then 'Nursery 2'
    when 'primary1' then 'Primary 1'
    when 'primary2' then 'Primary 2'
    when 'primary3' then 'Primary 3'
    when 'primary4' then 'Primary 4'
    when 'primary5' then 'Primary 5'
    when 'jss1' then 'JSS 1'
    when 'jss2' then 'JSS 2'
    when 'jss3' then 'JSS 3'
    when 'ss1-general' then 'SS1 General'
    when 'ss2-arts' then 'SS2 Arts'
    when 'ss2-business' then 'SS2 Business'
    when 'ss2-science' then 'SS2 Science'
    when 'ss3-arts' then 'SS3 Arts'
    when 'ss3-business' then 'SS3 Business'
    when 'ss3-science' then 'SS3 Science'
    else null
  end
$$;

create or replace function public.finance_is_temp(p_class_key text)
returns boolean language sql immutable as $$
  select lower(coalesce(p_class_key, '')) in ('creche','kg1','kg2','nursery1','nursery2','primary1')
$$;

create or replace function public.finance_level_of(p_class_key text)
returns text language sql immutable as $$
  select case
    when lower(coalesce(p_class_key,'')) in ('creche','kg1','kg2','nursery1','nursery2') then 'Early Childhood'
    when lower(coalesce(p_class_key,'')) in ('primary1','primary2','primary3','primary4','primary5') then 'Primary'
    when lower(coalesce(p_class_key,'')) in ('jss1','jss2','jss3') then 'Junior Secondary'
    when lower(coalesce(p_class_key,'')) = 'ss1-general' or lower(coalesce(p_class_key,'')) like 'ss2-%' or lower(coalesce(p_class_key,'')) like 'ss3-%' then 'Senior Secondary'
    else null
  end
$$;

create or replace function public.finance_bursar_for_class(p_class_key text)
returns text language sql immutable as $$
  select case when public.finance_is_temp(p_class_key) then 'Temporary Site Bursar' else 'Permanent Site Bursar' end
$$;

create or replace function public.finance_site_for_label(p_label text)
returns text language sql immutable as $$
  select case when p_label = 'Temporary Site Bursar' then 'Temporary Site'
    when p_label = 'Permanent Site Bursar' then 'Permanent Site' else null end
$$;

create or replace function public.finance_naira(p_amount bigint)
returns text language sql immutable as $$
  select '₦' || to_char(coalesce(p_amount, 0), 'FM999,999,999,999,990')
$$;

-- Who is calling? Proprietor: active proprietor classification or explicit role
-- grant. Bursars: explicit grant in finance_roles. Everyone else is refused.
create or replace function public.finance_actor_core(p_session_id uuid, p_session_secret text)
returns jsonb language plpgsql security definer set search_path = public, pg_catalog as $$
declare
  ctx jsonb;
  who uuid;
  v_role text := 'none';
  v_name text;
  v_site text;
  v_people_name text;
begin
  ctx := public.school_identity_session_validate(p_session_id, p_session_secret, 'staff_self_service');
  if coalesce((ctx ->> 'ok')::boolean, false) is not true then
    return jsonb_build_object('ok', false, 'code', coalesce(ctx ->> 'code', 'STAFF_SESSION_REQUIRED'));
  end if;
  who := (ctx ->> 'person_id')::uuid;

  select coalesce(nullif(trim(sa.full_name), ''), nullif(trim(p.full_name), '')) into v_name
  from public.school_people p
  left join public.staff_attendance_profiles sa on sa.central_person_id = p.id
  where p.id = who
  limit 1;
  select full_name into v_people_name from public.school_people where id = who;

  if exists (select 1 from public.finance_roles r where r.person_id = who and r.role = 'proprietor')
     or exists (select 1 from public.school_people p where p.id = who and p.person_status = 'active' and p.institutional_classification = 'proprietor') then
    v_role := 'proprietor';
  elsif exists (select 1 from public.finance_roles r where r.person_id = who and r.role = 'temporary_bursar') then
    v_role := 'temporary_bursar';
  elsif exists (select 1 from public.finance_roles r where r.person_id = who and r.role = 'permanent_bursar') then
    v_role := 'permanent_bursar';
  end if;

  v_site := case v_role when 'temporary_bursar' then 'Temporary Site' when 'permanent_bursar' then 'Permanent Site' else null end;
  return jsonb_build_object(
    'ok', true,
    'person_id', who,
    'name', coalesce(v_name, v_people_name, 'Staff member'),
    'role', v_role,
    'site', v_site,
    'is_proprietor', v_role = 'proprietor',
    'is_bursar', v_role in ('temporary_bursar','permanent_bursar')
  );
end $$;

create or replace function public.finance_actor(p_session_id uuid, p_session_secret text)
returns jsonb language sql security definer set search_path = public, pg_catalog as $$
  select public.finance_actor_core(p_session_id, p_session_secret)
$$;

create or replace function public.finance_meta_get(p_key text)
returns text language sql stable security definer set search_path = public as $$
  select value from public.finance_meta where key = p_key
$$;

-- Whole state for the signed-in account, already scoped to its role/site.
create or replace function public.finance_state(p_session_id uuid, p_session_secret text)
returns jsonb language plpgsql security definer set search_path = public, pg_catalog as $$
declare
  a jsonb;
  v_role text;
  v_prop boolean;
  v_temp boolean;
  v_site_label text;
  v_period record;
  v_pupils jsonb;
  v_payments jsonb;
  v_reversals jsonb;
  v_carry jsonb;
  v_grace jsonb;
  v_out jsonb;
  v_charges jsonb;
  v_levels jsonb;
  v_periods jsonb;
  v_staff jsonb;
  v_prop_name text;
begin
  a := public.finance_actor_core(p_session_id, p_session_secret);
  if coalesce((a ->> 'ok')::boolean, false) is not true then return a; end if;
  v_role := coalesce(a ->> 'role', 'none');
  if v_role = 'none' then
    return jsonb_build_object('ok', false, 'code', 'FORBIDDEN', 'error', 'Finance is for the Proprietor and the two site bursars only.');
  end if;
  v_prop := v_role = 'proprietor';
  v_temp := v_role = 'temporary_bursar';
  v_site_label := case v_role when 'temporary_bursar' then 'Temporary Site Bursar' when 'permanent_bursar' then 'Permanent Site Bursar' else null end;

  select * into v_period from public.finance_periods where is_current order by id desc limit 1;

  select coalesce(jsonb_agg(jsonb_build_object(
      'id', s.id::text, 'name', s.name, 'className', public.finance_class_label(s.class_key),
      'admno', coalesce(s.admno, '')
    ) order by s.name), '[]'::jsonb) into v_pupils
  from public.students s
  where coalesce(s.archived, false) = false
    and public.finance_class_label(s.class_key) is not null
    and (v_prop or (v_temp and public.finance_is_temp(s.class_key)) or (not v_prop and not v_temp and not public.finance_is_temp(s.class_key)));

  select coalesce(jsonb_agg(jsonb_build_object(
      'id', p.id, 'pupilId', p.pupil_id::text, 'chargeId', p.charge_id, 'amount', p.amount,
      'date', to_char(p.date, 'YYYY-MM-DD'), 'receiptNo', p.receipt_no,
      'receivedBy', p.received_by, 'method', p.method, 'periodId', p.period_id
    ) order by p.id), '[]'::jsonb) into v_payments
  from public.finance_payments p
  join public.students s on s.id = p.pupil_id
  where v_prop or (v_temp and public.finance_is_temp(s.class_key)) or (not v_prop and not v_temp and not public.finance_is_temp(s.class_key));

  select coalesce(jsonb_agg(jsonb_build_object(
      'id', r.id, 'paymentId', r.payment_id, 'amount', r.amount,
      'date', to_char(r.date, 'YYYY-MM-DD'), 'reason', r.reason, 'note', r.note,
      'correctedBy', r.corrected_by
    ) order by r.id), '[]'::jsonb) into v_reversals
  from public.finance_reversals r
  join public.finance_payments p on p.id = r.payment_id
  join public.students s on s.id = p.pupil_id
  where v_prop or (v_temp and public.finance_is_temp(s.class_key)) or (not v_prop and not v_temp and not public.finance_is_temp(s.class_key));

  select coalesce(jsonb_agg(jsonb_build_object(
      'id', c.id, 'periodId', c.period_id, 'pupilId', c.pupil_id::text, 'amount', c.amount
    ) order by c.id), '[]'::jsonb) into v_carry
  from public.finance_carryovers c
  join public.students s on s.id = c.pupil_id
  where v_prop or (v_temp and public.finance_is_temp(s.class_key)) or (not v_prop and not v_temp and not public.finance_is_temp(s.class_key));

  select coalesce(jsonb_agg(jsonb_build_object(
      'id', g.id, 'pupilId', g.pupil_id::text, 'periodId', g.period_id, 'action', g.action,
      'category', g.category, 'note', g.note, 'actor', g.actor, 'date', to_char(g.date, 'YYYY-MM-DD')
    ) order by g.id), '[]'::jsonb) into v_grace
  from public.finance_grace_events g
  join public.students s on s.id = g.pupil_id
  where v_prop or (v_temp and public.finance_is_temp(s.class_key)) or (not v_prop and not v_temp and not public.finance_is_temp(s.class_key));

  select coalesce(jsonb_agg(jsonb_build_object(
      'id', m.id, 'date', to_char(m.date, 'YYYY-MM-DD'), 'paidTo', m.paid_to,
      'purpose', m.purpose, 'paidFrom', m.paid_from, 'recordedBy', m.recorded_by,
      'amount', m.amount, 'periodId', m.period_id
    ) order by m.id), '[]'::jsonb) into v_out
  from public.finance_money_out m
  where v_prop or m.paid_from = v_site_label;

  select coalesce(jsonb_agg(jsonb_build_object('id', c.id, 'name', c.name, 'amount', 0) order by c.sort, c.id), '[]'::jsonb)
    into v_charges from public.finance_charges c;

  select coalesce(jsonb_agg(jsonb_build_object(
      'id', l.id, 'periodId', l.period_id, 'level', l.level, 'chargeId', l.charge_id,
      'amount', l.amount, 'isOn', l.is_on
    ) order by l.id), '[]'::jsonb) into v_levels
  from public.finance_level_charges l;

  select coalesce(jsonb_agg(jsonb_build_object(
      'id', p.id, 'session', p.session, 'term', p.term, 'sort', p.sort, 'isCurrent', p.is_current
    ) order by p.sort, p.id), '[]'::jsonb) into v_periods
  from public.finance_periods p;

  select coalesce(jsonb_agg(jsonb_build_object(
      'id', p.id::text, 'name', coalesce(nullif(trim(p.full_name), ''), 'Staff member'),
      'designation', coalesce(sp.designation, ''), 'role', coalesce(r.role, '')
    ) order by p.full_name), '[]'::jsonb) into v_staff
  from public.school_people p
  join public.staff_attendance_profiles sp on sp.central_person_id = p.id
  left join public.finance_roles r on r.person_id = p.id
  where v_prop and p.person_status = 'active';

  select full_name into v_prop_name from public.school_people
  where person_status = 'active' and institutional_classification = 'proprietor' order by created_at limit 1;

  return jsonb_build_object(
    'ok', true,
    'private', false,
    'rosterLoaded', true,
    'periods', v_periods,
    'currentPeriodId', coalesce(v_period.id, 0),
    'levelCharges', v_levels,
    'carryovers', v_carry,
    'graceEvents', v_grace,
    'charges', v_charges,
    'pupils', v_pupils,
    'payments', v_payments,
    'reversals', v_reversals,
    'moneyOut', v_out,
    'names', jsonb_build_object(
      'temporaryBursar', coalesce(public.finance_meta_get('name_temporary_bursar'), ''),
      'permanentBursar', coalesce(public.finance_meta_get('name_permanent_bursar'), ''),
      'proprietor', coalesce(v_prop_name, 'Proprietor')
    ),
    'actor', jsonb_build_object(
      'person_id', a ->> 'person_id', 'name', a ->> 'name', 'role', v_role,
      'site', a ->> 'site', 'is_proprietor', v_prop,
      'label', case v_role when 'temporary_bursar' then 'Temporary Bursar' when 'permanent_bursar' then 'Permanent Bursar' else 'Proprietor' end
    ),
    'staff', v_staff
  );
end $$;

create or replace function public.finance_record_payment(
  p_session_id uuid, p_session_secret text, p_pupil_id uuid, p_lines jsonb,
  p_date date, p_received_by text, p_method text
) returns jsonb language plpgsql security definer set search_path = public, pg_catalog as $$
declare
  a jsonb; v_role text; v_period record; v_pupil record; v_level text; v_bursar text;
  v_item jsonb; v_charge_id bigint; v_amt bigint; v_charge_name text; v_row record;
  v_paid bigint; v_left bigint; v_prev_owed bigint; v_prev_paid bigint; v_seen bigint[] := array[]::bigint[];
  v_receipt_no text; v_counter bigint; v_total bigint := 0; v_received text; v_i integer;
begin
  a := public.finance_actor_core(p_session_id, p_session_secret);
  if coalesce((a ->> 'ok')::boolean, false) is not true then return a; end if;
  v_role := coalesce(a ->> 'role', 'none');
  if v_role = 'none' then return jsonb_build_object('ok', false, 'code', 'FORBIDDEN', 'error', 'Finance is for the Proprietor and the two site bursars only.'); end if;
  if p_method not in ('Cash','Transfer') then return jsonb_build_object('ok', false, 'error', 'Pick Cash or Transfer.'); end if;
  if p_date is null then return jsonb_build_object('ok', false, 'error', 'Pick a date.'); end if;
  if p_lines is null or jsonb_typeof(p_lines) <> 'array' or jsonb_array_length(p_lines) < 1 then
    return jsonb_build_object('ok', false, 'error', 'Tick at least one charge for this payment.');
  end if;
  if jsonb_array_length(p_lines) > 40 then return jsonb_build_object('ok', false, 'error', 'Too many charge lines in one payment.'); end if;

  select s.id, s.class_key into v_pupil from public.students s
  where s.id = p_pupil_id and coalesce(s.archived, false) = false;
  if v_pupil.id is null or public.finance_class_label(v_pupil.class_key) is null then
    return jsonb_build_object('ok', false, 'error', 'That pupil or student was not found.');
  end if;
  v_level := public.finance_level_of(v_pupil.class_key);
  v_bursar := public.finance_bursar_for_class(v_pupil.class_key);

  if v_role = 'temporary_bursar' then
    if public.finance_is_temp(v_pupil.class_key) is not true then
      return jsonb_build_object('ok', false, 'error', 'A bursar can only record payments for his own site.');
    end if;
    v_received := 'Temporary Site Bursar';
  elsif v_role = 'permanent_bursar' then
    if public.finance_is_temp(v_pupil.class_key) is true then
      return jsonb_build_object('ok', false, 'error', 'A bursar can only record payments for his own site.');
    end if;
    v_received := 'Permanent Site Bursar';
  else
    v_received := coalesce(p_received_by, '');
  end if;

  if v_received not in ('Temporary Site Bursar','Permanent Site Bursar','Proprietor') then
    return jsonb_build_object('ok', false, 'error', 'Pick who received this money.');
  end if;
  if v_received <> v_bursar and v_received <> 'Proprietor' then
    return jsonb_build_object('ok', false, 'error', public.finance_class_label(v_pupil.class_key) || ' is ' ||
      case when public.finance_is_temp(v_pupil.class_key) then 'Temporary Site' else 'Permanent Site' end ||
      ', so only the ' || v_bursar || ' or the Proprietor can receive this money.');
  end if;
  if v_received = 'Proprietor' and p_method <> 'Transfer' then
    return jsonb_build_object('ok', false, 'error', 'Cash? Proprietor gives it to the bursar — record under the bursar.');
  end if;

  select * into v_period from public.finance_periods where is_current order by id desc limit 1;
  if v_period.id is null then return jsonb_build_object('ok', false, 'error', 'No current term is set up yet.'); end if;

  -- Validate every line first.
  for v_i in 0 .. jsonb_array_length(p_lines) - 1 loop
    v_item := p_lines -> v_i;
    v_charge_id := coalesce((v_item ->> 'chargeId')::bigint, (v_item ->> 'charge_id')::bigint);
    v_amt := coalesce((v_item ->> 'amount')::bigint, 0);
    if v_amt <= 0 or v_amt > 100000000 then
      return jsonb_build_object('ok', false, 'error', 'Every amount must be a whole number greater than zero.');
    end if;
    if v_charge_id = any(v_seen) then
      return jsonb_build_object('ok', false, 'error', 'Each charge can appear only once in one payment.');
    end if;
    v_seen := array_append(v_seen, v_charge_id);
    v_total := v_total + v_amt;

    if v_charge_id = 0 then
      select coalesce(c.amount, 0) into v_prev_owed from public.finance_carryovers c
      where c.period_id = v_period.id and c.pupil_id = p_pupil_id;
      select coalesce(sum(p.amount - coalesce((select sum(r.amount) from public.finance_reversals r where r.payment_id = p.id), 0)), 0)
        into v_prev_paid from public.finance_payments p
      where p.pupil_id = p_pupil_id and p.period_id = v_period.id and p.charge_id = 0;
      v_left := coalesce(v_prev_owed, 0) - coalesce(v_prev_paid, 0);
      if v_left <= 0 then
        return jsonb_build_object('ok', false, 'error', 'This pupil or student has no previous balance left in this term.');
      end if;
      if v_amt > v_left then
        return jsonb_build_object('ok', false, 'error', 'Previous balance: only ' || public.finance_naira(v_left) || ' is left, so no more than that can be recorded.');
      end if;
    else
      select c.name into v_charge_name from public.finance_charges c where c.id = v_charge_id;
      if v_charge_name is null then return jsonb_build_object('ok', false, 'error', 'One of those charges was not found.'); end if;
      select * into v_row from public.finance_level_charges l
      where l.period_id = v_period.id and l.charge_id = v_charge_id and l.level = v_level;
      if v_row.id is null or v_row.is_on is not true then
        return jsonb_build_object('ok', false, 'error', v_charge_name || ' is switched Off for this term, so no payment can be recorded under it.');
      end if;
      select coalesce(sum(p.amount - coalesce((select sum(r.amount) from public.finance_reversals r where r.payment_id = p.id), 0)), 0)
        into v_paid from public.finance_payments p
      where p.pupil_id = p_pupil_id and p.period_id = v_period.id and p.charge_id = v_charge_id;
      v_left := v_row.amount - v_paid;
      if v_amt > v_left then
        if v_left <= 0 then
          return jsonb_build_object('ok', false, 'error', v_charge_name || ' is already fully paid for this pupil or student' ||
            case when v_row.amount = 0 then ' (its amount is ₦0 — set it in Settings first)' else '' end || ', so this payment was not saved.');
        end if;
        return jsonb_build_object('ok', false, 'error', v_charge_name || ': only ' || public.finance_naira(v_left) || ' is left for this pupil or student, so no more than that can be recorded.');
      end if;
    end if;
  end loop;

  insert into public.finance_meta (key, value) values ('receipt_counter', '1')
    on conflict (key) do update set value = (public.finance_meta.value::bigint + 1)::text
    returning value::bigint into v_counter;
  v_receipt_no := 'R-' || lpad(v_counter::text, 4, '0');

  for v_i in 0 .. jsonb_array_length(p_lines) - 1 loop
    v_item := p_lines -> v_i;
    v_charge_id := coalesce((v_item ->> 'chargeId')::bigint, (v_item ->> 'charge_id')::bigint);
    v_amt := (v_item ->> 'amount')::bigint;
    insert into public.finance_payments (pupil_id, charge_id, amount, date, receipt_no, received_by, method, period_id, created_by)
    values (p_pupil_id, v_charge_id, v_amt, p_date, v_receipt_no, v_received, p_method, v_period.id, (a ->> 'person_id')::uuid);
  end loop;

  return jsonb_build_object('ok', true, 'receiptNo', v_receipt_no, 'total', v_total);
end $$;

create or replace function public.finance_record_reversal(
  p_session_id uuid, p_session_secret text, p_payment_id bigint, p_amount bigint,
  p_date date, p_reason text, p_note text, p_corrected_by text
) returns jsonb language plpgsql security definer set search_path = public, pg_catalog as $$
declare
  a jsonb; v_role text; v_line record; v_period record; v_pupil record; v_bursar text;
  v_corrected text; v_past bigint; v_net bigint; v_id bigint;
begin
  a := public.finance_actor_core(p_session_id, p_session_secret);
  if coalesce((a ->> 'ok')::boolean, false) is not true then return a; end if;
  v_role := coalesce(a ->> 'role', 'none');
  if v_role = 'none' then return jsonb_build_object('ok', false, 'code', 'FORBIDDEN', 'error', 'Finance is for the Proprietor and the two site bursars only.'); end if;
  if p_reason not in ('Error','Mistake') then return jsonb_build_object('ok', false, 'error', 'Pick Error or Mistake.'); end if;
  if p_amount is null or p_amount <= 0 or p_amount > 100000000 then return jsonb_build_object('ok', false, 'error', 'Write the amount to withdraw in naira.'); end if;
  if p_date is null then return jsonb_build_object('ok', false, 'error', 'Pick a date.'); end if;

  select * into v_line from public.finance_payments where id = p_payment_id;
  if v_line.id is null then return jsonb_build_object('ok', false, 'error', 'That payment was not found.'); end if;
  select * into v_period from public.finance_periods where is_current order by id desc limit 1;
  if v_line.period_id <> v_period.id then
    return jsonb_build_object('ok', false, 'error', 'That payment belongs to a past term, which is read-only. Corrections are logged in the current term only.');
  end if;
  select s.id, s.class_key into v_pupil from public.students s where s.id = v_line.pupil_id;
  v_bursar := public.finance_bursar_for_class(v_pupil.class_key);

  if v_role in ('temporary_bursar','permanent_bursar') then
    if (v_role = 'temporary_bursar' and public.finance_is_temp(v_pupil.class_key) is not true)
       or (v_role = 'permanent_bursar' and public.finance_is_temp(v_pupil.class_key) is true) then
      return jsonb_build_object('ok', false, 'error', 'A bursar can only correct payments on his own site.');
    end if;
    v_corrected := case v_role when 'temporary_bursar' then 'Temporary Site Bursar' else 'Permanent Site Bursar' end;
  else
    v_corrected := coalesce(p_corrected_by, '');
    if v_corrected <> v_bursar and v_corrected <> 'Proprietor' then
      return jsonb_build_object('ok', false, 'error', public.finance_class_label(v_pupil.class_key) || ' is ' ||
        case when public.finance_is_temp(v_pupil.class_key) then 'Temporary Site' else 'Permanent Site' end ||
        ', so only the ' || v_bursar || ' or the Proprietor can correct this payment.');
    end if;
  end if;

  select coalesce(sum(r.amount), 0) into v_past from public.finance_reversals r where r.payment_id = v_line.id;
  v_net := v_line.amount - v_past;
  if p_amount > v_net then
    return jsonb_build_object('ok', false, 'error', 'Only ' || public.finance_naira(v_net) || ' is left on that payment line, so no more than that can be withdrawn.');
  end if;

  insert into public.finance_reversals (payment_id, amount, date, reason, note, corrected_by, created_by)
  values (p_payment_id, p_amount, p_date, p_reason, coalesce(trim(p_note), ''), v_corrected, (a ->> 'person_id')::uuid)
  returning id into v_id;
  return jsonb_build_object('ok', true, 'id', v_id, 'netRemaining', v_net - p_amount);
end $$;

create or replace function public.finance_record_money_out(
  p_session_id uuid, p_session_secret text, p_date date, p_paid_to text,
  p_purpose text, p_amount bigint
) returns jsonb language plpgsql security definer set search_path = public, pg_catalog as $$
declare
  a jsonb; v_role text; v_label text; v_period record; v_id bigint;
begin
  a := public.finance_actor_core(p_session_id, p_session_secret);
  if coalesce((a ->> 'ok')::boolean, false) is not true then return a; end if;
  v_role := coalesce(a ->> 'role', 'none');
  if v_role = 'proprietor' then
    return jsonb_build_object('ok', false, 'error', 'The Proprietor records no money out — each bursar records his own site''s money out.');
  end if;
  if v_role not in ('temporary_bursar','permanent_bursar') then
    return jsonb_build_object('ok', false, 'code', 'FORBIDDEN', 'error', 'Finance is for the Proprietor and the two site bursars only.');
  end if;
  if p_date is null then return jsonb_build_object('ok', false, 'error', 'Pick a date.'); end if;
  if coalesce(trim(p_paid_to), '') = '' then return jsonb_build_object('ok', false, 'error', 'Write who was paid.'); end if;
  if coalesce(trim(p_purpose), '') = '' then return jsonb_build_object('ok', false, 'error', 'Write the purpose.'); end if;
  if p_amount is null or p_amount <= 0 or p_amount > 100000000 then return jsonb_build_object('ok', false, 'error', 'Write the money out amount in naira.'); end if;
  v_label := case v_role when 'temporary_bursar' then 'Temporary Site Bursar' else 'Permanent Site Bursar' end;
  select * into v_period from public.finance_periods where is_current order by id desc limit 1;
  if v_period.id is null then return jsonb_build_object('ok', false, 'error', 'No current term is set up yet.'); end if;
  insert into public.finance_money_out (date, paid_to, purpose, paid_from, recorded_by, amount, period_id, created_by)
  values (p_date, trim(p_paid_to), trim(p_purpose), v_label, v_label, p_amount, v_period.id, (a ->> 'person_id')::uuid)
  returning id into v_id;
  return jsonb_build_object('ok', true, 'id', v_id);
end $$;

create or replace function public.finance_update_level_charges(
  p_session_id uuid, p_session_secret text, p_charges jsonb
) returns jsonb language plpgsql security definer set search_path = public, pg_catalog as $$
declare
  a jsonb; v_period record; v_item jsonb; v_id bigint; v_amt bigint; v_i integer; v_count integer;
begin
  a := public.finance_actor_core(p_session_id, p_session_secret);
  if coalesce((a ->> 'ok')::boolean, false) is not true then return a; end if;
  if a ->> 'role' <> 'proprietor' then
    return jsonb_build_object('ok', false, 'code', 'FORBIDDEN', 'error', 'Settings is for the Proprietor only, so this change was not saved.');
  end if;
  if p_charges is null or jsonb_typeof(p_charges) <> 'array' then
    return jsonb_build_object('ok', false, 'error', 'No amounts to save.');
  end if;
  select * into v_period from public.finance_periods where is_current order by id desc limit 1;
  for v_i in 0 .. jsonb_array_length(p_charges) - 1 loop
    v_item := p_charges -> v_i;
    v_id := (v_item ->> 'id')::bigint;
    v_amt := coalesce((v_item ->> 'amount')::bigint, 0);
    if v_amt < 0 or v_amt > 100000000 then return jsonb_build_object('ok', false, 'error', 'Every amount must be a number, 0 or more.'); end if;
    update public.finance_level_charges l set amount = v_amt
      where l.id = v_id and l.period_id = v_period.id;
    get diagnostics v_count = row_count;
    if v_count = 0 then return jsonb_build_object('ok', false, 'error', 'Those amounts are not this term''s. Past terms are read-only.'); end if;
  end loop;
  return jsonb_build_object('ok', true);
end $$;

create or replace function public.finance_add_fee_category(
  p_session_id uuid, p_session_secret text, p_name text
) returns jsonb language plpgsql security definer set search_path = public, pg_catalog as $$
declare
  a jsonb; v_name text; v_period record; v_sort integer; v_id bigint; v_level text;
begin
  a := public.finance_actor_core(p_session_id, p_session_secret);
  if coalesce((a ->> 'ok')::boolean, false) is not true then return a; end if;
  if a ->> 'role' <> 'proprietor' then
    return jsonb_build_object('ok', false, 'code', 'FORBIDDEN', 'error', 'Settings is for the Proprietor only, so this change was not saved.');
  end if;
  v_name := trim(coalesce(p_name, ''));
  if v_name = '' then return jsonb_build_object('ok', false, 'error', 'Write the fee category name.'); end if;
  if length(v_name) > 60 then return jsonb_build_object('ok', false, 'error', 'The fee category name is too long.'); end if;
  if lower(v_name) = 'previous balance' then
    return jsonb_build_object('ok', false, 'error', 'Previous balance is already used for carried-over debt. Pick another name.');
  end if;
  if exists (select 1 from public.finance_charges c where lower(trim(c.name)) = lower(v_name)) then
    return jsonb_build_object('ok', false, 'error', 'There is already a fee category called ' || v_name || '.');
  end if;
  select * into v_period from public.finance_periods where is_current order by id desc limit 1;
  select coalesce(max(sort), -1) + 1 into v_sort from public.finance_charges;
  insert into public.finance_charges (name, sort) values (v_name, v_sort) returning id into v_id;
  foreach v_level in array array['Early Childhood','Primary','Junior Secondary','Senior Secondary'] loop
    insert into public.finance_level_charges (period_id, level, charge_id, amount, is_on)
    values (v_period.id, v_level, v_id, 0, true);
  end loop;
  return jsonb_build_object('ok', true, 'id', v_id, 'name', v_name);
end $$;

create or replace function public.finance_set_category_on(
  p_session_id uuid, p_session_secret text, p_charge_id bigint, p_is_on boolean
) returns jsonb language plpgsql security definer set search_path = public, pg_catalog as $$
declare
  a jsonb; v_period record; v_count integer;
begin
  a := public.finance_actor_core(p_session_id, p_session_secret);
  if coalesce((a ->> 'ok')::boolean, false) is not true then return a; end if;
  if a ->> 'role' <> 'proprietor' then
    return jsonb_build_object('ok', false, 'code', 'FORBIDDEN', 'error', 'Settings is for the Proprietor only, so this change was not saved.');
  end if;
  select * into v_period from public.finance_periods where is_current order by id desc limit 1;
  update public.finance_level_charges set is_on = p_is_on
    where period_id = v_period.id and charge_id = p_charge_id;
  get diagnostics v_count = row_count;
  if v_count = 0 then return jsonb_build_object('ok', false, 'error', 'That fee category is not in this term, so nothing was changed.'); end if;
  return jsonb_build_object('ok', true, 'isOn', p_is_on);
end $$;

create or replace function public.finance_set_grace(
  p_session_id uuid, p_session_secret text, p_pupil_id uuid, p_action text,
  p_category text, p_note text
) returns jsonb language plpgsql security definer set search_path = public, pg_catalog as $$
declare
  a jsonb; v_period record; v_pupil record; v_last record; v_category text;
begin
  a := public.finance_actor_core(p_session_id, p_session_secret);
  if coalesce((a ->> 'ok')::boolean, false) is not true then return a; end if;
  if a ->> 'role' <> 'proprietor' then
    return jsonb_build_object('ok', false, 'code', 'FORBIDDEN', 'error', 'Only the Proprietor can change grace.');
  end if;
  if p_action not in ('activated','removed') then return jsonb_build_object('ok', false, 'error', 'Pick activate or remove.'); end if;
  select * into v_pupil from public.students where id = p_pupil_id and coalesce(archived, false) = false;
  if v_pupil.id is null then return jsonb_build_object('ok', false, 'error', 'That pupil or student was not found.'); end if;
  select * into v_period from public.finance_periods where is_current order by id desc limit 1;
  select g.* into v_last from public.finance_grace_events g
  where g.pupil_id = p_pupil_id
    and (select p.sort from public.finance_periods p where p.id = g.period_id) <= v_period.sort
  order by g.id desc limit 1;
  if p_action = 'activated' and v_last.id is not null and v_last.action = 'activated' then
    return jsonb_build_object('ok', false, 'error', 'Grace is already active for this pupil or student.');
  end if;
  if p_action = 'activated' and coalesce(trim(p_category), '') = '' then
    return jsonb_build_object('ok', false, 'error', 'Pick a grace category.');
  end if;
  if p_action = 'removed' and (v_last.id is null or v_last.action <> 'activated') then
    return jsonb_build_object('ok', false, 'error', 'Grace is not active for this pupil or student.');
  end if;
  v_category := case when p_action = 'activated' then trim(p_category) else coalesce(v_last.category, '') end;
  insert into public.finance_grace_events (pupil_id, period_id, action, category, note, actor, actor_person_id, date)
  values (p_pupil_id, v_period.id, p_action, v_category, coalesce(trim(p_note), ''), 'Proprietor', (a ->> 'person_id')::uuid,
    (now() at time zone 'Africa/Lagos')::date);
  return jsonb_build_object('ok', true);
end $$;

create or replace function public.finance_update_names(
  p_session_id uuid, p_session_secret text, p_temporary_bursar text, p_permanent_bursar text
) returns jsonb language plpgsql security definer set search_path = public, pg_catalog as $$
declare a jsonb;
begin
  a := public.finance_actor_core(p_session_id, p_session_secret);
  if coalesce((a ->> 'ok')::boolean, false) is not true then return a; end if;
  if a ->> 'role' <> 'proprietor' then
    return jsonb_build_object('ok', false, 'code', 'FORBIDDEN', 'error', 'Settings is for the Proprietor only, so this change was not saved.');
  end if;
  insert into public.finance_meta (key, value) values ('name_temporary_bursar', left(trim(coalesce(p_temporary_bursar, '')), 80))
    on conflict (key) do update set value = excluded.value;
  insert into public.finance_meta (key, value) values ('name_permanent_bursar', left(trim(coalesce(p_permanent_bursar, '')), 80))
    on conflict (key) do update set value = excluded.value;
  return jsonb_build_object('ok', true);
end $$;

create or replace function public.finance_set_role(
  p_session_id uuid, p_session_secret text, p_person_id uuid, p_role text
) returns jsonb language plpgsql security definer set search_path = public, pg_catalog as $$
declare a jsonb;
begin
  a := public.finance_actor_core(p_session_id, p_session_secret);
  if coalesce((a ->> 'ok')::boolean, false) is not true then return a; end if;
  if a ->> 'role' <> 'proprietor' then
    return jsonb_build_object('ok', false, 'code', 'FORBIDDEN', 'error', 'Only the Proprietor can assign finance accounts.');
  end if;
  if coalesce(p_role, '') = '' or p_role = 'none' then
    delete from public.finance_roles where person_id = p_person_id;
    return jsonb_build_object('ok', true);
  end if;
  if p_role not in ('proprietor','temporary_bursar','permanent_bursar') then
    return jsonb_build_object('ok', false, 'error', 'Pick a finance role for that account.');
  end if;
  if not exists (select 1 from public.school_people where id = p_person_id and person_status = 'active') then
    return jsonb_build_object('ok', false, 'error', 'That staff account was not found.');
  end if;
  insert into public.finance_roles (person_id, role, assigned_by) values (p_person_id, p_role, (a ->> 'person_id')::uuid)
    on conflict (person_id) do update set role = excluded.role, assigned_by = excluded.assigned_by, assigned_at = now();
  return jsonb_build_object('ok', true);
end $$;

create or replace function public.finance_proceed_to_next_term(
  p_session_id uuid, p_session_secret text, p_from_period_id bigint
) returns jsonb language plpgsql security definer set search_path = public, pg_catalog as $$
declare
  a jsonb; v_period record; v_new_id bigint; v_session text; v_term text; v_sort integer;
  v_carried_total bigint := 0; v_carried_count integer := 0;
begin
  a := public.finance_actor_core(p_session_id, p_session_secret);
  if coalesce((a ->> 'ok')::boolean, false) is not true then return a; end if;
  if a ->> 'role' <> 'proprietor' then
    return jsonb_build_object('ok', false, 'code', 'FORBIDDEN', 'error', 'Settings is for the Proprietor only, so this change was not saved.');
  end if;
  select * into v_period from public.finance_periods where is_current order by id desc limit 1;
  if v_period.id is null then return jsonb_build_object('ok', false, 'error', 'No current term is set up yet.'); end if;
  if p_from_period_id is distinct from v_period.id then
    return jsonb_build_object('ok', false, 'error', 'The current term is already ' || v_period.session || ' ' || v_period.term || ', so nothing was changed.');
  end if;
  if v_period.term = '1st Term' then v_session := v_period.session; v_term := '2nd Term';
  elsif v_period.term = '2nd Term' then v_session := v_period.session; v_term := '3rd Term';
  else
    v_session := (coalesce(nullif(split_part(v_period.session, '/', 1), '')::integer, 2026) + 1)::text || '/' ||
                 (coalesce(nullif(split_part(v_period.session, '/', 1), '')::integer, 2026) + 2)::text;
    v_term := '1st Term';
  end if;
  v_sort := v_period.sort + 1;

  insert into public.finance_periods (session, term, sort, is_current) values (v_session, v_term, v_sort, true)
    returning id into v_new_id;
  update public.finance_periods set is_current = false where id = v_period.id;

  insert into public.finance_level_charges (period_id, level, charge_id, amount, is_on)
  select v_new_id, l.level, l.charge_id, l.amount, l.is_on
  from public.finance_level_charges l where l.period_id = v_period.id;

  -- Unpaid = previous balance carried in + this term's On charges at the pupil's
  -- level - net payments this term. Grace pupils carry nothing.
  insert into public.finance_carryovers (period_id, pupil_id, amount)
  select v_new_id, t.pupil_id, t.unpaid from (
    select s.id as pupil_id,
      coalesce((select c.amount from public.finance_carryovers c where c.period_id = v_period.id and c.pupil_id = s.id), 0)
      + coalesce((select sum(l.amount) from public.finance_level_charges l where l.period_id = v_period.id
                  and l.level = public.finance_level_of(s.class_key) and l.is_on), 0)
      - coalesce((select sum(p.amount - coalesce((select sum(r.amount) from public.finance_reversals r where r.payment_id = p.id), 0))
                  from public.finance_payments p where p.pupil_id = s.id and p.period_id = v_period.id), 0) as unpaid
    from public.students s
    where coalesce(s.archived, false) = false
      and public.finance_class_label(s.class_key) is not null
      and coalesce((
        select g.action from public.finance_grace_events g
        join public.finance_periods gp on gp.id = g.period_id
        where g.pupil_id = s.id and gp.sort <= v_period.sort
        order by g.id desc limit 1
      ), '') <> 'activated'
  ) t where t.unpaid > 0;

  select coalesce(sum(amount), 0), count(*) into v_carried_total, v_carried_count
    from public.finance_carryovers where period_id = v_new_id;

  return jsonb_build_object('ok', true, 'periodId', v_new_id, 'session', v_session, 'term', v_term,
    'carriedTotal', v_carried_total, 'pupilsCarrying', v_carried_count);
end $$;

-- Seed: 2026/2027 2nd Term, five categories at ₦0 (all On, amounts unset).
insert into public.finance_periods (session, term, sort, is_current)
select '2026/2027', '2nd Term', 1, true
where not exists (select 1 from public.finance_periods);

do $$
declare v_period bigint; v_name text; v_id bigint; v_sort integer := 0; v_level text;
begin
  if not exists (select 1 from public.finance_charges) then
    foreach v_name in array array['School Fees','Exam Fee','Card Fee','Inter-House Sports','Others'] loop
      insert into public.finance_charges (name, sort) values (v_name, v_sort) returning id into v_id;
      v_sort := v_sort + 1;
    end loop;
  end if;
  select id into v_period from public.finance_periods where is_current order by id desc limit 1;
  for v_id in select id from public.finance_charges loop
    foreach v_level in array array['Early Childhood','Primary','Junior Secondary','Senior Secondary'] loop
      insert into public.finance_level_charges (period_id, level, charge_id, amount, is_on)
      select v_period, v_level, v_id, 0, true
      where not exists (select 1 from public.finance_level_charges l where l.period_id = v_period and l.level = v_level and l.charge_id = v_id);
    end loop;
  end loop;
end $$;

revoke all on function public.finance_actor(uuid, text) from public, authenticated;
revoke all on function public.finance_state(uuid, text) from public, authenticated;
revoke all on function public.finance_record_payment(uuid, text, uuid, jsonb, date, text, text) from public, authenticated;
revoke all on function public.finance_record_reversal(uuid, text, bigint, bigint, date, text, text, text) from public, authenticated;
revoke all on function public.finance_record_money_out(uuid, text, date, text, text, bigint) from public, authenticated;
revoke all on function public.finance_update_level_charges(uuid, text, jsonb) from public, authenticated;
revoke all on function public.finance_add_fee_category(uuid, text, text) from public, authenticated;
revoke all on function public.finance_set_category_on(uuid, text, bigint, boolean) from public, authenticated;
revoke all on function public.finance_set_grace(uuid, text, uuid, text, text, text) from public, authenticated;
revoke all on function public.finance_update_names(uuid, text, text, text) from public, authenticated;
revoke all on function public.finance_set_role(uuid, text, uuid, text) from public, authenticated;
revoke all on function public.finance_proceed_to_next_term(uuid, text, bigint) from public, authenticated;

grant execute on function public.finance_actor(uuid, text) to anon;
grant execute on function public.finance_state(uuid, text) to anon;
grant execute on function public.finance_record_payment(uuid, text, uuid, jsonb, date, text, text) to anon;
grant execute on function public.finance_record_reversal(uuid, text, bigint, bigint, date, text, text, text) to anon;
grant execute on function public.finance_record_money_out(uuid, text, date, text, text, bigint) to anon;
grant execute on function public.finance_update_level_charges(uuid, text, jsonb) to anon;
grant execute on function public.finance_add_fee_category(uuid, text, text) to anon;
grant execute on function public.finance_set_category_on(uuid, text, bigint, boolean) to anon;
grant execute on function public.finance_set_grace(uuid, text, uuid, text, text, text) to anon;
grant execute on function public.finance_update_names(uuid, text, text, text) to anon;
grant execute on function public.finance_set_role(uuid, text, uuid, text) to anon;
grant execute on function public.finance_proceed_to_next_term(uuid, text, bigint) to anon;
