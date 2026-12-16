-- 2026-12-16 — CBTH: formulário de confirmação de participação no CBPE 2027.
-- Só uma linha nova em wpf_forms (nenhuma existente alterada). Página pública: cbpe-2027.html.
insert into wpf_forms (id, title, status, description, questions) values (
  'cbth-cbpe-2027-confirmacao',
  'CBPE 2027 — Confirmação de participação',
  'published',
  'CBTH: confirmação das federações para o CBPE 2027 (19 a 22/07, São Paulo). Respostas até 15/01/2027; pagamento total ou 1ª parcela até 31/01/2027.',
  '[
    {"id":"federacao","type":"single_select","label":"Federação","section":"Federação","required":true,
     "options":["Acre","Alagoas","Amapá","Amazonas","Bahia","Ceará","Distrito Federal","Espírito Santo","Goiás","Maranhão","Mato Grosso","Mato Grosso do Sul","Minas Gerais","Pará","Paraíba","Paraná","Pernambuco","Piauí","Rio de Janeiro","Rio Grande do Norte","Rio Grande do Sul","Rondônia","Roraima","Santa Catarina","São Paulo","Sergipe","Tocantins"]},
    {"id":"responsavel","type":"text","short":true,"label":"Nome do responsável","section":"Federação","required":true},
    {"id":"whatsapp","type":"text","short":true,"label":"WhatsApp do responsável","section":"Federação","required":true},
    {"id":"confirma","type":"multiple_choice","label":"A federação confirma participação no CBPE 2027 (19 a 22 de julho, em São Paulo)?","section":"Participação","required":true,
     "options":["Sim","Não","Ainda não sei"]},
    {"id":"atletas","type":"text","short":true,"label":"Quantos atletas a federação pretende levar?","section":"Participação","required":true,"show_if":{"q":"confirma","eq":"Sim"}},
    {"id":"pagamento","type":"multiple_choice","label":"Forma de pagamento","section":"Participação","required":true,
     "options":["À vista","Parcelado em até 6x"],
     "description":"O pagamento total, ou a primeira parcela, deve ser feito até 31/01/2027."},
    {"id":"observacoes","type":"text","label":"Observações","section":"Observações","required":false}
  ]'::jsonb
);

-- 16/12 (15:10, pedido da Isabela): a pergunta "pagamento" passa a aparecer para todas as federações
-- (sem show_if). Aplicado com:
-- update wpf_forms set questions = (select jsonb_agg(case when q->>'id'='pagamento' then q - 'show_if' else q end order by o)
--   from jsonb_array_elements(questions) with ordinality t(q,o)), updated_at = now() where id='cbth-cbpe-2027-confirmacao';
-- 16/12 (15:12): rótulo da pergunta "pagamento" encurtado para "Forma de pagamento" (jsonb_set no label).
-- 16/12 (15:12): pergunta "atletas" retirada a pedido da Isabela (nenhuma resposta existia).
-- 16/12 (15:14): aviso "pagamento total ou 1ª parcela até 31/01/2027" retirado da pergunta "pagamento" (q - 'description').
