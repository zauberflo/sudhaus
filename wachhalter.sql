-- Sudhaus – Wachhalter: einmal im Supabase SQL Editor ausführen.
-- Erlaubt dem GitHub-Workflow eine echte Datenbank-Anfrage, ohne Rezepte oder Sude freizugeben.
create table if not exists public.wachhalter (
  id int primary key check (id = 1),
  zuletzt timestamptz not null default now()
);
alter table public.wachhalter enable row level security;
revoke all on public.wachhalter from anon, authenticated;

create or replace function public.wachhalten() returns timestamptz
language sql security definer set search_path = '' as $$
  insert into public.wachhalter (id, zuletzt) values (1, now())
  on conflict (id) do update set zuletzt = now()
  returning zuletzt;
$$;
revoke all on function public.wachhalten() from public;
grant execute on function public.wachhalten() to anon;
notify pgrst, 'reload schema';
