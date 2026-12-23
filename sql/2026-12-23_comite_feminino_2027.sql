-- 23/12/2026 — 2027: entra o projeto Comitê Feminino (pedido e OK da Karina).
do $m$
declare l text; f text[]; c text; dif jsonb; velho jsonb; base jsonb; rx jsonb; o jsonb; e jsonb; res jsonb := '[]'; novo jsonb; h jsonb; on_ text; el int; an int; pn text; i text; m text[];
  dono jsonb := '{"I":"Agente de IA","K":"Karina Bupp","S":"Isabela Castro","R":"Roberto Lifschitz"}';
  sub jsonb := '{"2":"Grupos Femininos","3":"Board Members","4":"Reps de Federações"}';
begin
  select data into velho from public.wpf_dashboard_data where section = 'projetos_2027' for update;
  if md5(velho::text) <> '852cb086d3f2778f27ad40501249fb57' then raise exception 'dados mudaram'; end if;
  select x into base from jsonb_array_elements(velho) x where x->>'nome' like 'Estruturação Comitê%';
  h := '{"tipo":"edicao","autor":"Claude (a pedido da Karina)","quando":"2026-12-23T20:30:00.000Z"}';
  dif := '{"nome":"","criterio":"","status":"naoiniciado","startDate":"","endDate":"","finalizadoEm":"","assignees":[],"prioridade":"","dificuldade":"","nossaMao":"","tempo":"","custo":"","proximaAcao":"","bloqueios":[],"dependeDe":"","checklist":[],"objetivo":"","frente":"","objs":[],"frs":[],"tags":{"pessoas":[],"lugares":[],"empresas":[],"associacoes":[]},"subtasks":[],"numero":"","quando":"","repete":"","depende":"","plano":"","contexto":[]}';
  foreach l in array string_to_array($q$(texto do plano: fora deste repositório, que é público)$q$, chr(10)) loop
    f := string_to_array(l, '|'); c := f[1];
    if c = 'O' then
      on_ := f[2]; el := 0;
      if on_ = '1' then rx := base; else select x into rx from jsonb_array_elements(base->'subtasks') x where trim(x->>'nome') = sub->>on_; end if;
      o := dif || jsonb_build_object('id', rx->>'id', 'numero', on_, 'nome', f[3], 'criterio', f[4], 'quando', f[5], 'plano', 'comite', 'projeto', 'Comitê Feminino',
        'resultado', jsonb_build_object('t', f[6], 'v', 0, 'de', f[7]::int, 'f', 'este plano', 'conta', f[8], 'principal', on_ = '2'),
        'historico', (rx->'historico') || (h || jsonb_build_object('id', 'h-cf-' || on_, 'texto', 'Nome: ' || trim(rx->>'nome') || ' → ' || f[3] || ' (plano do Comitê Feminino)')),
        'prioridade', base->'prioridade', 'dificuldade', base->'dificuldade', 'nossaMao', base->'nossaMao', 'tempo', base->'tempo', 'frs', base->'frs');
      res := res || jsonb_build_array(o);
    elsif c = 'C' then
      res := jsonb_insert(res, '{-1,contexto,-1}', jsonb_build_object('nome', f[2], 'situacao', f[3], 'entrada', f[4]), true);
    else
      if c = 'E' then
        el := el + 1; pn := null; an := 0; i := on_ || '.' || chr(64 + el); m := regexp_match(f[6], '(\d\d)/(\d\d)');
        e := jsonb_build_object('nome', f[2], 'criterio', f[3], 'repete', f[4], 'depende', f[5], 'quando', f[6], 'startDate', '2027-' || m[2] || '-' || m[1]);
      elsif c = 'P' then pn := f[3]; an := 0; i := on_ || '.' || pn; e := jsonb_build_object('nome', f[2]);
      else
        an := an + 1; i := on_ || '.' || coalesce(pn || '.' || an, chr(64 + el) || an); m := regexp_match(c, '(\d\d)(\d\d)');
        e := jsonb_build_object('nome', f[2], 'criterio', f[3], 'quando', coalesce(f[4], ''), 'assignees', jsonb_build_array(dono->>left(c, 1)),
          'endDate', case when m is null then '' else '2027-' || m[1] || '-' || m[2] end,
          'status', case when c like '%*' then 'finalizado' when c like '%~%' then 'andamento' else 'naoiniciado' end,
          'finalizadoEm', case when c = 'I*' then '2026-12-23' else '' end);
      end if;
      e := dif || e || jsonb_build_object('numero', i, 'id', 'p27-cf-' || replace(lower(i), '.', '-'), 'historico', jsonb_build_array(h || jsonb_build_object('id', 'h-p27-cf-' || replace(lower(i), '.', '-'), 'texto', 'Criou pelo plano do Comitê Feminino')));
      res := jsonb_insert(res, case when c = 'E' then '{-1,subtasks,-1}' when c = 'P' or pn is null then '{-1,subtasks,-1,subtasks,-1}' else '{-1,subtasks,-1,subtasks,-1,subtasks,-1}' end::text[], e, true);
    end if;
  end loop;
  select jsonb_agg(x order by k) filter (where coalesce(x->>'plano', '') <> '') || res || jsonb_agg(x order by k) filter (where coalesce(x->>'plano', '') = '' and x->>'id' <> base->>'id') into novo from jsonb_array_elements(velho) with ordinality t(x, k);
  if md5(novo::text) <> '22085636fc18a22910d6e307aad78472' then raise exception 'diferente do conferido: % itens, md5 %', jsonb_array_length(novo), md5(novo::text); end if;
  create table public.bkp_2026_12_23_antes_comite as select * from public.wpf_dashboard_data where section = 'projetos_2027';
  alter table public.bkp_2026_12_23_antes_comite enable row level security;
  update public.wpf_dashboard_data set data = novo, revision = revision + 1, updated_at = now() where section = 'projetos_2027';
end $m$;
