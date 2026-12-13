-- Extends the AutoCare vehicle ledger with private expenses and odometer history.
create table if not exists public.vehicle_expenses (
  id uuid primary key default gen_random_uuid(),
  vehicle_id uuid not null references public.vehicles(id) on delete cascade,
  service_record_id uuid references public.service_records(id) on delete cascade,
  title text not null,
  category text not null default 'Outros',
  expense_date date not null default current_date,
  amount numeric(12,2) not null default 0 check (amount >= 0),
  odometer integer check (odometer is null or odometer >= 0),
  liters numeric(10,3) check (liters is null or liters >= 0),
  full_tank boolean not null default false,
  notes text not null default '',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists vehicle_expenses_vehicle_date_idx
  on public.vehicle_expenses(vehicle_id, expense_date desc);
create index if not exists vehicle_expenses_service_record_idx
  on public.vehicle_expenses(service_record_id) where service_record_id is not null;

create table if not exists public.odometer_logs (
  id uuid primary key default gen_random_uuid(),
  vehicle_id uuid not null references public.vehicles(id) on delete cascade,
  reading_date date not null default current_date,
  odometer integer not null check (odometer >= 0),
  notes text not null default '',
  created_at timestamptz not null default now()
);

create index if not exists odometer_logs_vehicle_date_idx
  on public.odometer_logs(vehicle_id, reading_date, odometer);

alter table public.vehicle_expenses enable row level security;
alter table public.odometer_logs enable row level security;

grant select, insert, update, delete on public.vehicle_expenses to authenticated;
grant select, insert, update, delete on public.odometer_logs to authenticated;

drop policy if exists "Owners manage vehicle expenses" on public.vehicle_expenses;
create policy "Owners manage vehicle expenses" on public.vehicle_expenses
  for all to authenticated
  using (exists (
    select 1 from public.vehicles v
    where v.id = vehicle_expenses.vehicle_id and v.user_id = (select auth.uid())
  ))
  with check (exists (
    select 1 from public.vehicles v
    where v.id = vehicle_expenses.vehicle_id and v.user_id = (select auth.uid())
  ));

drop policy if exists "Owners manage vehicle odometer logs" on public.odometer_logs;
create policy "Owners manage vehicle odometer logs" on public.odometer_logs
  for all to authenticated
  using (exists (
    select 1 from public.vehicles v
    where v.id = odometer_logs.vehicle_id and v.user_id = (select auth.uid())
  ))
  with check (exists (
    select 1 from public.vehicles v
    where v.id = odometer_logs.vehicle_id and v.user_id = (select auth.uid())
  ));
