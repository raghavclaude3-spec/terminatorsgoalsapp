-- Run this in Supabase: Dashboard > SQL Editor > New query > Run

create table board_data (
  key text primary key,
  value jsonb not null,
  updated_at timestamptz default now()
);

-- Turn on Row Level Security, then allow anyone with the anon
-- key to read/write. This app has no login system (identity is
-- just picking a name), so this keeps it simple. If this board
-- will ever hold anything sensitive, this is the policy to
-- tighten first.
alter table board_data enable row level security;

create policy "public read" on board_data
  for select using (true);

create policy "public insert" on board_data
  for insert with check (true);

create policy "public update" on board_data
  for update using (true);

-- Enables the live cross-device sync in index.html
alter publication supabase_realtime add table board_data;
