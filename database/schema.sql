-- Esquema do banco do WS Agenda Online (Supabase / PostgreSQL).
-- Execute no SQL Editor do Supabase.
--
-- Cobre as tabelas usadas pela API: responsaveis e atendimentos.
-- A view dashboard_indicadores (usada em GET /atendimentos/dashboard)
-- não está aqui e precisa ser criada à parte.

create extension if not exists "pgcrypto";

-- Responsáveis pelos atendimentos (ex.: Corretora, Colaboradora)
create table if not exists public.responsaveis (
  id         uuid primary key default gen_random_uuid(),
  nome       text not null,
  tipo       text not null,
  created_at timestamptz not null default now()
);

-- Atendimentos (visitas agendadas a clientes)
create table if not exists public.atendimentos (
  id              uuid primary key default gen_random_uuid(),
  nome_cliente    text not null,
  telefone        text not null,
  endereco_visita text not null,
  data            date not null,
  horario         time not null,
  responsavel_id  uuid not null references public.responsaveis (id),
  status          text not null default 'Agendado'
                  check (status in ('Agendado', 'Concluído', 'Cancelado')),
  observacoes     text,
  created_at      timestamptz not null default now(),
  updated_at      timestamptz not null default now()
);

create index if not exists atendimentos_data_horario_idx
  on public.atendimentos (data, horario);

create index if not exists atendimentos_responsavel_id_idx
  on public.atendimentos (responsavel_id);

-- Row Level Security
--
-- Só o backend acessa estas tabelas, usando a chave service_role, que
-- ignora o RLS. O frontend usa a chave anon apenas para o login
-- (Supabase Auth) e não consulta tabelas direto.
--
-- Por isso não há policies: com RLS ligado e nenhuma policy, as roles
-- anon e authenticated não leem nem escrevem nada pela API do Supabase.
-- Se um dia o frontend passar a consultar alguma tabela direto, crie a
-- policy específica para esse caso.
alter table public.responsaveis enable row level security;
alter table public.atendimentos enable row level security;
