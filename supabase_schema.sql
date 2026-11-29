-- Run this in Supabase SQL Editor (Database → SQL Editor → New query)
-- Or paste into: https://app.supabase.com/dashboard/project/<your-project>/sql

-- ──────────────────────────────────────────────
-- 1. cadets table
-- ──────────────────────────────────────────────
create table if not exists public.cadets (
  id            bigint generated always as identity primary key,
  name          text not null,
  cadet_no      text not null unique,
  password_hash text not null,
  roll_sec      text default '',
  batch         text default '',
  rank          text default 'Cadet',
  shift         text default 'EV',
  nationality   text default 'Bangladeshi',
  sex           text default 'Male',
  photo_url     text default '',
  attendance    jsonb default '[]',
  created_at    timestamptz default now(),
  last_updated  timestamptz default now()
);

alter table public.cadets enable row level security;

create policy "allow all anon access on cadets"
  on public.cadets for all
  to anon, authenticated
  using (true) with check (true);

-- ──────────────────────────────────────────────
-- 2. notices table
-- ──────────────────────────────────────────────

-- ──────────────────────────────────────────────
-- 3. RBAC: add is_admin to cadets
-- ──────────────────────────────────────────────
alter table public.cadets add column if not exists is_admin boolean default false;

-- ──────────────────────────────────────────────
-- 4. notices table
-- ──────────────────────────────────────────────
create table if not exists public.notices (
  id         bigint generated always as identity primary key,
  title      text not null,
  content    text not null,
  type       text default 'info',
  image_url  text default '',
  created_at timestamptz default now()
);

alter table public.notices enable row level security;

create policy "allow all anon access on notices"
  on public.notices for all
  to anon, authenticated
  using (true) with check (true);
