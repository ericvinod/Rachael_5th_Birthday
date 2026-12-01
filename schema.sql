-- Safe to run any number of times. Creates EMPTY tables (no entries), policies and access grants.
create table if not exists gifts_bought (
  gift_id text primary key,
  buyer_name text,
  bought_at timestamptz not null default now()
);
create table if not exists wishes (
  id bigint generated always as identity primary key,
  name text not null,
  message text not null,
  emoji text,
  created_at timestamptz not null default now()
);
alter table gifts_bought enable row level security;
alter table wishes enable row level security;

drop policy if exists "read bought" on gifts_bought;
drop policy if exists "insert bought" on gifts_bought;
drop policy if exists "read wishes" on wishes;
drop policy if exists "insert wishes" on wishes;
create policy "read bought" on gifts_bought for select using (true);
create policy "insert bought" on gifts_bought for insert with check (true);
create policy "read wishes" on wishes for select using (true);
create policy "insert wishes" on wishes for insert with check (true);

-- Newer projects do not give the API roles table access automatically:
grant usage on schema public to anon;
grant select, insert on public.gifts_bought to anon;
grant select, insert on public.wishes to anon;
