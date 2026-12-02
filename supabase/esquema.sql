-- Tabla donde cada cuenta guarda su libreta (un documento JSON por persona).
-- Pegar completo en Supabase → SQL Editor → Run.

create table if not exists public.libretas (
  user_id     uuid primary key references auth.users (id) on delete cascade,
  datos       jsonb not null,
  version     integer not null default 1,
  actualizado timestamptz not null default now()
);

-- Cada cuenta solo puede ver y cambiar su propia libreta.
alter table public.libretas enable row level security;

drop policy if exists "ver la propia" on public.libretas;
drop policy if exists "crear la propia" on public.libretas;
drop policy if exists "cambiar la propia" on public.libretas;
drop policy if exists "borrar la propia" on public.libretas;

create policy "ver la propia" on public.libretas
  for select to authenticated using ((select auth.uid()) = user_id);
create policy "crear la propia" on public.libretas
  for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "cambiar la propia" on public.libretas
  for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "borrar la propia" on public.libretas
  for delete to authenticated using ((select auth.uid()) = user_id);

grant select, insert, update, delete on public.libretas to authenticated;
revoke all on public.libretas from anon;
