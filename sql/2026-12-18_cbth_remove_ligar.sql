-- 18/12/2026 — CBTH: remove "Ligar para cobrar" e ajusta datas de finalização (pedido da Isabela)
-- Em cada "Estatuto atualizado" com subtarefas:
--   * remove subtarefas "Ligar para cobrar";
--   * "Reforçar cobrança" vencido (antes de 18/12) -> endDate 21/12 (startDate mantido);
--   * endDate da tarefa = maior endDate das subtarefas restantes (startDate mantido).
create table bkp_2026_12_18_antes_cbth_sem_ligar as select * from wpf_dashboard_data where section = 'projetos__cbth';
alter table bkp_2026_12_18_antes_cbth_sem_ligar enable row level security;

create or replace function pg_temp.aj(j jsonb) returns jsonb language plpgsql as $$
declare r jsonb; k text; v jsonb; subs jsonb; mx text;
begin
  if jsonb_typeof(j) = 'array' then
    select coalesce(jsonb_agg(pg_temp.aj(e) order by o), '[]'::jsonb) into r from jsonb_array_elements(j) with ordinality t(e, o);
    return r;
  elsif jsonb_typeof(j) = 'object' then
    r := '{}'::jsonb;
    for k, v in select * from jsonb_each(j) loop r := r || jsonb_build_object(k, pg_temp.aj(v)); end loop;
    if r->>'nome' ilike 'estatuto atualizado%' and jsonb_typeof(r->'subtasks') = 'array' and jsonb_array_length(r->'subtasks') > 0 then
      select coalesce(jsonb_agg(case when s->>'nome' ilike 'reforçar%' and s->>'endDate' < '2026-12-18'
                                     then jsonb_set(s, '{endDate}', '"2026-12-21"') else s end order by o), '[]'::jsonb) into subs
      from jsonb_array_elements(r->'subtasks') with ordinality t(s, o)
      where s->>'nome' not ilike 'ligar para cobrar%';
      select max(s->>'endDate') into mx from jsonb_array_elements(subs) s;
      r := jsonb_set(r, '{subtasks}', subs);
      if mx is not null then r := jsonb_set(r, '{endDate}', to_jsonb(mx)); end if;
    end if;
    return r;
  else
    return j;
  end if;
end $$;

update wpf_dashboard_data p set data = pg_temp.aj(p.data), revision = p.revision + 1, updated_at = now()
where p.section = 'projetos__cbth' and p.revision = (select revision from bkp_2026_12_18_antes_cbth_sem_ligar)
returning revision;
