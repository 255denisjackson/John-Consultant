-- John Loan Consultant: database setup (already applied to project zjbeullwxiphfhxoezoa)
create extension if not exists pgcrypto;
create table if not exists public.vehicles (id uuid primary key default gen_random_uuid(), name text not null, price bigint default 0, body_type text default 'Sedan', color text default '#c0c6cc', details text, photos text[] default '{}', created_at timestamptz default now());
create table if not exists public.leads (id uuid primary key default gen_random_uuid(), name text, phone text, nida text, loan_type text, car text, registration text, area text, amount bigint, photo_url text, created_at timestamptz default now());
create table if not exists public.owners (email text primary key);
alter table public.vehicles enable row level security;
alter table public.leads enable row level security;
alter table public.owners enable row level security;
create or replace function public.is_owner() returns boolean language sql stable security definer set search_path = public as $$ select exists (select 1 from public.owners where lower(email) = lower(coalesce(auth.jwt() ->> 'email',''))); $$;
create policy "public read vehicles" on public.vehicles for select using (true);
create policy "owner manages vehicles" on public.vehicles for all to authenticated using (public.is_owner()) with check (public.is_owner());
create policy "anyone can apply" on public.leads for insert to anon, authenticated with check (true);
create policy "owner reads leads" on public.leads for select to authenticated using (public.is_owner());
create policy "owner deletes leads" on public.leads for delete to authenticated using (public.is_owner());
insert into storage.buckets (id, name, public) values ('vehicle-photos','vehicle-photos',true),('lead-photos','lead-photos',true) on conflict (id) do nothing;
create policy "public read vehicle photos" on storage.objects for select using (bucket_id = 'vehicle-photos');
create policy "owner uploads vehicle photos" on storage.objects for insert to authenticated with check (bucket_id = 'vehicle-photos' and public.is_owner());
create policy "owner deletes vehicle photos" on storage.objects for delete to authenticated using (bucket_id = 'vehicle-photos' and public.is_owner());
create policy "public read lead photos" on storage.objects for select using (bucket_id = 'lead-photos');
create policy "anyone uploads lead photo" on storage.objects for insert to anon, authenticated with check (bucket_id = 'lead-photos');
-- To allow an owner to log in and manage vehicles: create the user in Authentication > Users, then run:
-- insert into public.owners (email) values ('owner@example.com');

-- First-time admin creation (already applied): claim_admin(email, password, setup_code) creates the admin
-- login once, using a one-time setup code stored hashed in public.admin_setup, then locks itself.
