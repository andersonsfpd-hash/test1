-- SAGW production database starter schema.
-- Run in the Supabase SQL Editor after creating your project.
-- Do not enable public write access. Configure staff roles and RLS before launch.

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text not null,
  role text not null default 'member' check (role in ('member','command','admin')),
  created_at timestamptz not null default now()
);

create table if not exists public.roster (
  id uuid primary key default gen_random_uuid(),
  full_name text not null,
  rank text,
  callsign text,
  division text,
  status text default 'Active',
  bio text,
  photo_path text,
  created_at timestamptz not null default now()
);

create table if not exists public.announcements (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  body text not null,
  display_date text,
  pinned boolean not null default false,
  created_at timestamptz not null default now()
);

create table if not exists public.documents (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  category text,
  description text,
  storage_path text,
  external_url text,
  created_at timestamptz not null default now()
);

create table if not exists public.events (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  event_date date,
  event_time text,
  location text,
  description text,
  created_at timestamptz not null default now()
);

create table if not exists public.gallery (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  storage_path text not null,
  created_at timestamptz not null default now()
);

alter table public.profiles enable row level security;
alter table public.roster enable row level security;
alter table public.announcements enable row level security;
alter table public.documents enable row level security;
alter table public.events enable row level security;
alter table public.gallery enable row level security;

-- Read-only public policies. Add carefully scoped staff write policies only
-- after defining and verifying your role-management process.
create policy "Public can read roster" on public.roster for select using (true);
create policy "Public can read announcements" on public.announcements for select using (true);
create policy "Public can read documents" on public.documents for select using (true);
create policy "Public can read events" on public.events for select using (true);
create policy "Public can read gallery" on public.gallery for select using (true);

-- Storage: create private or public buckets deliberately in Supabase Storage.
-- For personnel photos/documents, consider private buckets and signed URLs.
