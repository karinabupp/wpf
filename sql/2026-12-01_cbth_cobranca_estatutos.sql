-- 2026-12-01 — CBTH: cronograma de cobrança individual de estatuto + 3 últimas atas
-- (pedido no grupo já enviado). Acrescenta 3 subtarefas em "Estatuto atualizado"
-- das 21 federações membro com essa tarefa Não iniciada. Nada existente é alterado
-- (nem datas da tarefa-mãe). Backup antes: bkp_2026_12_01_antes_cbth_cobranca.

create table bkp_2026_12_01_antes_cbth_cobranca as
  select * from wpf_dashboard_data where section = 'projetos__cbth';
alter table bkp_2026_12_01_antes_cbth_cobranca enable row level security;

create or replace function pg_temp.agora() returns text language sql as $$ select to_char(now() at time zone 'utc','YYYY-MM-DD"T"HH24:MI:SS.MS"Z"') $$;

create or replace function pg_temp.sub(pai text, uf text, k int, nome text, d text) returns jsonb language sql volatile as $$
  select jsonb_build_object('id','pj-cbth-cob-'||substr(md5(pai||k),1,10),'nome',nome,
    'tags',jsonb_build_object('lugares',jsonb_build_array(uf),'pessoas','[]'::jsonb,'empresas','[]'::jsonb,'associacoes','[]'::jsonb),
    'frente','','status','naoiniciado','startDate',d,'endDate',d,'criterio','','objetivo','','subtasks','[]'::jsonb,
    'assignees',jsonb_build_array('Isabela Castro'),'bloqueios','[]'::jsonb,'checklist','[]'::jsonb,'dependeDe','',
    'prioridade','','dificuldade','','proximaAcao','','finalizadoEm','',
    'historico',jsonb_build_array(jsonb_build_object('id','h-cob-'||substr(md5(pai||k||'h'),1,10),'tipo','edicao',
      'autor','Claude (a pedido da Karina)','texto','Criou a subtarefa · cronograma de cobrança de estatutos e atas','quando',pg_temp.agora())))
$$;

create or replace function pg_temp.aplica(n jsonb, plano jsonb) returns jsonb language plpgsql volatile as $$
declare fs jsonb := '[]'; k jsonb; p jsonb; uf text;
begin
  if jsonb_typeof(n) <> 'object' then return n; end if;
  for k in select * from jsonb_array_elements(coalesce(n->'subtasks','[]')) loop
    fs := fs || jsonb_build_array(pg_temp.aplica(k, plano));
  end loop;
  if n ? 'subtasks' then n := jsonb_set(n, '{subtasks}', fs); end if;
  p := plano->(n->>'id');
  if p is not null then
    uf := n->'tags'->'lugares'->>0;
    n := jsonb_set(n, '{subtasks}', (n->'subtasks') || jsonb_build_array(
      pg_temp.sub(n->>'id', uf, 1, 'Cobrar estatuto e 3 últimas atas', p->>'a'),
      pg_temp.sub(n->>'id', uf, 2, 'Reforçar cobrança', p->>'b'),
      pg_temp.sub(n->>'id', uf, 3, 'Ligar para cobrar', p->>'c')));
    n := jsonb_set(n, '{historico}', coalesce(n->'historico','[]') || jsonb_build_array(jsonb_build_object(
      'id','h-cob-'||substr(md5(n->>'id'),1,10),'tipo','edicao','autor','Claude (a pedido da Karina)',
      'texto','Cronograma de cobrança: '||to_char((p->>'a')::date,'DD/MM')||' · '||to_char((p->>'b')::date,'DD/MM')||' · '||to_char((p->>'c')::date,'DD/MM'),
      'quando',pg_temp.agora())));
  end if;
  return n;
end $$;

-- Ondas: 1 Norte 02/12 · 2 Nordeste I 03/12 · 3 Nordeste II 04/12 · 4 Centro-Oeste/PR 07/12 · 5 Sudeste/RS 08/12
-- a = 1º contato, b = +3 dias úteis, c = +5 dias úteis (ligação). Prazo final 18/12.
update wpf_dashboard_data p set
  data = (select jsonb_agg(pg_temp.aplica(e, '{
    "pj-cbth-task-1789081981293":{"a":"2026-12-02","b":"2026-12-07","c":"2026-12-14"},
    "pj-cbth-task-1789082051214":{"a":"2026-12-02","b":"2026-12-07","c":"2026-12-14"},
    "pj-cbth-task-1789082140423":{"a":"2026-12-02","b":"2026-12-07","c":"2026-12-14"},
    "pj-cbth-task-1789082182665":{"a":"2026-12-02","b":"2026-12-07","c":"2026-12-14"},
    "pj-cbth-task-1789082218145":{"a":"2026-12-02","b":"2026-12-07","c":"2026-12-14"},
    "pj-cbth-task-1789082465676":{"a":"2026-12-03","b":"2026-12-08","c":"2026-12-15"},
    "pj-cbth-task-1789082506453":{"a":"2026-12-03","b":"2026-12-08","c":"2026-12-15"},
    "pj-cbth-task-1789082533685":{"a":"2026-12-03","b":"2026-12-08","c":"2026-12-15"},
    "pj-cbth-task-1789082580964":{"a":"2026-12-03","b":"2026-12-08","c":"2026-12-15"},
    "pj-cbth-task-1789082613252":{"a":"2026-12-04","b":"2026-12-09","c":"2026-12-16"},
    "pj-cbth-task-1789082646511":{"a":"2026-12-04","b":"2026-12-09","c":"2026-12-16"},
    "pj-cbth-task-1789082678967":{"a":"2026-12-04","b":"2026-12-09","c":"2026-12-16"},
    "pj-cbth-task-1789082715014":{"a":"2026-12-04","b":"2026-12-09","c":"2026-12-16"},
    "pj-cbth-task-1789081765573":{"a":"2026-12-07","b":"2026-12-10","c":"2026-12-17"},
    "pj-cbth-task-1789081803368":{"a":"2026-12-07","b":"2026-12-10","c":"2026-12-17"},
    "pj-cbth-task-1789081838217":{"a":"2026-12-07","b":"2026-12-10","c":"2026-12-17"},
    "pj-cbth-task-1789080002373":{"a":"2026-12-07","b":"2026-12-10","c":"2026-12-17"},
    "pj-cbth-task-1789072463157":{"a":"2026-12-08","b":"2026-12-11","c":"2026-12-18"},
    "pj-cbth-task-1789078838038":{"a":"2026-12-08","b":"2026-12-11","c":"2026-12-18"},
    "pj-cbth-task-1789078792204":{"a":"2026-12-08","b":"2026-12-11","c":"2026-12-18"},
    "pj-cbth-task-1789080007941":{"a":"2026-12-08","b":"2026-12-11","c":"2026-12-18"}
  }'::jsonb) order by o) from jsonb_array_elements(p.data) with ordinality as x(e, o)),
  revision = p.revision + 1, updated_at = now()
where p.section = 'projetos__cbth'
  and p.revision = (select revision from bkp_2026_12_01_antes_cbth_cobranca)
returning revision;
