-- 01/12/2026 — Relatório do Comitê Feminino dentro da Dash (relatorio-comite.html).
-- Tabela nova: guarda o relatório (linha "base"), as edições das respostas
-- ("ed:...") e os comentários ("cm:..."). Só a equipe com acesso à Dash lê e grava.
-- O conteúdo do relatório fica no banco (não no repositório público).
create table if not exists public.wpf_wc_relatorio (
  chave text primary key,
  valor jsonb not null,
  autor text,
  updated_at timestamptz not null default now()
);
alter table public.wpf_wc_relatorio enable row level security;
drop policy if exists "equipe tudo" on public.wpf_wc_relatorio;
create policy "equipe tudo" on public.wpf_wc_relatorio for all to authenticated
  using ((select wpf_tem_acesso())) with check ((select wpf_tem_acesso()));
revoke all on public.wpf_wc_relatorio from anon;
