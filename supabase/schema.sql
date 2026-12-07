-- ScreenVault Supabase schema
-- Run this whole file in Supabase Dashboard > SQL Editor.
create table if not exists public.watch_items (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  media_type text not null check (media_type in ('tv','movie')),
  tmdb_id bigint not null,
  title text not null,
  poster_path text,
  overview text,
  status text not null default 'plan' check (status in ('plan','watching','watched')),
  season_number integer not null default 0,
  episode_number integer not null default 0,
  rating numeric(3,1),
  notes text,
  updated_at timestamptz not null default now(),
  unique(user_id, media_type, tmdb_id)
);
create index if not exists watch_items_user_status_idx on public.watch_items(user_id,status);

create table if not exists public.story_events (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  tmdb_id bigint not null,
  season_number integer not null default 1,
  episode_number integer not null default 1,
  event_type text not null check (event_type in ('identity','power','relationship','alliance','reveal')),
  character_name text,
  title text not null,
  details text,
  created_at timestamptz not null default now()
);
create index if not exists story_events_user_media_idx on public.story_events(user_id,tmdb_id,season_number,episode_number);

alter table public.watch_items enable row level security;
alter table public.story_events enable row level security;

drop policy if exists "users manage own watch items" on public.watch_items;
create policy "users manage own watch items" on public.watch_items
for all to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);

drop policy if exists "users manage own story events" on public.story_events;
create policy "users manage own story events" on public.story_events
for all to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);

grant select, insert, update, delete on public.watch_items to authenticated;
grant select, insert, update, delete on public.story_events to authenticated;
