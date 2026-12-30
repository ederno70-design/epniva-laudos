-- Tabela para sincronização de lotes de laudos (PC <-> Celular)
create table if not exists public.laudos_lotes (
  id text primary key,
  user_id uuid references auth.users(id) on delete cascade,
  requisicao text not null,
  filename text,
  status text default 'pendente',
  bo text,
  local_exame text,
  cidade_exame text,
  payload jsonb not null,
  updated_at timestamptz default now()
);

alter table public.laudos_lotes enable row level security;

create policy "Usuario acessa apenas seus proprios lotes"
  on public.laudos_lotes
  for all
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);
