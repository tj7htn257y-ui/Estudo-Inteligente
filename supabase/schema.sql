-- Estudo Inteligente — suporte Supabase (opcional, desligado por padrão)
-- Rodar no SQL Editor do projeto escolhido. Tabela separada, RLS por usuário.
create table if not exists public.estudo_inteligente_dados (
  user_id uuid primary key references auth.users(id) on delete cascade,
  dados jsonb not null default '{"nome":"","pastas":[],"biblioteca":[],"diasEstudo":[]}'::jsonb,
  atualizado_em timestamptz not null default now()
);
alter table public.estudo_inteligente_dados enable row level security;
drop policy if exists "estudo_select_proprio" on public.estudo_inteligente_dados;
drop policy if exists "estudo_insert_proprio" on public.estudo_inteligente_dados;
drop policy if exists "estudo_update_proprio" on public.estudo_inteligente_dados;
drop policy if exists "estudo_delete_proprio" on public.estudo_inteligente_dados;
create policy "estudo_select_proprio" on public.estudo_inteligente_dados for select using (auth.uid() = user_id);
create policy "estudo_insert_proprio" on public.estudo_inteligente_dados for insert with check (auth.uid() = user_id);
create policy "estudo_update_proprio" on public.estudo_inteligente_dados for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "estudo_delete_proprio" on public.estudo_inteligente_dados for delete using (auth.uid() = user_id);
