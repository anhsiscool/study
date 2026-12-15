-- Run this entire script in Supabase Dashboard → SQL Editor → New query.
create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text not null check (char_length(trim(display_name)) between 2 and 20),
  is_guest boolean not null default false,
  created_at timestamptz not null default now()
);
create unique index if not exists profiles_display_name_lower_unique
  on public.profiles (lower(display_name));

create table if not exists public.study_sessions (
  id bigint generated always as identity primary key,
  user_id uuid not null references public.profiles(id) on delete cascade,
  duration_minutes integer not null check (duration_minutes between 1 and 1440),
  entry_method text not null check (entry_method in ('manual','stopwatch')),
  created_at timestamptz not null default now()
);
create index if not exists study_sessions_created_at_idx on public.study_sessions(created_at desc);
create index if not exists study_sessions_user_created_idx on public.study_sessions(user_id,created_at desc);

alter table public.profiles enable row level security;
alter table public.study_sessions enable row level security;

drop policy if exists "League members can view profiles" on public.profiles;
create policy "League members can view profiles" on public.profiles
  for select to authenticated using (true);
drop policy if exists "Users can create their own profile" on public.profiles;
create policy "Users can create their own profile" on public.profiles
  for insert to authenticated with check (auth.uid() = id);
drop policy if exists "Users can update their own profile" on public.profiles;
create policy "Users can update their own profile" on public.profiles
  for update to authenticated using (auth.uid() = id) with check (auth.uid() = id);

drop policy if exists "League members can view study sessions" on public.study_sessions;
create policy "League members can view study sessions" on public.study_sessions
  for select to authenticated using (true);
drop policy if exists "Users can add their own study sessions" on public.study_sessions;
create policy "Users can add their own study sessions" on public.study_sessions
  for insert to authenticated with check (auth.uid() = user_id);
drop policy if exists "Users can delete their own study sessions" on public.study_sessions;
create policy "Users can delete their own study sessions" on public.study_sessions
  for delete to authenticated using (auth.uid() = user_id);

-- Enable anonymous sign-ins in Authentication → Sign In / Providers → Anonymous Sign-Ins.
-- Consider enabling email confirmation before inviting friends.
