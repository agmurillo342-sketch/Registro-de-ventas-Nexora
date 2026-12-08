-- NEXORA · Base de datos privada de ventas
-- 1) Crea primero el usuario propietario en Supabase Authentication > Users.
-- 2) Sustituye UUID_DEL_PROPIETARIO por el UUID real del usuario y ejecuta este SQL.
create extension if not exists pgcrypto;

create table if not exists public.owner_access (
  user_id uuid primary key references auth.users(id) on delete cascade,
  created_at timestamptz not null default now()
);
alter table public.owner_access enable row level security;
drop policy if exists "owner can verify own access" on public.owner_access;
create policy "owner can verify own access" on public.owner_access
  for select to authenticated using (user_id = auth.uid());

insert into public.owner_access(user_id) values ('UUID_DEL_PROPIETARIO')
on conflict (user_id) do nothing;

create table if not exists public.sales (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade default auth.uid(),
  category text not null check (category in ('micas','personalizadas','rudo')),
  product_name text not null check (char_length(product_name) between 1 and 100),
  sale_date date not null default current_date,
  quantity integer not null check (quantity > 0),
  unit_cost numeric(12,2) not null check (unit_cost >= 0),
  unit_price numeric(12,2) not null check (unit_price >= 0),
  extra_cost numeric(12,2) not null default 0 check (extra_cost >= 0),
  notes text not null default '',
  created_at timestamptz not null default now()
);
create index if not exists sales_owner_date_idx on public.sales(owner_id, sale_date desc);
alter table public.sales enable row level security;
drop policy if exists "owner manages own sales" on public.sales;
create policy "owner manages own sales" on public.sales for all to authenticated
  using (exists(select 1 from public.owner_access a where a.user_id = auth.uid()) and owner_id = auth.uid())
  with check (exists(select 1 from public.owner_access a where a.user_id = auth.uid()) and owner_id = auth.uid());

create table if not exists public.expenses (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade default auth.uid(),
  title text not null check (char_length(title) between 1 and 100),
  expense_date date not null default current_date,
  amount numeric(12,2) not null check (amount > 0),
  notes text not null default '',
  created_at timestamptz not null default now()
);
create index if not exists expenses_owner_date_idx on public.expenses(owner_id, expense_date desc);
alter table public.expenses enable row level security;
drop policy if exists "owner manages own expenses" on public.expenses;
create policy "owner manages own expenses" on public.expenses for all to authenticated
  using (exists(select 1 from public.owner_access a where a.user_id = auth.uid()) and owner_id = auth.uid())
  with check (exists(select 1 from public.owner_access a where a.user_id = auth.uid()) and owner_id = auth.uid());

-- No habilites el registro público de usuarios en Supabase.
-- El frontend no contiene service_role ni credenciales privadas.