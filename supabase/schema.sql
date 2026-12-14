-- Arrival Hub tables. Paste into the Supabase SQL editor on a new project.
-- The running app uses its own database and sign-in; this file is the shape of the data.

create table if not exists profiles (
  user_id      text primary key,
  display_name text not null,
  home_suburb  text not null default '',
  updated_at   timestamptz not null default now()
);

create table if not exists listings (
  id          text primary key,
  user_id     text not null,
  category    text not null check (category in ('housing', 'classifieds', 'jobs')),
  tag         text not null default '',
  title       text not null,
  description text not null,
  price       integer,
  price_unit  text not null default 'total' check (price_unit in ('week', 'hour', 'total')),
  suburb      text not null,
  contact     text not null,
  sample      boolean not null default false,
  created_at  timestamptz not null default now()
);

create index if not exists listings_category_created_idx
  on listings (category, created_at desc);

create index if not exists listings_user_idx
  on listings (user_id);
