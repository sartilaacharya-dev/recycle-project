create table if not exists public.app_visitors (
  id uuid primary key default gen_random_uuid(),
  visitor_id uuid not null unique,
  display_name text not null
    check (char_length(btrim(display_name)) between 1 and 60),
  created_at timestamptz not null default now()
);

alter table public.app_visitors enable row level security;

grant usage on schema public to anon;
revoke all on public.app_visitors from anon, authenticated;

drop policy if exists "Anyone can view app visitor names" on public.app_visitors;
create policy "Anyone can view app visitor names"
  on public.app_visitors
  for select
  to anon
  using (true);

drop policy if exists "Anyone can register an app visitor" on public.app_visitors;
create policy "Anyone can register an app visitor"
  on public.app_visitors
  for insert
  to anon
  with check (true);

grant select (visitor_id, display_name, created_at), insert (visitor_id, display_name)
  on public.app_visitors to anon;
