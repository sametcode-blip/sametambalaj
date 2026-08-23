
-- SAMET AMBALAJ V4 CLOUD
-- Supabase SQL Editor içinde bir kez çalıştırın.

create table if not exists public.app_state (
  id text primary key,
  payload jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.app_state enable row level security;

drop policy if exists "samet_app_read" on public.app_state;
drop policy if exists "samet_app_insert" on public.app_state;
drop policy if exists "samet_app_update" on public.app_state;

-- PROTOTİP POLİTİKALARI:
-- Bu politikalar anon anahtarı olan uygulamanın tek ortak kaydı okumasına/yazmasına izin verir.
-- Canlı üretim kullanımı öncesinde Supabase Auth tabanlı daha sıkı RLS önerilir.
create policy "samet_app_read"
on public.app_state for select
to anon
using (id = 'main');

create policy "samet_app_insert"
on public.app_state for insert
to anon
with check (id = 'main');

create policy "samet_app_update"
on public.app_state for update
to anon
using (id = 'main')
with check (id = 'main');

insert into public.app_state (id,payload)
values ('main','{}'::jsonb)
on conflict (id) do nothing;
