-- 23/12/2026 — 2027: entra o Plano de Federações 2027 (pedido e OK da Karina).
-- Parte de uma lista de linhas (tabela de passagem, apagada no fim). O texto do plano não fica neste repositório, que é público.
do $m$
declare r record; f text[]; dif jsonb; d jsonb; velho jsonb; hist jsonb; o jsonb; e jsonb; p jsonb; res jsonb := '[]'; on_ text; el int; an int; pn text; i text; usados text[] := '{}'; resto jsonb; dono jsonb := '{"I":"Agente de IA","K":"Karina Bupp","L":"Leonardo Cavarge","R":"Roberto Lifschitz"}'; c text;
begin
  select data into velho from public.wpf_dashboard_data where section = 'projetos_2027' for update;
  if md5(velho::text) <> '8e0a0ef22c498e06af6d393831309edb' then raise exception 'dados mudaram'; end if;
  dif := '{"nome":"","criterio":"","status":"naoiniciado","startDate":"","endDate":"","finalizadoEm":"","assignees":[],"prioridade":"","dificuldade":"","nossaMao":"","tempo":"","custo":"","proximaAcao":"","bloqueios":[],"dependeDe":"","checklist":[],"objetivo":"","frente":"","objs":[],"frs":[],"tags":{"pessoas":[],"lugares":[],"empresas":[],"associacoes":[]},"subtasks":[],"numero":"","quando":"","repete":"","depende":"","plano":"","contexto":[]}';
  for r in select t from public.tmp_2026_12_23_plano order by n loop
    f := string_to_array(r.t, '|'); c := f[1];
    if c = 'O' then
      on_ := f[2]; el := 0; i := 'p27-leo-' || lower(on_);
      o := dif || jsonb_build_object('id', i, 'numero', on_, 'nome', f[3], 'criterio', f[4], 'quando', f[5], 'plano', 'federacoes', 'projeto', 'Federações');
      hist := jsonb_build_object('id', 'h-' || i, 'tipo', 'edicao', 'autor', 'Claude (a pedido da Karina)', 'texto', 'Criou pelo Plano de Federações 2027 do Leonardo', 'quando', '2026-12-23T16:00:00.000Z');
      select x into d from jsonb_array_elements(velho) x where (on_ = '1' and x->>'nome' like 'USA ENGLAND MARROCOS%') or (on_ = '4' and x->>'nome' like 'Ações WPF nos eventos%');
      if d is not null then
        usados := usados || (d->>'id');
        o := o || jsonb_build_object('id', d->>'id', 'frs', d->'frs', 'historico', (d->'historico') || (hist || jsonb_build_object('id', 'h-leo-' || on_, 'texto', 'Nome: ' || (d->>'nome') || ' → ' || f[3] || ' (Plano de Federações 2027 do Leonardo)')));
      else o := o || jsonb_build_object('historico', jsonb_build_array(hist)); end if;
      res := res || jsonb_build_array(o);
    elsif c = 'C' then
      res := jsonb_insert(res, '{-1,contexto,-1}', jsonb_build_object('nome', f[2], 'situacao', f[3], 'entrada', f[4]), true);
    else
      if c = 'E' then
        el := el + 1; pn := null; an := 0; i := on_ || '.' || chr(64 + el);
        e := jsonb_build_object('nome', f[2], 'criterio', coalesce(f[3],''), 'repete', coalesce(f[4],''), 'depende', coalesce(f[5],''), 'quando', coalesce(f[6],''), 'startDate', '2027-' || substring(f[6] from '\d\d/(\d\d)') || '-' || substring(f[6] from '(\d\d)/\d\d'));
      elsif c = 'P' then
        pn := f[3]; an := 0; i := on_ || '.' || pn; e := jsonb_build_object('nome', f[2]);
      else
        an := an + 1; i := on_ || '.' || coalesce(pn || '.' || an, chr(64 + el) || an);
        e := jsonb_build_object('nome', f[2], 'criterio', coalesce(f[3],''), 'quando', coalesce(f[4],''), 'assignees', jsonb_build_array(dono->>left(c,1)),
          'endDate', case when c ~ '\d{4}' then '2027-' || substr(c,2,2) || '-' || substr(c,4,2) else '' end);
        if c like '%*' then e := e || '{"status":"finalizado","finalizadoEm":"2026-12-22"}'; end if;
      end if;
      e := dif || e || jsonb_build_object('numero', i, 'id', 'p27-leo-' || replace(lower(i), '.', '-'), 'historico', jsonb_build_array(jsonb_build_object('id', 'h-p27-leo-' || replace(lower(i), '.', '-'), 'tipo', 'edicao', 'autor', 'Claude (a pedido da Karina)', 'texto', 'Criou pelo Plano de Federações 2027 do Leonardo', 'quando', '2026-12-23T16:00:00.000Z')));
      res := jsonb_insert(res, case when c = 'E' then '{-1,subtasks,-1}' when c = 'P' or pn is null then '{-1,subtasks,-1,subtasks,-1}' else '{-1,subtasks,-1,subtasks,-1,subtasks,-1}' end::text[], e, true);
    end if;
  end loop;
  select jsonb_agg(x order by k) into resto from jsonb_array_elements(velho) with ordinality t(x, k) where not (x->>'id' = any(usados));
  res := res || resto;
  if md5(res::text) <> '852cb086d3f2778f27ad40501249fb57' then raise exception 'resultado diferente do conferido: % itens, md5 %', jsonb_array_length(res), md5(res::text); end if;
  create table public.bkp_2026_12_23_antes_plano_2027 as select * from public.wpf_dashboard_data where section = 'projetos_2027';
  alter table public.bkp_2026_12_23_antes_plano_2027 enable row level security;
  update public.wpf_dashboard_data set data = res, revision = revision + 1, updated_at = now() where section = 'projetos_2027';
  drop table public.tmp_2026_12_23_plano;
end $m$;
