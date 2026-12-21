-- Run this in Supabase SQL Editor for REAL Manager enforcement on nalmh24.idris28@gmail.com
create table if not exists public.app_state (
  id text primary key,
  owner_email text not null,
  payload jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.app_state enable row level security;

-- Anyone can read the dashboard state (or remove this policy to make it private)
create policy "viewer_read_app_state"
on public.app_state
for select
using (true);

-- Only nalmh24.idris28@gmail.com can insert, update, or delete
create policy "manager_write_app_state"
on public.app_state
for all
using (auth.jwt() ->> 'email' = 'nalmh24.idris28@gmail.com')
with check (auth.jwt() ->> 'email' = 'nalmh24.idris28@gmail.com');
