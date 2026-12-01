-- John Loan Consultant: run once in Supabase > SQL Editor > New query
create extension if not exists pgcrypto;

create table if not exists public.vehicles (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  price bigint default 0,
  body_type text default 'Sedan',
  color text default '#c0c6cc',
  details text,
  photos text[] default '{}',
  created_at timestamptz default now()
);
create table if not exists public.leads (
  id uuid primary key default gen_random_uuid(),
  name text, phone text, nida text, loan_type text, car text,
  registration text, area text, amount bigint, photo_url text,
  created_at timestamptz default now()
);

alter table public.vehicles enable row level security;
alter table public.leads enable row level security;

create policy "public read vehicles" on public.vehicles for select using (true);
create policy "owner manages vehicles" on public.vehicles for all to authenticated using (true) with check (true);
create policy "anyone can apply" on public.leads for insert to anon, authenticated with check (true);
create policy "owner reads leads" on public.leads for select to authenticated using (true);
create policy "owner deletes leads" on public.leads for delete to authenticated using (true);

insert into storage.buckets (id, name, public) values
  ('vehicle-photos','vehicle-photos',true),
  ('lead-photos','lead-photos',true)
on conflict (id) do nothing;

create policy "public read vehicle photos" on storage.objects for select using (bucket_id = 'vehicle-photos');
create policy "owner uploads vehicle photos" on storage.objects for insert to authenticated with check (bucket_id = 'vehicle-photos');
create policy "owner deletes vehicle photos" on storage.objects for delete to authenticated using (bucket_id = 'vehicle-photos');
create policy "public read lead photos" on storage.objects for select using (bucket_id = 'lead-photos');
create policy "anyone uploads lead photo" on storage.objects for insert to anon, authenticated with check (bucket_id = 'lead-photos');
