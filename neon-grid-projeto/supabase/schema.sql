-- Neon Grid: execute no SQL Editor do Supabase.
create table if not exists public.games (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  category text not null default 'Ação',
  platform text not null default 'PC',
  price numeric(10,2) not null default 0,
  old_price numeric(10,2),
  discount integer not null default 0,
  rating numeric(2,1) not null default 5.0,
  image text,
  description text,
  tag text,
  featured boolean not null default false,
  partner boolean not null default false,
  created_at timestamptz not null default now()
);
alter table public.games enable row level security;
drop policy if exists "Public can read games" on public.games;
create policy "Public can read games" on public.games for select using (true);
drop policy if exists "Authenticated admins manage games" on public.games;
create policy "Authenticated admins manage games" on public.games
  for all to authenticated using (true) with check (true);
-- Crie o usuário administrador em Authentication > Users no painel do Supabase.
