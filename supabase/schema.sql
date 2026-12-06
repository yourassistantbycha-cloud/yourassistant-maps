-- Jalankan sekali di Supabase: SQL Editor → New query → tempel → Run
-- Tiga tabel data dashboard. Setiap baris hanya bisa dibaca/diubah oleh akun yang membuatnya.
create table if not exists public.clients   (id uuid primary key default gen_random_uuid(), owner uuid not null default auth.uid() references auth.users(id) on delete cascade, data jsonb not null default '{}'::jsonb, created_at timestamptz not null default now());
create table if not exists public.incidents (id uuid primary key default gen_random_uuid(), owner uuid not null default auth.uid() references auth.users(id) on delete cascade, data jsonb not null default '{}'::jsonb, created_at timestamptz not null default now());
create table if not exists public.reports   (id uuid primary key default gen_random_uuid(), owner uuid not null default auth.uid() references auth.users(id) on delete cascade, data jsonb not null default '{}'::jsonb, created_at timestamptz not null default now());

alter table public.clients   enable row level security;
alter table public.incidents enable row level security;
alter table public.reports   enable row level security;

drop policy if exists "pemilik saja" on public.clients;
drop policy if exists "pemilik saja" on public.incidents;
drop policy if exists "pemilik saja" on public.reports;
create policy "pemilik saja" on public.clients   for all to authenticated using (owner = auth.uid()) with check (owner = auth.uid());
create policy "pemilik saja" on public.incidents for all to authenticated using (owner = auth.uid()) with check (owner = auth.uid());
create policy "pemilik saja" on public.reports   for all to authenticated using (owner = auth.uid()) with check (owner = auth.uid());
