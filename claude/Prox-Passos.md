# Prox Passos — WPF Dash

Tudo que ficou pendente, em aberto ou identificado como melhoria futura.
Cada item precisa de contexto suficiente para a próxima sessão retomar sem
reconstruir o raciocínio.

**Formato de cada item:**

- **[ ] Título do item** — o que precisa ser feito
  - *Contexto:* por que isso apareceu, o que já foi tentado/decidido
  - *Onde:* arquivo, aba ou componente
  - *Aberto em:* data

---

## Em aberto

- [ ] **2027: conferir o salvamento na nuvem no login da Karina**
  - *Contexto:* as telas novas foram testadas em cópia local, sem gravar na nuvem. Na primeira edição dela, ver se `updated_at` de `projetos_2027` avança e se os campos `plano`/`numero` continuam lá.
  - *Onde:* aba 2027, Supabase `wpf_dashboard_data`
  - *Aberto em:* 23/12/2026
- [ ] **Comitê Feminino: tarefas repetidas entre Projetos e 2027**
  - *Contexto:* o Book of Rules e os cargos abertos também existem na aba Projetos ("Desenvolver o Women's Committee"), com prazos diferentes. Nada foi mexido lá; a Karina decide qual fica.
  - *Onde:* abas Projetos e 2027
  - *Aberto em:* 23/12/2026
- [ ] **Hungria: enviar a resposta ao Tatár e acompanhar a reunião de 15/01**
  - *Contexto:* ele respondeu em 19/12 (quer saber atividades e apoio da WPF para levar à assembleia trimestral). Rascunho pronto no painel. A 3ª tentativa do Dash (25/12) deixa de fazer sentido porque ele respondeu: decidir se cancela a tarefa.
  - *Onde:* painel/Gmail, Dash `pj-cl-f14-p77`
  - *Aberto em:* 23/12/2026
- [ ] **Conferir a resposta automática (cancela tentativas + CRM)**
  - *Contexto:* na próxima resposta de um contato, ver no Dash (2ª/3ª tentativa canceladas, "próxima opção" bloqueada com histórico) e no CRM (resumo "Painel (automático)"). Se a Dash estiver sendo editada, ele tenta de novo na hora seguinte. Desfazer: restaurar o backup `bkp_..._resposta_auto_...`.
  - *Onde:* Dash (Projetos/CRM), `wpf_painel_gmail` chave `respostas`
  - *Aberto em:* 23/12/2026
- [ ] **Conferir a leitura do Gmail a cada hora**
  - *Contexto:* depois do deploy do worker, ver que `lidoEm` da tabela `wpf_painel_gmail` (chave `novidades`) avança de hora em hora nos dias úteis.
  - *Onde:* Supabase `wpf_painel_gmail`
  - *Aberto em:* 23/12/2026
- [ ] **Dash, Gmail e painel iguais em todos os países: manter e revisar**
  - *Contexto:* auditoria de 18/12 feita e divergências corrigidas (Áustria, Eslováquia, Quirguistão). Falta: (1) clicar "Ler Gmail agora" para entrar os envios de 18/12; (2) atualizar as linhas "[Projeção]" do CRM (Áustria, Finlândia, Marrocos); (3) repetir a auditoria depois de cada rodada de envios.
  - *Onde:* `projetos`, `members2`, Gmail (novidades), `painel.html`
  - *Aberto em:* 18/12/2026
- [ ] **Quirguistão: enviar o pedido de reunião (13/01, 20h Bishkek) e concluir a verificação**
  - *Atualização 21/12:* o Valerii escreveu de novo perguntando quando terá retorno; essa mensagem ainda não está no CRM.
  - *Contexto:* ele escreveu em 10/12 pedindo a decisão da WPF. Rascunho pronto no painel (propõe reunião com a Karina). Pendentes: conferir o registro pelo link da certidão; pedir estatuto carimbado, ata assinada e decisão da Assembleia sobre a filiação; confirmar a identidade do Valerii e checar sanções (Valerii e Abdizhalil Bazaraliev, o beneficiário final); entender a relação com a federação existente (2009) e a carta da agência de esportes. Tarefas no Dash: s5 Verificar documentos (Karina), s11 análise jurídica (Isabela, vencida em 16/12), s12 background check.
  - *Onde:* Gmail (thread do Quirguistão), CRM, Dash `pj-cl-f14-p86`
  - *Aberto em:* 18/12/2026
- [ ] **Portugal: conferir que o painel segue o novo calendário**
  - *Contexto:* prazos de cobrança ajustados à janela de 6 meses (fim 10/06/2027). Verificar se o card de Portugal no painel mostra 11/01 como próxima cobrança.
  - *Onde:* card de Portugal
  - *Aberto em:* 18/12/2026
- [ ] **Painel: conferir "Enviar teste para mim" (erro "sem login")**
  - *Contexto:* em 18/12 o teste mostrou "sem login" (o painel não achou a sessão do Dash). Nada foi enviado. Pedido: F5 e testar pela aba Painel principal e pela aba do CRM. Se falhar só dentro do CRM, o painel dentro da janela deve receber a sessão do Dash.
  - *Onde:* `painel.html` / shim (`tok()`)
  - *Aberto em:* 18/12/2026
- [ ] **Painel: conferir na prática "feito pelo Dash" e prazo de nova tentativa**
  - *Contexto:* Albânia (2ª tentativa enviada 18/12) deve aparecer como feita e a 3ª só liberar em 25/12. "Último contato" atualiza no próximo "Ler Gmail agora".
  - *Onde:* card da Albânia no Painel
  - *Aberto em:* 18/12/2026
- [ ] **CBTH: respostas do formulário do CBPE 2027 (até 15/01/2027)**
  - *Contexto:* link `cbpe-2027.html` (enviado no grupo das federações pela Isabela). Respostas na guia Forms da CBTH. Pagamento total ou 1ª parcela até 31/01/2027. Depois do prazo, cobrar quem não respondeu e passar a lista para a agência escolhida (a Copastur pede a lista até 25/02).
  - *Onde:* Dash CBTH › Forms; Supabase `wpf_form_responses` (form `cbth-cbpe-2027-confirmacao`).
  - *Aberto em:* 16/12/2026

- [ ] **CBTH: cobrança individual de estatuto e 3 últimas atas (2ª rodada: 05 a 13/01/2027)**
  - *Contexto:* em 18/12, 7 de 21 federações contatadas (planilha "Federações Estaduais CBTH", aba Contatos feitos). Pendências: reunião sobre ata e assembleia com SC e AM (dá para fazer uma só, com a Dra. Priscila); analisar documentos do MA; BA funciona só como clube (decidir com o jurídico); RJ cobrar em 21/12; AL e RO em andamento. 15 sem contato remarcadas para janeiro. Sem etapa de ligação (removida em 18/12); reforço das contatadas em 21/12. Ao receber, marcar "Estatuto atualizado" e as subtarefas como Finalizado.
  - *Onde:* Dash CBTH › Projetos › Feds em Regularização › Fed <Estado> › Estatuto atualizado.
  - *Aberto em:* 01/12/2026

- [ ] **Supabase: 8 tabelas de backup sem RLS**
  - *Contexto:* aviso do Supabase em 01/12: `bkp_socialcalendar_2026_10_29_antes_descartar` e 7 `bkp_projetos_2027_2026_12_01_antes_*` ficam abertas à chave anon. Correção: `alter table … enable row level security;` (ou apagar os backups). Aguarda decisão.
  - *Onde:* Supabase "operation dashboard", schema public.
  - *Aberto em:* 01/12/2026

- [ ] **Painel de ação na Dash — etapas 2 a 5** — (2) gravar no Dash/CRM pelos botões que só registram, com backup; (3) enviar e-mail pela conta de cada pessoa (rota nova no worker `/google/painel/enviar`, com anexo do Drive e resposta na mesma conversa); (4) Gmail diário (feita em 14/12, falta conferir a 1ª leitura real); (5) retirar o painel do Claude depois de validar. Etapa 1 (aba só leitura) feita em 11/12; etapa 2 (gravar no Dash/CRM) pronta em 13/12, falta o primeiro teste real (anotação de CRM) e conferir permissão de gravação do usuário. Etapa 3 (enviar e-mail pela Dash) pronta em 13/12: falta o primeiro envio real de teste: usar o botão "Enviar teste para mim" (16/12) e conferir no Gmail se chegou com anexo e assinatura. Depois, o primeiro envio real a uma federação. Resta a etapa 5.
- [ ] **Portugal: aguardar resposta do Diogo (carta enviada em 10/12)** — pedidos: nomes e funções da equipe, redes sociais; prazo de 6 meses até 10/06/2027 (registro da associação e estatutos reconhecidos). Pontos de situação: 10/02 e 10/04/2027 (criar as tarefas no Dash, se autorizado).
- [ ] **Portugal: página no site "ainda esta semana" (promessa da carta)** — no Dash as tarefas da página estão em 15/12, 18/12 e 22/12; alinhar com a Karina/Roberto Lifschitz se a promessa vale, ou combinar com o Diogo uma data nova.
- [ ] **Indonesia: responder ao contato do site (Andreas Junaedy, 10/12)** — não há Indonesia na Dash/CRM; decidir com a Karina/Leonardo se entra no funil e como (poker e jogo de azar são proibidos no país).
- [ ] **Pesquisa de candidato (Moldova 14/12, Russia 15/12, Algeria 16/12, Senegal e Guatemala 21/12, China 22/12, Andorra 28/12)** — pedir à Claude aqui no chat; registrar o resultado no Dash/CRM (com autorização) para o painel atualizar sozinho.
- [ ] **Slovakia: aguardar resposta do contato de poker indicado (e-mail enviado em 09/12; próxima checagem 16/12)** — se o contato não avançar, usar "Contato caiu" no painel (a próxima opção, s1-r7, segue em 23/12). Nome da pessoa ainda desconhecido.
- [x] Slovakia: e-mail ao contato de poker enviado em 09/12 (Dash e CRM atualizados).
- [ ] **Philippines: registrar o parceiro Metro Card Club e a Mylene Advincula no CRM** — só no painel por enquanto; gravar no CRM após autorização.
- [ ] **Bulgária (16/12)** — Karina decide os próximos passos com a Hristina (National Federation of Tournament Poker of Bulgaria, só em contato). Faltam e-mail e telefone do presidente do SPT (Simeon Tsonev). Conferir a grafia do nome.
- [x] **Painel: insight do último contato (16/12)** — feito: 18 insights gravados (pedido à Claude, não automático); aparece na caixa Novidades, no card do país e do membro, com aviso se houver e-mail mais novo.
- [x] **Insights: atualizar quando chegar e-mail novo (16/12)** — feito: atualiza sozinho ao clicar em "Ler Gmail agora" e na leitura das 9h (conferir o primeiro resultado real).
- [x] **Painel + CRM, etapa 2 (17/12)** — aba "Painel de ação" na janela do país do CRM feita (sem botão "Abrir no CRM", dispensado).
- [x] **Painel: ações que acompanham a conversa (17/12)** — feito ("Responder a <nome>", "Sugerir resposta" e avisos). Conferir o primeiro uso real.
- [ ] **Painel + CRM (17/12)**: conferir no uso real a aba no CRM, o "Último contato (Gmail)" nas abas Pipeline e Empresas e o card do painel sem texto cortado e que uma tela enxerga a gravação da outra sem recarregar.
- [ ] **Painel (17/12)**: conferir no uso real o novo visual (cards de remetentes e novidades) e ajustar o que a Isabela pedir.
- [ ] **Painel (16/12)**: vínculo manual de e-mail e botão "Desvincular" (decidir). Antes: vínculo manual de e-mail e botão "Desvincular" (decidir).
- [ ] **Painel: triagem de remetentes novos (16/12)** — conferir os primeiros remetentes reais e ajustar filtros de ruído. Criar o card de países que só estão em Membros (ex.: Bulgária, Smart Poker Tour) continua manual, com autorização.
- [ ] **Painel: Gmail diário (etapa 4, pronta em 14/12)** — conferir a primeira leitura real (próximo dia útil às 9h, ou "Ler Gmail agora" com a Isabela) e o primeiro registro por clique. Ampliar a lista de países vigiados conforme entram contatos/conversas nas ações. Reunião, documentos recebidos e abertura ainda não são detectados por e-mail.
- [ ] **USA, UK e NZ: aguardar decisão do Leonardo** — sem data no painel (bloqueados). Ecuador e Panama: aguardar o Justin Crespo (mesmo contato) até 16/12; sem movimentação, abrir pesquisa de outro contato em cada país, de forma independente.
- [ ] **Portugal: rodar a simulação no painel e enviar a carta** — confirmar que o PDF do Drive é lido (simulação mostra o tamanho do anexo), confirmar que a página de Portugal no site sai esta semana (o e-mail diz "ainda esta semana") e então enviar. Depois, apagar o rascunho antigo do Gmail (r2157741318913477076).
- [ ] **Membros: nome e contato das federações sem página no site** — Argentina, Canada, Chile, Puerto Rico, Cyprus, Poland, Romania, Uganda, Malaysia, Germany, India, Kazakhstan, Pakistan e Portugal. Levantar com a Isabela/Karina e gravar no CRM (seção países) para aparecer na gaveta. Bulgaria (Smart Poker Tour) e Ireland (Irish Poker Open) só têm o nome, informado pela Isabela; falta contato. Os dados do site foram copiados em 09/12 (não se atualizam sozinhos).
- [ ] **Retirar o dashboard antigo** — após a Isabela validar o painel único (não apagar sem pedido). Planilha de países ainda usa as etapas antigas (alinhar às novas colunas, se ela quiser).
- [ ] **Painel: ações ainda não incluídas** — mudar saúde (hoje só existe na tela), site atualizado, boas-vindas, documento recebido e reunião marcada.
- [ ] **Painel de ação: testar com a Isabela e ligar o modo real** — conferir o modo teste, depois desligar a caixa e enviar o 1º e-mail de verdade (sugestão: Austria 2ª tentativa). Itens do painel sem rascunho ainda: Croatia, Greece, Ecuador, USA, Panama, UK e os 7 países a pesquisar; New Zealand precisa do e-mail da Lucy Waterreus e da liberação do Leonardo.

- [ ] **Lithuania: reunião WPF & LSPF em 10/12 (Isabela)** — 21h30 na Lituânia, 16h30 em Brasília; depois da reunião, pedir os documentos. Cadência encerrada por resposta positiva (07/12).
- [ ] **Slovakia: enviar a resposta ao Banco Casino Bratislava (Isabela, até 16/12)** — rascunho no Gmail (thread de 01/12); eles perguntaram em 09/12 o que precisamos para a promoção. Definir depois se passa para "Em conversa".
- [ ] **Panama, Ecuador, Philippines e Singapore: destravar (parados)** — marcados em vermelho no painel e na planilha.
- [ ] **Croatia e Greece: achar outro contato (Isabela)** — e-mail ao Ivan Bojanović (Merit Casinos) devolvido e e-mail ao Regency Casino Thessaloniki bloqueado em 09/12.

- [ ] **Kyrgyzstan: realizar a análise jurídica dos 5 documentos (Isabela, até 16/12)** — resposta ao Valerii enviada em 09/12; depois da análise, responder a ele.

- [x] **Montenegro: aguardar o Lifas retirar a bandeira do site** — concluído em 09/12: bandeira já retirada (informado pela Isabela)
  - *Contexto:* e-mail enviado pela Isabela em 09/12 (Karina em cópia), pedindo para retirar a bandeira de Montenegro da lista de membros do site, porque ainda não é membro. Confirmar a retirada com o Lifas.
  - *Onde:* Gmail (thread); site worldpokerfederation.org (Member Nations).
- [ ] **Serbia, Slovakia e Slovenia: aguardar resposta e fazer a 3ª tentativa em 16/12**
  - *Contexto:* 2ª tentativa enviada em 09/12 (1 dia depois do prazo), nas threads da 1ª (Serbia: Grand Casino Admiral, info@gcb.rs, porque o e-mail da PSS voltou; Slovakia: Banco Casino; Slovenia: Poker zveza Slovenije), Karina em cópia. Pela regra do atraso, 3ª em 16/12 e troca de opção em 23/12 se não houver avanço.
  - *Onde:* Gmail (threads); Dash › Projetos › 50 Federações › Europa › Serbia, Slovakia e Slovenia; CRM.
- [ ] **Latvia: aguardar resposta do Olympic Voodoo Casino**
  - *Contexto:* 1ª tentativa enviada em 09/12 a latvia@oc.eu (Karina em cópia), pedindo a pessoa responsável por poker e torneios. Cadência: 2ª em 16/12, 3ª em 23/12, próxima opção em 30/12. Plano B: Royal Casino Spa & Hotel (só telefone, +371 67092299) e a LPF (sem canal); precisa achar e-mail com fonte para a troca.
  - *Onde:* Gmail (thread); Dash › Projetos › 50 Federações › Europa › Latvia (`pj-cl-f14-p78`); CRM › Latvia.

- [ ] **Hungary: aguardar resposta da MPSz**
  - *Contexto:* 1ª tentativa enviada em 09/12 a pokerszovetseg@gmail.com (Karina em cópia). Cadência: 2ª em 16/12, 3ª em 23/12, próxima opção em 30/12. E-mail de página antiga, pode estar desatualizado. Plano B: BPoker Club (sem contato achado) e pista do CRM, Mirage Poker (miragepoker.eu), ainda não pesquisada.
  - *Onde:* Gmail (thread); Dash › Projetos › 50 Federações › Europa › Hungary (`pj-cl-f14-p77`); CRM › Hungary.

- [ ] **Greece: aguardar resposta do Regency Casino Thessaloniki**
  - *Contexto:* 1ª tentativa enviada em 09/12 a marketing@rct.regency.gr e guestservices@rct.regency.gr (Karina em cópia), pedindo a pessoa responsável por poker e torneios. Cadência: 2ª em 16/12, 3ª em 23/12, próxima opção em 30/12 (Regency Casino Mont Parnes, em Atenas, ou a Novibet, parceira do Greek Poker Odyssea). Pendências: (1) a Karina validar a exceção do cassino; a base legal é uma fonte comercial (SoMuchPoker) e dois relatos de fiscalização (ERT e Naftemporiki), sem o artigo da lei; (2) conferir no site da WPF os fatos do modelo dos cassinos; (3) o e-mail passa de 150 palavras por causa do bloco das três formas de trabalhar juntos; (4) a Greek Poker Federation segue sem contato; (5) a 2ª tentativa deve trazer um fato novo e verdadeiro.
  - *Onde:* Gmail (thread); Dash › Projetos › 50 Federações › Europa › Greece (`pj-cl-f14-p76`); CRM › Greece.
  - *Aberto em:* 09/12/2026

- [ ] **New Zealand: aguardar a decisão do Leonardo (Tony Hachem)**
  - *Contexto:* país em stand-by porque aguardamos a decisão do Leonardo sobre seguir com o Tony Hachem ou seguir em frente. Informado pela Isabela em 09/12. No Dash, "Pesquisar candidato", "Coletar os contatos" e "Escrever e revisar o e-mail" ficaram Bloqueadas (mesmo padrão do United Kingdom); as tentativas seguem como estavam (2ª em 10/12, 3ª em 17/12, próxima opção em 24/12) e precisam ser revistas quando o bloqueio cair.
  - *Onde:* Dash › Projetos › 50 Federações › Oceania › New Zealand (`pj-cl-f14-p73`); CRM › New Zealand.
  - *Aberto em:* 09/12/2026

- [ ] **Denmark: aguardar resposta da Dansk Poker Forbund**
  - *Contexto:* 1ª tentativa enviada em 09/12 a jesbondo@hotmail.com (Jens Christian Nielsen, Karina em cópia). Cadência: 2ª em 16/12, 3ª em 23/12, próxima opção em 30/12 (Poker København, Knud Adelstorp, pokerkbh@outlook.dk, da rede danskpoker.dk; depois John Tøms Poker). Pendências: (1) confirmar se a DPF está ativa e se o Jens ainda é presidente (diretório sem data); (2) se o e-mail voltar, tentar o telefone +45 2791 5581; (3) a 2ª tentativa deve trazer um fato novo e verdadeiro; (4) o e-mail da 1ª tentativa teve só um fato do candidato, por decisão da Isabela.
  - *Onde:* Gmail (thread); Dash › Projetos › 50 Federações › Europa › Denmark; CRM › Denmark.
  - *Aberto em:* 09/12/2026

- [ ] **Croatia: aguardar resposta do Merit Casinos (Ivan Bojanović)**
  - *Contexto:* 1ª tentativa enviada em 09/12 a info@meritcasinos.com (Karina em cópia), pedindo encaminhar ao Ivan Bojanović ou passar o contato dele. Cadência: 2ª em 16/12, 3ª em 23/12, próxima opção em 30/12 (plano B: Diamond Palace Casino, Zagreb, info@casino-diamondpalace.com, pela exceção do cassino). Pendências: (1) confirmar se o Ivan ainda trabalha no Grand Casino Lav e se é o presidente da associação (LinkedIn não confirma); (2) confirmar o e-mail atual do Merit (o diretório marca o Grand Lav como fechado); (3) se a exceção do cassino for usada: segunda fonte legal (NN 72/2025, texto completo) e validação da Karina; (4) achar um segundo fato verificável do Diamond Palace antes de escrever a ele (Diamond Poker Series só aparece em fonte comercial); (5) HPS (Dubrovnik) segue sem contato.
  - *Onde:* Gmail (thread); Dash › Projetos › 50 Federações › Europa › Croatia; CRM › Croatia.
  - *Aberto em:* 09/12/2026

- [ ] **Albania: aguardar resposta do Arena Casino**
  - *Contexto:* 1ª tentativa enviada em 09/12 a info@arena-casino.com (Karina em cópia), pedindo o contato de poker e torneios. Candidato escolhido pela exceção dos países só com poker em cassino. Cadência: 2ª em 16/12, 3ª em 23/12, próxima opção em 30/12 (só se não houver avanço). Se indicarem uma pessoa, é a mesma opção: contatar o indicado e reiniciar as datas. Pendências: (1) achar pessoa que decide e e-mail direto; (2) plano B: Royal Eagle Casino e Diamond Poker Series (só telefones públicos); (3) seguir procurando a "Federata Shqipetare Pokerit".
  - *Onde:* Gmail (thread); Dash › Projetos › 50 Federações › Europa › Albania; CRM › Albania.
  - *Aberto em:* 09/12/2026

- [ ] **Montenegro: 2ª tentativa em 16/12 (e completar os contatos)**
  - *Contexto:* 1ª tentativa enviada em 09/12 ao Crnogorski Poker Savez (Zoran Ivanović e Aleksandar Sekulović), Karina em cópia. Cadência: 2ª em 16/12, 3ª em 23/12, próxima opção em 30/12 (só se não houver avanço; alternativas: telefone do Savez ou Poker Room Zlatica). 2ª tentativa: 2–4 linhas na mesma thread, com um elemento novo e verdadeiro, Karina em cópia. Alertas: fatos do Savez vêm de página do IFMP de 2013 (atividade recente não confirmada) e a fonte do e-mail do Savez não foi confirmada. Faltam cargos, e-mails e telefones dos dois contatos no CRM.
  - *Onde:* Gmail (thread); Dash › Projetos › 50 Federações › Europa › Montenegro; CRM › Montenegro.
  - *Aberto em:* 08/12/2026

- [ ] **Revisar as 60 tarefas reprogramadas para 07/12 e 08/12**
  - *Contexto:* os atrasos foram empurrados para hoje/amanhã (30/30). Carga alta nos dois dias (Mapeamento de grupos femininos, Pesquisador de Ações, Denmark/Croatia/New Zealand). Se algo não sair, replanejar com prazos reais. As datas da cadência posterior (2ª/3ª tentativa, próxima opção) não foram ajustadas e podem precisar de revisão.
  - *Onde:* Dash › Projetos (50 Federações, Women's Committee). O projeto 10 Grupos Fem Membros foi excluído em 07/12, então 26 dessas tarefas não existem mais.
  - *Aberto em:* 07/12/2026

- [ ] **Quirguistão: analisar os documentos e responder**
  - *Contexto:* contato inbound do Valerii Orgish (ovp017@gmail.com). Em 09/11 pedimos detalhes (Karina em cópia oculta); em 04/12 ele respondeu que a federação "Federation of Intellectual-Sport Poker of the Kyrgyz Republic" foi registrada no Ministério da Justiça e enviou 5 PDFs em russo (decisão dos fundadores, órgãos diretivos, estatuto, fundadores e certidão). Segundo ele: conselho de 5 membros, site e redes em desenvolvimento, sede de 1.300 m² prevista para o início do próximo ano e lei do poker como esporte prevista para o início do próximo ano. Cadastrado em 04/12 no CRM (Lead) e no projeto das 50 federações (Ásia); no painel está como "Em conversa". Definir a data da resposta e as datas das tarefas seguintes.
  - *Onde:* e-mail (thread "World Poker Federation - Affiliation"); Dash › Projetos › 50 Federações › Ásia › Kyrgyzstan; CRM › Kyrgyzstan; painel.
  - *Aberto em:* 04/12/2026

- [ ] **Prospecção dos 11 novos países (leads do CRM)**
  - *Contexto:* Albania, Greece, Hungary, Latvia, Moldova, Russia, Andorra, China, Guatemala, Algeria e Senegal entraram no FEDS50 em 03/12 com cadência de 08/12 a 18/01 (um país novo por dia útil). Candidatos ainda a pesquisar (só há pistas de torneio no CRM; China: falar com o Raymond). Andorra: status Lead no quadro Federações desde 04/12; segue como Membro no quadro Ladies 2026 (arquivo da Karina, mantido).
  - *Onde:* Dash › Projetos › 50 Federações › Europa, Ásia, Américas e África; CRM.
  - *Aberto em:* 03/12/2026

- [x] **Montenegro: remover do site e iniciar prospecção** — site concluído em 09/12; 1ª tentativa já enviada (2ª em 16/12, item acima)
  - *Contexto:* Montenegro consta no site como membro, mas não é. Tarefa `s11` (Roberto Lifschitz remover da lista de membros do site) criada no país `pj-cl-f14-p74` (Europa, FEDS50). Prazos definidos em 03/12: pesquisa 04/12, tentativas 07, 14 e 21/12, próxima opção 28/12; tarefa do Lifas até 10/12.
  - *Onde:* Dash › Projetos › 50 Federações › Europa › Montenegro; site da WPF (Member Nations).
  - *Aberto em:* 03/12/2026

- [ ] **Observer members: Malaysia, Philippines e Portugal**
  - *Contexto:* Malaysia e Philippines estão marcados como Observer Member no site (6 meses desde a filiação para concluir o processo); Portugal aguarda a confirmação do Diogo para o envio da carta de observer member. Os três seguem em Abertura na Dash e contam como membros no painel (48). Acompanhar a conclusão do processo e então mudar o status para Membro.
  - *Onde:* Dash › CRM › Malaysia, Philippines e Portugal; painel de apresentação.
  - *Aberto em:* 03/12/2026

- [ ] **Painel de apresentação: dados fixos**
  - *Contexto:* o painel (Jornada das federações, Pipeline de membros, Saúde por eventos) usa arquivos fixos de 03/12. Pendentes: ligar ao Supabase para atualizar sozinho; validar a regra de saúde (verde = evento em 2026, amarelo = só 2025) com a Karina; incluir os países participantes do TDA Summit se o site os publicar; conferir a Nigéria (nenhum evento). A aba "A contatar" lista os 5 países sem contato e os 11 leads fora do FEDS50; New Zealand segue em stand-by.
  - *Onde:* artefato do painel (Dash).
  - *Aberto em:* 03/12/2026

- [ ] **Saúde da base: interações e comunicação por WhatsApp (04/12)**
  - *Contexto:* interações e comunicação com os membros acontecem por WhatsApp e não são registradas no CRM; a conexão com o WhatsApp está em stand-by. Documentação em dia: a pasta do Drive indicada é geral (assets, estatutos e cartas de países); não há checklist de documentos por membro. A planilha "Países e status no site" tem o status por país (Completo, Entender, etc.), mas não mede documentação. Decisão da Isabela (04/12): documentação fica fora da saúde da base. Conferência da pasta (estatuto e registro, sem validade): só Armenia, Israel, Peru, Sweden, Argentina e Brazil têm estatuto/registro na pasta; os demais podem estar em outro lugar. Retomar se a Karina completar as pastas.
  - *Onde:* artefato do painel (Pipeline de membros); CRM; Drive.
  - *Aberto em:* 04/12/2026

- [ ] **2ª tentativa de Morocco, Finland e Lithuania (enviada em 07/12): acompanhar e decidir datas**
  - *Contexto:* 2ª tentativa enviada pela Isabela em 07/12 (prevista para 04/12); `-r3` finalizado na Dash. Lithuania: reagendamento, proposta de reunião na quinta 10/12, 15h (Lituânia), pois a de 03/12 ficou sem resposta. Decidir se a 3ª tentativa (11/12) e a próxima opção (18/12) seguem nas datas ou andam 3 dias, e registrar as interações no CRM (substituir as "[Projeção]").
  - *Onde:* Supabase `projetos` (`pj-cl-f14-p66`, `p12`, `p21`) e `members2`.
  - *Aberto em:* 07/12/2026

- [ ] **Austria: aguardar resposta do Thomas Lamatsch (Casinos Austria)**
  - *Contexto:* e-mail de retomada enviado em 03/12 (Karina em cópia), na thread de 2025: apresenta a WPF e as formas de trabalhar juntos e pergunta se ainda há interesse. Contatos anteriores: call em 24/11/2025; a 2ª reunião com a Karina não saiu (sem resposta desde 18/02/2026). A APSA foi descartada (site tomado por propaganda de cassino; última atividade em 2021). 2ª tentativa 10/12, 3ª 17/12; próxima opção em 24/12 só se não houver avanço. O Kay Haderer (Casinos Austria) nunca respondeu e não foi cadastrado no CRM.
  - *Onde:* Dash › Projetos › 50 Federações Membros › Austria (`pj-cl-f14-p02`); CRM › Austria.
  - *Aberto em:* 03/12/2026

- [ ] **Netherlands: aguardar resposta do Thomas (ONK Poker)**
  - *Contexto:* 1º contato enviado em 01/12 a info@onkpoker.nl. O Thomas Smedema (CEO) respondeu em 02/12 pedindo mais informações e a Isabela enviou a visão geral da WPF e as 4 etapas do processo no mesmo dia (Karina em cópia), oferecendo a lista de informações ou uma call curta. Se ele quiser seguir: coletar os dados e pedir registro e estatutos para o jurídico (registro legal do ONK ainda não confirmado; em consulta pública ao governo ele citou receita da promoção de cassinos online). 2ª/3ª tentativas dispensadas; a PokerBond fica de reserva, só se o ONK não avançar.
  - *Onde:* Dash › Projetos › 50 Federações Membros › Netherlands; CRM › Netherlands.
  - *Aberto em:* 01/12/2026 · *Atualizado em:* 02/12/2026

- [ ] **Slovenia: aguardar resposta da Poker zveza Slovenije (enviado 01/12)**
  - *Contexto:* 1º contato enviado a info@poker-zveza.si (Karina em cópia). 2ª tentativa 08/12, 3ª 15/12; em 22/12, sem avanço, passar para Mond Casino / HIT Casino Perla (reservas no CRM). Se responderem, confirmar quem é o presidente (Zoran Špindler consta só como representante legal no registro).
  - *Onde:* Dash › Projetos › 50 Federações Membros › Slovenia; CRM › Slovenia.
  - *Aberto em:* 01/12/2026

- [ ] **Slovakia: aguardar resposta do Banco Casino Bratislava (enviado 01/12)**
  - *Contexto:* 1º contato enviado a info@bancocasino.sk (Karina em cópia), perguntando quem é a pessoa certa para falar do poker no país. 2ª tentativa 08/12, 3ª 15/12; em 22/12, sem avanço, tentar Monte Carlo Poker Club (Košice) / Bluff Poker Club (Žilina), se ainda operarem, ou a SPA (só registro). Não há federação ativa identificada; Banco Casino é operador comercial licenciado. Se responderem, perguntar por federação/associação.
  - *Onde:* Dash › Projetos › 50 Federações Membros › Slovakia (`pj-cl-f14-p30`); CRM › Slovakia.
  - *Aberto em:* 01/12/2026

- [ ] **Serbia: aguardar resposta do Grand Casino Admiral (enviado 01/12)**
  - *Contexto:* 1º contato enviado a info@gcb.rs (Karina em cópia; e-mail de 2019, não verificado, atenção a devolução). 2ª tentativa 08/12, 3ª 15/12; em 22/12, sem avanço, tentar a Poker Tours (Facebook/telefone) ou pular a Sérvia. Ambos são operadores comerciais, não federação.
  - *Onde:* Dash › Projetos › 50 Federações Membros › Serbia; CRM › Serbia.
  - *Aberto em:* 01/12/2026

- [ ] **IFMP: conferir tarefas e datas na Dash (01/12)**
  - *Contexto:* Changelog 01/12 (etapa IFMP). Ajustar datas e responsáveis sugeridos; a Kathy não usa a Dash. As afirmações dela (100% do IFMP na Ásia, SportAccord e WADA) seguem não verificadas.
  - *Onde:* Dash › Projetos › Comunicação com Membros › Projetos a desenvolver com federações.
  - *Aberto em:* 01/12/2026

- [ ] **Ecuador e Panamá: conferir a reorganização na Dash (01/12)**
  - *Contexto:* Changelog 01/12 (27ª). Conferir status/contadores recalculados, datas em branco na cópia de "Reiniciar o processo" (definir as novas) e a data do background check do Panamá (usei 17/11, a do Ecuador).
  - *Onde:* Dash › Projetos › Ecuador (`pj-cl-f14-p57`) e Panamá (`pj-cl-f14-p60`).
  - *Aberto em:* 01/12/2026

- [ ] **Gravação por SQL com a Dash aberta (01/12)**
  - *Contexto:* em 01/12 uma gravação por SQL na `projetos_2027` foi
    sobrescrita pela Dash da Karina 1 minuto depois. Conferido no código: a
    Dash JÁ confere o carimbo (`updated_at`) antes de salvar e junta as
    mudanças quando outra pessoa gravou (`enviarAgora` → `lerCarimbos` →
    `juntarSecao`). O mais provável foi as duas gravações caírem no mesmo
    instante (ela tinha acabado de apagar uma linha). Não precisa de código
    novo; regra prática: ao gravar por SQL, pedir pra Karina não editar até
    o aviso e recarregar depois. Se acontecer de novo sem coincidência de
    horário, investigar `juntarSecao` (bloco "SINCRONIZACAO COM A NUVEM").
  - *Aberto em:* 01/12/2026

- [ ] **Ladies Weekend 2027 e Newsletter: conferir na Dash e atribuir (01/12)**
  - *Contexto:* Changelog 01/12 (15ª e 18ª). Pendente: etapa "Sedes e organizadores" (entra após 06/01); conferir datas. Projetos criados com responsáveis e datas sugeridos; ajustar na Dash. Ligar à reunião de 06/01. Tarefas de Lupe e Kathy estão em nome da Karina (elas não usam a Dash).
  - *Onde:* Dash › Projetos (`pj-lw27`, `pj-nl27`).
  - *Aberto em:* 01/12/2026

- [ ] **2027: conferir as 6 colunas no login real (01/12)**
  - *Contexto:* Changelog 01/12 (14ª entrada). Conferir: Responsável,
    Prioridade, Dificuldade, "100% na nossa mão?", "Tempo que demora" e
    "Custo" aparecem na 2027; preencher um valor em cada uma, recarregar e
    ver se continua (e se aparece em outro navegador); Custo aceita "5.000"
    e "1.234,56" e mostra "R$ …".
  - *Obs.:* o trabalho tinha ficado no branch `claude/optimistic-hopper-dzicdw`
    sem ir pro `main`; subiu em 01/12 às 14h. O branch não pôde ser apagado pela sessão
    (bloqueio da conexão): apagar pelo GitHub (Branches → lixeira); não tem
    nada nele que não esteja no `main`.
  - *Onde:* `index.html`, bloco JS "2027" (prefixo `p27-`).
  - *Aberto em:* 01/12/2026

- [ ] **2027: conferir no login real e decidir o backup (27/11)**
  - *Contexto:* Changelog 27/11 (9ª entrada). Conferir: o ícone "27"
    aparece só pra Karina e só na WPF; criar uma entrega na 2027 grava (some
    e volta depois de recarregar, e aparece em outro navegador) e não aparece
    na Projetos.
  - *Backup:* tabela `bkp_planejamento_mindmap_2026_11_27_antes_apagar` com
    o que havia de Planejamento/Mindmap. A Karina pediu "apagar de vez":
    apagar a tabela quando ela confirmar que não quer nada de volta.
  - *Em aberto (Karina):* marcar Objetivo e Frentes das 10 linhas; o
    "dos e etc" do App WPF para jogador ficou de fora porque não deu pra
    entender — confirmar com ela.
  - *Lembrete:* a 2027 é uma cópia da Projetos. Uma melhoria na Projetos só
    vale na 2027 se for repetida lá (prefixo `p27-`, bloco JS "2027").
  - *Aberto em:* 27/11

- [ ] **Planejamento WPF: próximos passos (18–19/11)**
  - *Contexto:* Changelog 18/11 e 19/11. Guia no ar como tabela de ações,
    só Karina, só WPF.
  - *Conferir no ar:* abrir a guia com o login real; a seção `planejamento`
    deve passar a ter `versao: 2` e `acoes` (troca automática na abertura).
  - *Em aberto na tabela (Karina):* Resultado esperado de Ladies Weekend e
    de Nations Ladies Cup; Nations Cups = Ásia + América Latina ou
    Américas?; TDA entra ou não (está "TDA (?)").
  - *Ideia proposta, não feita:* ligar cada ação às entregas da Projetos
    (andamento automático; ação sem entrega → criar entrega com prévia e
    "sim", regra `organizacao-projetos.md`).
  - *Lacunas achadas em 18/11:* nenhuma entrega de LW 2027 nem da Nations
    Ladies Cup; "Desenvolver o Women's Committee" vazio; metas de Alcance
    (site, IG, menções) vencem entre nov/26 e jan/27, sem metas de 2027;
    Social Calendar sem objetivo.
  - *Decisões da Karina:* Portal do Membro descartado (o caminho é o site
    bem equipado); "Em avaliação" e Patrocínio saíram do Planejamento.
  - *Observado:* a seção `planejamento` fica no mesmo banco que as outras —
    a Dash só lê/grava pra Karina, mas quem está logado consegue ler pela
    API (igual às demais seções).
  - *Onde:* `index.html` (bloco "PLANEJAMENTO"); seção `planejamento`.
  - *Aberto em:* 18/11 (atualizado 19/11)

- [ ] **Formulário Women in Poker: conferir e divulgar (16/11)**
  - *Contexto:* Changelog 16/11. Conferir na guia Forms da Dash que o form
    "Women in Poker 2027" aparece no filtro e a resposta de teste (id 17,
    "Karina Bupp [TESTE]") está lá. Apagar o teste antes de divulgar? Decisão
    da Karina.
  - *Divulgação:* ainda não foi enviado a ninguém. Link:
    https://karinabupp.github.io/wpf/women-in-poker.html
  - *Fechar:* `status = 'draft'` em `wpf_forms` (id `wip-2027-women-in-poker`).
  - *Onde:* `women-in-poker.html`, `index.html` (`FSH_FORMS`).
  - *Aberto em:* 16/11

- [ ] **Formulário do Comitê Feminino: conferir no ar (10/11)**
  - *Contexto:* Changelog 10/11. Conferir com o login real: a guia Forms
    (ícone de planilha) abre na WPF e não aparece na CBTH; a página
    womens-committee.html carrega com a fonte Jost; mandar uma resposta de
    teste, ver na planilha e depois apagar (pela Forms antiga ou por SQL).
  - *Prazo do form:* domingo 15/11. Fechar depois? (`status = 'draft'`).
    Decisão da Karina.
  - *Mais perguntas:* a Karina disse que pode acrescentar; é só mudar
    `questions` em `wpf_forms` (id `wc-2027-guidelines-projects`).
  - *Form novo na planilha:* acrescentar em `FSH_FORMS` (index.html).
  - *Onde:* `womens-committee.html`, `index.html` (bloco FORMS — planilha).
  - *Aberto em:* 10/11

- [ ] **Conferir os avisos de e-mail do Carinha (09/11)**
  - *Contexto:* Changelog 09/11 (3ª). Conferir na terça 10/11: o Leonardo não
    recebe nenhum aviso de e-mail; Roberto/Isabela/Karina recebem só e-mail
    recente (nada com mais de 2 dias úteis), nenhum convite de reunião que já
    passou, e nenhuma conversa avisada duas vezes. Query: avisos com
    `via = 'vencido'` e mensagens `tipo_proativa = 'aviso'` do dia.
  - *Decidir:* se Roberto e Isabela também ficam sem aviso de e-mail (hoje
    `recebe_email = true`). Agora eles mesmos conseguem pedir ao Carinha.
  - *Melhoria possível:* o pedido pra Karina (`sistema|pedido|…`) só chega
    quando ela escreve pro Carinha; se precisar chegar sozinho, incluir esse
    tipo no `pjDespachar`.
  - *Onde:* `worker/whatsapp-bridge.js`; `wpf_agente_avisos`,
    `wpf_agente_pessoas`.
  - *Aberto em:* 09/11
- [ ] **"Reunião Léo" repetida na lista de reuniões (09/11)**
  - *Contexto:* na mensagem das 9h25 de 09/11 o Leonardo recebeu "19:00–20:00
    · Reunião Léo" duas vezes. Ver se são dois eventos na agenda dele (ex.:
    convite duplicado) ou se o Carinha junta a mesma reunião duas vezes.
  - *Onde:* `worker/whatsapp-bridge.js` (reuniões do dia na rodada da
    Projetos).
  - *Aberto em:* 09/11
- [ ] **Supabase: tabela de backup sem RLS (09/11)**
  - *Contexto:* `bkp_socialcalendar_2026_10_29_antes_descartar` está sem RLS:
    quem tem a chave anon lê e altera. Opções: ativar RLS sem política (só o
    service role acessa) ou apagar o backup. Decisão da Karina.
  - *Aberto em:* 09/11
- [ ] **Conferir o Observer dentro da Dash (04/11)**
  - *Contexto:* o botão agora abre `observer-view` (iframe de `observer.html`).
    Conferir: abre sem nova aba, sem pedir login, a lista e as respostas
    carregam, e trocar de tela e voltar funciona.
  - *Onde:* `index.html` (`observer-view`, `NAV_VIEWS`).
  - *Aberto em:* 04/11
- [ ] **CBTH: completar as tarefas entre as etapas com o Detalhador (04/11)**
  - *Contexto:* autorizado, mas NÃO executado: os dados ficam no Supabase
    (`projetos__cbth`) e a sessão não tinha acesso. Seguir `detalhador.md` e
    `organizacao-projetos.md`; mostrar a árvore e esperar "sim"; salvar a
    Dash antes e recarregar depois.
  - *Aberto em:* 04/11
- [ ] **Programa de Excelência, etapa "27 federações" (04/11)**
  - *Contexto:* autorizado, mas NÃO executado (dados no Supabase). Trocar
    "enviar email de convocação" por "enviar mensagem cobrando envio de
    estatuto e 3 ultimas atas" em todas as federações, listando as
    ocorrências antes. Detalhar antes/depois com a reunião de 28/10
    (Alinhamento Jurídico – CBTH, com o Alberoni): antes = aprovação do
    material pela Priscila, comunicado sobre os projetos de 2027, reuniões
    preliminares; depois = avaliação da documentação pela CBTH, necessidades
    de regularização, relatório da Priscila, reuniões individuais e apoio
    contábil/tributário se houver pendência.
  - *Aberto em:* 04/11
- [ ] **Conferir a trava de fim de semana do Carinha (dom 01/11 e seg 02/11)**
  - *Contexto:* 31/10 a Karina recebeu mensagem do Carinha num sábado. Foi
    posta uma trava geral no `scheduled` (sáb/dom nenhuma rodada automática).
    Conferir: domingo 01/11 ninguém recebe nada do Carinha nem evento novo na
    agenda; segunda 02/11 a rodada das 9h25 volta e os e-mails do fds chegam
    (pode vir um lote maior de e-mail na segunda — ver se incomoda).
  - *Lembrar:* a regra "fds só manda tarefa que começa/termina no fds"
    (26/10) foi SUBSTITUÍDA — não religar.
  - *Onde:* `worker/whatsapp-bridge.js`, `scheduled`.
  - *Aberto em:* 31/10
- [ ] **Trocar o token do GitHub** — o token está em texto aberto nas
  instruções do projeto WPF Gestão. Gerar um novo, atualizar as instruções e
  revogar o antigo (Karina faz no GitHub).
  - *Aberto em:* 31/10

- [ ] **Conferir a próxima rodada do Agente de Eventos (qui 29/10, 7h42)**
  - A 1ª rodada (28/10) criou 29 tarefas indevidas (sites que não abriram)
    e foram apagadas a pedido da Karina; as regras foram corrigidas.
    Conferir que agora ele **não** cria tarefa sem ter conseguido olhar.
  - Ver o resumo da tarefa agendada e o diário
    (`wpf_agente_config.agente_eventos_log`).
  - Conferir na Dash:
    - eventos "Novo" sem duplicata;
    - tag Cita WPF;
    - tarefas novas em Social Calendar (Fontes dos membros / Membros sem
      eventos).
  - Conferir o recado no WhatsApp.
  - Se o agente não conseguir anexar o repo ou usar o Supabase na nuvem,
    ajustar o prompt da tarefa agendada.
  - **Também conferir:** a pergunta de responsável/prazo do Carinha sobre
    as 11 tarefas de Fontes dos membros (sai numa rodada de dia útil com a
    janela aberta).
  - *Onde:* tarefa agendada `trig_012pH6ydvuVAmX4mYAKAn3wJ`;
    `worker/instrucoes/agente-eventos.md`.
  - *Aberto em:* 2026-10-28

- [ ] **Social Calendar — Membros: pendências (28/10)**
  - **10 sem dados:** viraram tarefa na Projetos (`pj-sc-fontes`).
    Preencher na visão Membros ao concluir.
  - **Incompletos, sem tarefa por enquanto (Karina):** México, Mongólia e
    Zâmbia (só Facebook), Nigéria e África do Sul (só site), Japão (sem
    Instagram) etc.
  - **Filipinas e Malásia:** entraram (28/10). Malásia ganhou tarefa
    (sem site/redes).
  - **Site da WPF:** a página da França mostra o Facebook da Estônia;
    corrigir para facebook.com/FFPAsso. A página da Tailândia não lista o
    site e o Facebook da TPA (thaipokerassociation.com,
    facebook.com/thaipokerassociation).
  - *Aberto em:* 2026-10-28

- [ ] **Social Calendar — países não verificados (28/10)**
  - Sites que não abriram daqui (nuvem bloqueia) ou sem datas: South
    Africa, Nigeria, Uruguay, Colombia, Czechia, Spain (site em
    manutenção), Armenia, Hong Kong; South Korea (THAK mostra APLC sem
    datas).
  - Eles estão entre as 22 tarefas "Membros sem eventos". Se a equipe achar
    eventos, cadastra e finaliza a tarefa.
  - Sem evento futuro confirmado que cite a WPF: Ladies Weekend, Asian
    Nations Cup e Summit já aconteceram em out/2026.
  - *Onde:* Social Calendar; `worker/instrucoes/agente-eventos.md`.
  - *Aberto em:* 2026-10-28

- [ ] **Social Calendar — formatos: acrescentar depois (28/10)**
  - Evento já convertido não dá pra acrescentar Story/Post depois pela
    Social Calendar (só na Projetos, à mão). Prazos antes do evento: feito
    em 29/10.
  - *Onde:* `index.html` (`previaTarefas`, `criarMateriaSocial`).
  - *Aberto em:* 2026-10-28

- [ ] **Social Calendar — fase 2: eventos chegando sozinhos (28/10)**
  - **Fase 1 no ar:** calendário Mês/Semana, evento cadastrado à mão,
    status e "Transformar em tarefas" (ver Changelog 28/10, 4ª).
  - **Fase 2:** os eventos dos membros entram sem digitar. Opções a decidir
    com a Karina:
    - formulário público pros membros (`form.html` já existe);
    - e-mail lido pelo Carinha;
    - campo no CRM.
    - Chegam como "Novo" e a equipe aprova.
  - **Feito em 28/10:** a visão Membros guarda as fontes, e o evento do
    membro já vem preenchido com elas.
  - **REGRA AUTOMÁTICA (Karina, 28/10, atualizada à tarde):** onde tem
    federação e **não tem evento** (de hoje ao fim do ano seguinte) →
    tarefa "checar se está ativo" em Social Calendar › "Membros sem
    eventos" › @País. **Feito:** 22 tarefas criadas em 28/10 (Changelog,
    8ª).
  - **O robô/agente** vai ler a visão Membros:
    - site, Instagram, Facebook e o campo Circuito (ex.: BSOP no Brasil,
      Battle of Malta na Itália, CAP na Argentina);
    - mais as principais mídias de poker;
    - e cadastrar os eventos como "Novo".
  - **Outras redes:** hoje só Instagram e Facebook ("por agora", Karina).
  - **Também decidir:**
    - quem fica Responsável pelas subtarefas (hoje entram sem ninguém;
      "Aprovar a matéria" leva quem aprova, regra de 13/10);
    - se o Carinha avisa de evento novo;
    - se a etapa deve ser o mês do início ou do fim (hoje: mês do último
      dia).
  - *Onde:* `index.html`, bloco "SOCIAL CALENDAR" e `criarMateriaSocial`
    (bloco PROJETOS).
  - *Aberto em:* 2026-10-28

- [ ] **Projetos pesada: Histórico das linhas com 2,1 MB (28/10)**
  A seção `projetos` tem 3,2 MB de texto, e 2,1 MB disso é o `historico` de
  cada linha (2.533 linhas). Em 28/10 isso travou a gravação da Dash pelo
  `historicoGeral` (corrigido: envio separado + cópia leve). Mas a própria
  `projetos` continua crescendo, e o limite do banco é de 8 s por gravação.
  - **Opções pra decidir com a Karina:**
    - limitar o Histórico de cada linha (ex.: últimos 30 registros);
    - mover o Histórico pra uma tabela própria.
  - **Conferir também:** se o `historicoGeral` na nuvem caiu pra ~5 MB depois
    da 1ª gravação da Karina; e os erros 520/521 de 27/10 à noite (Cloudflare
    do Supabase, isolados).
  - *Onde:* `index.html` (Projetos e "Histórico geral"); Supabase,
    `wpf_dashboard_data`.
  - *Aberto em:* 2026-10-28

- [ ] **Agenda do Google repetindo tarefas (proposta de 22/10)**
  **28/10 — feito (a + b + c):** a tarefa entra só no dia do Fim e fica lá;
  sem 🟡/🔴; fds sem confirmação → segunda depois (ver Changelog 28/10).
  Ainda em aberto, do diagnóstico de 22/10:
  - **c) feito em 28/10:** título curto com o contexto primeiro, só de hoje
    em diante (ver Changelog 28/10, 2ª).
  - **d) Falha que cria cópias:** `pjAbrirDia`, `pjRodada` e
    `pjTratarBotao` gravam o estado inteiro (`pjSalvarEstado`). Se a agenda
    sincronizou nesse meio tempo, o registro dela é perdido e a tarefa é
    criada de novo no Google. Proposta: gravar só uma parte do estado.
  - **e) Agenda da Isabela parada:** o registro dela não muda desde 14/10
    (31 itens, como 13 "Enviar as fotos da abertura"). Limpar as cópias e
    investigar a sincronização dela.
  - **Conferir:** depois da próxima rodada, olhar a agenda da Karina.
    O dia 28/10 deve ter só o que vence hoje, com títulos curtos
    ("Holanda · …").
  - *Aberto em:* 2026-10-22

- [ ] **Depois da Dash enxuta (etapas 1–3 feitas em 21/10)** — pendências:
  - *Decidir com a Karina:* o **Detalhador** (`worker/instrucoes/detalhador.md`)
    ainda manda gravar na Tasks (piloto), que saiu da Dash — passar a gravar
    na Projetos (regra `organizacao-projetos.md`)?
  - **Prazos da CBTH:** ~36 tarefas da Isabela vieram atrasadas da Tasks
    (Programa de Excelência); o Carinha vai trazê-las pelos gatilhos de
    atraso. Sugerido à Karina revisar os prazos na Projetos (arrastar ajuda).
  - *Limpeza futura:* seções antigas no banco (`tasks2*`, `tasksPiloto`,
    `tasksPilotoAreas`, `tasksPilotoKpis`, `tmp_projetos_*`) — só com ordem
    dela; o Carinha antigo (não liberado) ainda lê `tasks2*` no Worker.
  - *Aberto em:* 2026-10-21

- [ ] **Carinha — conversa nova no ar (21/10): acompanhar** — Changelog 21/10.
  1. **Karina:** criar o template `carinha_bom_dia` na Meta (Utilidade,
     pt_BR, corpo "Oi, {{1}}! Precisando de algo por aí? Nossa janela de 24h
     já fechou. Me responde aqui pra gente poder continuar conversando e eu
     seguir te mandando suas tarefas e avisos. 🙂", um botão Quick reply
     [Tô aqui!]) e avisar quando aprovar. **Até lá, com a janela
     fechada não sai nada** (sem fallback, Karina 21/10). Se a Meta
     classificar como Marketing, rever o texto.
  2. **Karina:** orientar a equipe a mandar "oi" e responder sempre.
  3. **Conferir os logs do Worker** nos primeiros dias (Cloudflare → Workers
     → wpf-whatsapp-bridge → Logs): "Too many subrequests", "revisor barrou",
     template recusado. ~11 chamadas por pessoa por rodada, 4 pessoas.
  4. **Ajustes possíveis (decidir com ela depois de usar):** 30 min de
     silêncio antes da rodada mandar o próximo (`PJ_SILENCIO_MS`); reunião a
     menos de 1h fura a trava (`PJ_REUNIAO_ANTES_MS`); a manutenção das 20h05
     conta pra trava; o texto das perguntas ("Dá pra fechar hoje?", "Como
     está?").
  5. **Limpeza futura:** os comandos de teste da agenda (`pjComandoAgenda`)
     e o template `aviso_dash` na Meta (já não é usado pela rotina).
  - *Limites conhecidos:* reunião marcada pra dali a menos de ~30 min pode
    passar sem aviso (a agenda é vista aos :05 e :35); Isabela, Leonardo e
    Roberto não veem o link do dia (só admin, como antes).
  - *Onde:* `worker/whatsapp-bridge.js` (bloco "CONVERSA PROATIVA"),
    `worker/instrucoes/lembretes.md`.
  - *Aberto em:* 2026-10-21

- [ ] **PANAM Nations Cup 2027 — acertar as datas do evento** — a Realização
  (22–26/11/27) e tudo que depende dela (briefing, link da transmissão,
  crachás, fechamento) foi datado por estimativa: a Karina não sabia a data
  do BSOP Millions 2027 (20/10). Quando "Definir a data do evento" (23/02/27)
  sair, reposicionar essas datas. Ids `pj-cl-panam-4-*`, `-5-*`, `-3-6-*`.
  - *Aberto em:* 2026-10-20

- [ ] **Projetos — levar a regra "mãe herda das filhas" pro Worker (Carinha)**
  — a regra está no ar na Dash desde 20/10 (Changelog 10ª). O Carinha muda
  status de folhas pelo WhatsApp/agenda; a mãe só recalcula quando alguém abre
  a Dash. Replicar `statusDasFilhas`/`calcularMaes` (index.html, bloco
  PROJETOS) no `worker/whatsapp-bridge.js` depois de gravar uma mudança.
  Propor à Karina antes.
  - *Aberto em:* 2026-10-20

- [ ] **Resumos do Agente de Eventos não chegam no WhatsApp (achado 23/11)**
  — o agente grava `recado|<epoch>|agente_eventos` em `wpf_agente_avisos`,
  mas na rotina da Projetos (Karina está em `projetos_liberados`) o Carinha
  só entrega `email|`, `slack|` e `sistema|` (`pjEhExterno`). Os de 05/11,
  16/11 e 19/11 estão com `avisado_em` vazio. Opções: o agente passar a
  gravar `sistema|agente_eventos|<epoch>` (sai na rodada desde 23/11), ou o
  Carinha aceitar `recado|` em `pjEhExterno`. Propor à Karina; decidir o que
  fazer com os 3 resumos velhos (descartar ou mandar).
  - *Onde:* `worker/instrucoes/agente-eventos.md` (seção do resumo) ou
    `worker/whatsapp-bridge.js` (`pjEhExterno`).
  - *Aberto em:* 2026-11-23

- [ ] **Marrocos (FEDS50): acompanhar as tentativas** — contatos e ranking no
  CRM (Tanger Poker Club → Pierre Khoueiri → John Galvani → Irish Poker
  Open). **1ª tentativa enviada pela Isabela em 27/11.** Projeção: 2ª em
  04/12, 3ª em 11/12, próxima opção em 18/12. Projetos (`-r1`/`-r5`/`-r6`/
  `-r2`) já finalizados em 27/11; trocar as Interações "[Projeção]" do CRM
  pelas datas reais conforme as tentativas saírem. Pendências da exceção de
  cassinos (já no guia): confirmar a lei marroquina com uma 2ª fonte (hoje só
  So Much Poker) e a Karina conferir o texto da exceção.
  - *Aberto em:* 2026-11-23 · *Atualizado em:* 2026-11-27

- [ ] **Vietnã (FEDS50): aguardar o retorno do Thanh e andar com o processo** —
  Reunião realizada em 02/12 (Thanh/VSOP, Karina e Isabela). E-mail com o
  processo e o pedido de informações enviado pela Isabela em 02/12 (Karina em
  cópia). Pendências: (1) aguardar a resposta do Thanh (visão geral e nome
  atual, situação da associação e do ministério, documentos/estatutos,
  diretoria e contatos, séries, site e redes); (2) Isabela perguntou ao
  Raymond por WhatsApp em 02/12: aguardar a resposta; (3) Karina revisa a
  série atual do VSOP; (4) organizar os materiais legais/estruturais para o Thanh e o envio ao
  jurídico, depois da resposta dele. Conteúdo interno da reunião não vai por
  e-mail. Nome VSOP → Vietnam Poker Tour ainda não confirmado (CRM mantém VSOP).
  - *Onde:* Supabase `projetos` (`pj-cl-f14-p50`) e `members2` (Vietnam).
  - *Aberto em:* 2026-11-27 · *Atualizado em:* 2026-12-02

- [ ] **Finlândia (FEDS50): registrar o envio e acompanhar** — candidato
  Suomen Pokerinpelaajat ry (hallitus@pokeriyhdistys.fi), e-mail enviado pela
  Isabela em 27/11 (~16:07 BRT). Já gravado na Dash (27/11): `-r2` finalizado;
  `-r3` 04/12, `-r4` 11/12, `-r7` 18/12; interações no CRM (substituir as
  "[Projeção]" pelas datas reais). Pendências da pesquisa: (já confirmado em 27/11: a Finlândia não é membro da WPF);
  confirmar se a diretoria de 2023 do site ainda vale (assembleia de
  13/11/2026); exceção dos cassinos precisaria de 2ª fonte (hoje só
  SoMuchPoker) caso o candidato 1 não responda e se parta para o Veikkaus.
  - *Onde:* Supabase `projetos` (`pj-cl-f14-p12`) e `members2` (Finland).
  - *Aberto em:* 2026-11-27

- [ ] **Lituânia (FEDS50): registrar o envio e acompanhar** — candidato LSPF
  (Skirmantas Tomkevičius, skirmantas.tomkevicius@gmail.com), e-mail enviado
  pela Isabela em 27/11 (~16:29 BRT) como resposta na thread de julho (ele
  tinha dito em 08/07 que voltaria para marcar a reunião; sem retorno).
  Já gravado na Dash (27/11): `-r2` finalizado; `-r3` 04/12, `-r4` 11/12,
  `-r7` 18/12; interações no CRM (substituir as "[Projeção]" pelas datas
  reais). Como já houve contato, o
  "avanço" é diferente: se ele responder, seguir em "Apresentar a WPF". Se
  não houver avanço em 3 semanas, a próxima opção é o Nacionalinis sportinio
  pokerio klubas (membro da LSPF). Pendências: (já confirmado em 27/11: a Lituânia não é
  membro da WPF); atividade da LSPF em 2025/26 (última notícia pública da
  IFMP: 05/2024).
  - *Onde:* Supabase `projetos` (`pj-cl-f14-p21`) e `members2` (Lithuania).
  - *Aberto em:* 2026-11-27

- [ ] **Formulários: baixar de novo o CSV do Comitê Feminino (30/11)** — depois
  de publicada a correção do `observer.html`, exportar outra vez para ter os
  projetos (Kathy: 5, Lupe: 1) em texto. O CSV antigo traz "[object Object]".
  - *Onde:* `observer.html` (função `textoDe`).
  - *Aberto em:* 2026-11-30

- [ ] **Portugal — Observer Member letter: enviar e acompanhar (30/11)** —
  Atualização 09/12: a Karina já deu o ok para o envio; falta a Isabela enviar a carta.
  prazos montados a partir do envio em 01/12/2026 (fim dos 6 meses: 01/06/2027).
  Falta: (1) a Isabela adaptar a carta e escolher o destinatário (só
  info@pokerpt.com conhecido; rascunho no Gmail, sem envio); (2) se o envio
  não for 01/12, deslocar as datas; (3) avisar a Karina: as tarefas dela em Portugal
  (site, Abrir a federação, Verificar documentos) foram deslocadas para
  15/12/2026–15/02/2027 (30/11).
  - *Onde:* Supabase `projetos` (`pj-cl-f14-p26-s4`). Backup:
    `bkp_projetos_2026_11_30_antes_portugal_carta`.
  - *Atualização 01/12:* a aprovação com a Karina (`pj-mwj8xs354td8`) foi para 02/12; o envio (`-s4-c8`) já estava em 02/12. Se o envio sair em 02/12 ou depois, conferir se o fim dos 6 meses (01/06/2027) e as datas montadas a partir de 01/12 precisam deslocar.
  - *Atualização 03/12:* destinatário definido: Diogo Cardoso (diogofmc@gmail.com, +351 910 190 776), da Associação Portuguesa de Jogadores de Poker (APJP), ainda em constituição segundo os materiais no Drive. Cadastro criado no CRM da Dash (Portugal). Falta enviar a carta (rascunho com a Karina em cópia) e, se o envio não for 02/12, ajustar as datas.
  - *Aberto em:* 2026-11-30

- [ ] **Social media automática: avisar a Karina do novo cronograma (27/11)** —
  as 21 tarefas abertas foram deslocadas +67 dias (início 15/01/2027, fim
  02/04/2027; antes 25/01/2027). Falta: (1) avisar a Karina; (2) conferir se
  as metas do Instagram (16 mil seguidores) e o calendário de posts que
  dependem do agente precisam de ajuste; (3) "Montar a postagem automática"
  (02/02/2027) tem partes finalizadas em 2026, vale a Karina rever.
  - *Onde:* Supabase `projetos` (`pj-v4-0114`). Backup:
    `bkp_projetos_2026_11_27_antes_social_media_auto`.
  - *Aberto em:* 2026-11-27

- [ ] **Tarefas em atraso da Isabela — pendências que sobraram (27/11)** —
  feito: Filipinas, Macau, Malásia, Singapura (prazos/cobranças) e background
  check do Justin Crespo (Equador/Panamá, histórico da tarefa do Equador).
  Falta: (1) Equador/Panamá: [feito em 27/11: background check e cobrança final
  finalizados] opcional: checar registros judiciais do Justin Crespo; (2) CRM
  (`members2`) de Filipinas, Macau, Malásia, Singapura, Equador e Panamá: não
  há registro com o nome do país como chave, decidir como lançar as interações;
  (3) Malásia: a tarefa "Confirmar sobre envio de documentação" da Isabela
  (04/12) cai antes da cobrança de 08/12, avaliar se uma substitui a outra;
  (4) Portugal "Aprovar com Karina envio de Obs Member letter" (17/11): carta é a
  mesma das Filipinas; rascunho no Gmail sem destinatário (sem e-mail dos
  contatos; só info@pokerpt.com) e sem anexo (adaptar o PDF para Portugal);
  confirmar com a Karina a associação, o Diogo Cardoso e a ligação com a PokerPT; (5) FPL&CO FR: background check feito em 27/11; pedir à federação o
  comprovante da mudança de endereço/diretoria e os estatutos assinados; (6) Irlanda
  Fotos/Links/Board (24/11); (7) itens antigos: CBTH "detalhador de tarefas",
  renomear "Enviar e-mail de convocação" no Programa de Excelência, Portugal
  background check. Marco do Observer Member das Filipinas: 02/03/2027.
  - *Onde:* Supabase `projetos` (`pj-cl-f14-p41`, `-p42`, `-p45`, `-p46`,
    `pj-mwj910l9cu67`).
  - *Aberto em:* 2026-11-27

- [ ] **Irlanda — acompanhar o Irish Poker Open (27/11)** — Links, Board e
  Fotos finalizadas pela Isabela em 27/11 (dados do Irish Poker Open). Falta:
  (1) confirmar com a Karina se o Open é o candidato da Irlanda (é evento
  comercial, com PokerStars e Paddy Power; o Irish Poker Tour é outra
  entidade); (2) as fotos de verdade: pedir autorização e arquivos a
  info@irishpokeropen.com (galeria: irishpokeropen.com/global-gallery); (3)
  enviar o rascunho para o Roberto; (4) razão social (talvez IPF
  Entertainment Ltd).
  - *Onde:* Supabase `projetos` (`pj-cl-f14-p18-s6`) e `members2` (Ireland).
  - *Aberto em:* 2026-11-27

- [ ] **Prospecção com a Isabela — conferir a 1ª rodada (`FEDS50`)** —
  guia `worker/instrucoes/prospeccao-federacoes.md` (23/11). Depois da 1ª
  sessão da Isabela (pesquisas a partir de 25/11), conferir com a Karina:
  qualidade da pesquisa e do ranking, se os e-mails seguiram as regras
  (Karina em cópia), se Projetos (`pj-cl-f14`, 13 países, `-s1-r1..r7`,
  `-s2-a1..a4`, `-s9`) e CRM (`members2`) foram gravados certo, e ajustar o
  guia se precisar.
  - *Em aberto:* UK sem datas nas tentativas até a Karina liberar o envio.
    Conferir se o aviso do Carinha no dia +21 ("Contatar a próxima opção")
    chega pra Isabela como esperado (1º caso: Morocco/Vietnam, 18/12).
    "Fazer reunião" com a Karina só no UK — se ela considerar outro país
    "grande do poker", trocar o responsável do `-s9`.
  - *Processo diferente:* os 13 países têm o processo novo (10 passos); os
    outros 57 da entrega seguem o antigo (decisão da Karina, opção 2).
  - *Onde:* guia + Supabase `projetos`/`members2`.
  - *Aberto em:* 2026-11-23

- [ ] **50 Federações — USA e UK (Karina, 20/10: "falaremos mais tarde")** —
  ficaram fora das mudanças de 20/10 (3ª): sem datas e sem a troca de
  responsáveis/aviso novo. USA está em "Apresentar a WPF" (em andamento),
  "é diferente"; UK bloqueado em "Buscar e contatar candidato". Os dois têm
  os passos de 20/10 (2ª) (s1-r1..r4, s4-c1..c6, com Karina) mas não o
  `s4-c7` nem "cobrança final". Conversar com ela antes de mexer.
  - *Onde:* Supabase `projetos`, entrega `pj-cl-f14`.
  - *Aberto em:* 2026-10-20

- [ ] **50 Federações — passos condicionais marcados Finalizado nos países
  já fechados (20/10)** — ao levar o processo novo pros 62 (Changelog
  20/10 2ª), os países já finalizados herdaram Finalizado em "Recontatar
  candidato", nas cobranças, em "Tirar o país do site" e "Reiniciar o
  processo de contato", mesmo sem isso ter acontecido. Perguntar à Karina se
  prefere Cancelado nesses passos (fica claro que não precisou).
  - *Também em aberto:* USA (em "Apresentar a WPF") e UK (bloqueado) ficaram
    sem datas; os 8 países em abertura têm datas só nas cobranças (país e
    "Coletar documentos" sem Início/Fim). "Receber a resposta" de Austria e
    Croatia vence em 02/11 (Finados) — é prazo do candidato, aprovado assim.
  - *Onde:* Supabase `projetos`, entrega `pj-cl-f14`, ids `…-s1-r4`,
    `…-s4-c1..c6`.
  - *Aberto em:* 2026-10-20

- [ ] **⭐ Carinha + Projetos — piloto com a Karina (no ar desde 14/10)** —
  Changelog 14/10. Falta, nesta ordem:
  1. **Karina testar:** "Ver agora" no WhatsApp (manhã de estreia), tocar
     cada botão até o "sim"; conferir na Dash o Histórico da linha.
  2. **Agenda:** Karina ativar a Google Tasks API no projeto Carinha e
     reconectar o Google (google.html) marcando "Tarefas". Conferir em
     `wpf_agente_google` que `escopos` tem `.../auth/tasks`; na rodada dos :35
     as tarefas em deadline aparecem com 🟡/🔴. Testar "concluída" →
     Finalizado na Dash.
  3. ~~Liberar pra equipe~~ **feito 14/10 18h20** (`{"todos": true}`) e
     pedido de reconexão enviado (Changelog 6ª). Conferir amanhã: Isabela,
     Leonardo e Roberto reconectaram (`wpf_agente_google.escopos` com
     `/auth/tasks`)? Leonardo e Roberto só leem o recado se tocarem "Ver
     agora" no template — se não, a Karina manda o link direto.
  - **20/10: Projetos liberada pra Isabela** (`PROJETOS_LOGINS`, Changelog
    18ª). Falta no Worker: mostrar "Ver na Dash" e o link `?pj=`/`?dia=` pra
    ela (hoje só admin). Leonardo e Roberto ainda não veem a guia.
  - **Decidir (antigo):** abrir a guia Projetos na Dash pra equipe (`PILOTO_LOGINS`)?
    Sem isso o "Ver na Dash"/pop-up do dia não funciona pra eles (botão
    escondido pra quem não é admin) e a linha `?pj=` também não abre.
  - ~~Abertura/fila "1/N"~~: substituídas pela conversa nova (21/10).
  - **Decidir:** tirar os comandos de teste da agenda (`pjComandoAgenda`)?
    A Karina não gostou do teste por comando (14/10, 18h15).
  - **Decidir:** mensagens do WhatsApp só com a ação (mãe só como contexto),
    igual à agenda? E o Fim de "Promover na Ásia" (09/10 < filha 30/10).
     A pergunta "é proposital?" de prazo em fim de semana vai pro
     responsável da tarefa (hoje só a Karina recebe as dela).
  - *Limites conhecidos:* (resolvido em 14/10, 3ª: a conversa também lê a
    Projetos pra quem está liberado; a equipe segue no Carinha antigo até
    liberar). (31/10: no fim de semana nada roda — e-mail do fds chega na segunda.) Tarefa que vence em fim de semana e já aparece no dia
    (ex.: entrou no amarelo) só ganha a pergunta "é proposital?" no dia
    seguinte. A mensagem leva o link da linha (`?pj=`), que só abre a
    Projetos pra quem está em `PILOTO_LOGINS` (hoje só a Karina).
  - *Painel do dia (14/10, 2ª):* Principais = as que o Carinha trouxe;
    Outras = demais abertas da pessoa (escolha do Claude, a Karina pode
    mudar). O painel mostra o nome da linha (o texto revisado do Carinha
    fica só no WhatsApp).
  - *Ideias:* fechamento do dia (19h) perguntando o que foi feito, usando os
    itens mostrados de manhã; a conversa livre passar a ler a Projetos.
  - *Onde:* `worker/whatsapp-bridge.js` (bloco "PROJETOS + AGENDA"),
    `worker/instrucoes/lembretes.md`, `wpf_agente_config`
    (`projetos_liberados`, `pj_estado_<tel>`).
  - *Aberto em:* 2026-10-14

- [ ] **Storyline nas outras entregas da Projetos (09/10)** — o Ladies
  Weekend 2026 foi reorganizado com storyline completo (Changelog 19ª). Fazer
  o mesmo nas outras entregas, **uma por vez, com proposta e perguntas antes**
  (regra em `organizacao-projetos.md`). Já mapeados os grupos por prefixo:
  Singapura (1.2), Armenia (1.4), Asia Nations Cup (6), SEO (8), "Adwords:"
  repetido (8.3), "No ar: país" (8.4.2 → agrupar por país).
  - Pendências do LW achadas na revisão: resolvidas em 09/10 (Changelog 20ª).
  - *Aberto em:* 2026-10-09

- [ ] **⭐ Resumo diário + fechamento do dia pra todos (aguarda a Karina LIBERAR)**
  — Pedido dela em 09/10 (15:01): quando ela liberar, **todas as pessoas**
  recebem de manhã um resumo do que precisa ser feito (sem nada = não recebe
  nada) e, no fim do dia, uma mensagem perguntando o que foi feito e o que
  não foi.
  - *Decisões dela (09/10, 15:09):* (1) o robô passa a ler a **Projetos**
    — a Tasks vai deixar de existir; (2) ação sem pessoa / faltando
    informação → mensagem pra Karina dizer de quem é, e o Claude preenche;
    (3) o check-in da manhã **fica** e vira o check-in das tarefas;
    (4) **não religar** Isabela/Leonardo/Roberto por enquanto.
    Regras de quando lembrar: **`worker/instrucoes/lembretes.md`** (as de
    09/10 foram substituídas pelas de 14/10; a manhã já está no ar pra
    Karina — ver item do topo; falta o fechamento das 19h).
    Falta: criar templates na Meta ("resumo_dia"/"fechamento_dia") pro fim do
    dia com a janela fechada; guardar "quando cada item foi mostrado"; cron
    das 19h. Só ligar quando ela liberar.
  - *Onde:* `worker/whatsapp-bridge.js` (`rodadaProativa`, crons em
    `worker/wrangler.toml`), `wpf_agente_pessoas`, Meta (templates).
  - *Aberto em:* 2026-10-09

- [ ] **Critério × tarefas: ligar e avisar "falta detalhar" (ideia, 09/10)**
  — Karina quis que, quando um tópico do Critério de conclusão não tiver
  tarefa que o confirme, o Carinha peça pra preencher a entrega e aponte que
  falta detalhar. Chegou a existir na ↗ (marcas ✓/◐/✗ + "Confirmado por" +
  ↗ laranja), mas ela preferiu a ↗ só com os números (09/10, 14:11) e a parte
  da ligação saiu. Fica a ideia pra retomar quando ela quiser.
  - *Contexto:* o robô não lê a Projetos (só `tasks2*`/`members2*`, ver
    `worker/whatsapp-bridge.js` ~linha 313); depende da decisão "o robô passa
    a ler `projetos`?". Aviso só pra responsável/Karina (REGRA DO ROBÔ).
    Código antigo da ligação: commit 0c3a492 (`abrirPopCriterio`, `criterioCheck`).
  - *Onde:* `index.html` bloco "PROJETOS"; Worker.
  - *Aberto em:* 2026-10-09

- [ ] **Projetos — etapa "Membros" acompanhar o CRM (ideia, 09/10)** — hoje
  as 41 tarefas "@País" da etapa "Membros" (entrega "50 Federações Membros 2")
  são uma foto do CRM em 09/10: país que virar Membro depois não entra, e
  país que deixar de ser Membro não sai. Ideia: a Dash conferir a etapa com o
  quadro *Membros - Federações* (status Membro) e criar/sinalizar a diferença
  (ex.: cria a tarefa do país novo; marca, sem apagar, a do que saiu).
  - *Contexto:* criadas por SQL em 09/10 (Changelog "09/10 (7ª)"), ids
    `pj-cl-mbr-01`..`41`. Decidir com a Karina: automático ou botão
    "atualizar com o CRM"; o que fazer com país que sai (cancelar? avisar?).
  - *Onde:* `index.html`, bloco "PROJETOS" + `membros2Bridge`; seções
    `projetos` e `members2` no Supabase.
  - *Aberto em:* 2026-10-09

- [ ] **⭐ Google de cada um — piloto com a Karina (no ar desde 12/10)** —
  tudo publicado (Changelog 12/10). Falta, nesta ordem, cada passo com OK:
  1. **Karina conectar e testar:** abrir karinabupp.github.io/wpf/google.html
     (ou o ícone "Meu Google" na Dash), conectar, mandar "oi" pro Carinha e
     testar agenda, um e-mail com "sim", um evento e salvar um anexo.
     Conferir em `wpf_agente_google` que a linha dela ficou `ativo = true`.
  2. Com o piloto ok, **desligar o script antigo do Gmail** dela
     (script.google.com → Acionadores → apagar). O Worker já ignora o script
     quando ela está conectada; apagar é só limpeza. Depois, dá pra tirar a
     rota `/gmail` e `worker/gmail-script.gs`.
  3. ~~Liberar a equipe~~ **feito 13/10** (`google_liberados` = todos);
     Karina manda o link google.html pra Isabela, Leonardo e Roberto.
     Karina já conectou (13/10). Até religar o Carinha deles (item abaixo), os e-mails deles são
     triados e guardados, mas o aviso só chega quando o Carinha voltar
     (avisos ficam pendentes em `wpf_agente_avisos`; aviso urgente imediato
     exige `proativo = true`).
  4. **Religar o Carinha da equipe** (item "Religar o Carinha pra Isabela,
     Leonardo e Roberto") — Karina: "só ao fim disso tudo".
  - *Ideias/limites conhecidos:* ler arquivo só lê Docs/Planilhas/
    Apresentações/texto (PDF e Word não); anexo grande (>~20 MB) pode falhar
    no Worker; agenda não avisa sozinha de evento novo/convite (só quando
    pedem) — se a Karina quiser, dá pra somar "convite sem resposta" e
    "reunião em 30 min" na rodada das :35; abertura 9h do BAIER (blocos no
    Calendar) pode usar esta conexão.
  - *Onde:* `worker/whatsapp-bridge.js` (bloco "Google da pessoa"),
    `index.html` (MEU GOOGLE), `google.html`, `wpf_agente_google`.
  - *Aberto em:* 2026-10-08 · publicado em 2026-10-12

- [ ] **Carinha — próximo passo depois do modo só e-mail (Karina, 13/10)** —
  14/10: feita a rotina nova da Projetos + agenda (item do topo), só pra
  Karina. Pra equipe, liberar por `projetos_liberados` (não precisa desligar
  `avisos_somente_email`: quem está liberado já sai do modo só e-mail).
  - *Atenção ao desligar:* há avisos antigos guardados que não são e-mail
    (Isabela 10, Karina 13, de 13/10). Decidir com ela se descarta antes, pra
    não chegar tudo de uma vez.
  - Roberto ainda não conectou o Google (sem e-mail pra avisar).
  - O texto do template da Meta diz "assuntos da Dash" mesmo quando é e-mail
    (template aprovado; trocar exige novo template na Meta).
  - *Onde:* `worker/whatsapp-bridge.js` (`somenteEmail`), `wpf_agente_config`.
  - *Aberto em:* 2026-10-13

- [ ] **Projetos — "Vídeo do Bill (CBTH e H2)" (aguarda a Karina)** — último
  parêntese da aba (Ladies Weekend). Perguntado em 13/10: CBTH e H2 viram
  tags de empresa ou duas sublinhas? Aplicar com o OK.
  - *Onde:* seção `projetos`, linha `pj-cl-lw-062`.
  - *Aberto em:* 2026-10-13

- [ ] **Apagar o rascunho `tmp_projetos_2026-10-13`** do `wpf_dashboard_data`
  (sobrou da reorganização de 13/10; apagar pede confirmação da Karina no
  Supabase). Backup `bkp_projetos_2026-10-13_antes_parenteses` fica.
  - *Aberto em:* 2026-10-13

- [ ] **Projetos — Formulário (aguarda a Karina)** — o botão + saiu do
  nome em 09/10 (a Checklist virou Subtarefa); volta só com o Formulário.
  O código do menu (`abrirMenuAnexo`) e da bolinha de atualizações segue
  no arquivo, pronto. Falta ela responder: (1) quem preenche — gente de fora por link
  ou só a equipe?; (2) que campos e como montar; (3) o que a bolinha conta
  (sugestão: respostas não lidas).
  - *Aberto em:* 2026-10-09

- [ ] **Projetos — citações (@) no nome: próximos detalhes (ideias, 09/10)**
  - Linhas antigas: as tags já marcadas não estão escritas no nome. Dá pra
    converter (ex.: "Stop do LW" + 📍 Chile → "Stop do LW em @Chile") — só
    com o OK dela, linha por linha ou em lote.
  - Feito em 09/10: fora da edição a citação já aparece azul e sem @. Na
    edição o @ ainda aparece (texto simples). Opção mais trabalhosa, se ela
    quiser: citação como bloco azul também durante a edição.
  - Criar cadastro novo direto pelo @ (pessoa/org que não existe) ainda
    não existe; hoje o @ sem cadastro fica só texto. O código do painel
    antigo de tags continua no arquivo, sem uso — dá pra reaproveitar ou apagar.
  - *Onde:* `index.html`, bloco "PROJETOS" (funções `mencoes*`).
  - *Aberto em:* 2026-10-09

- [ ] **Projetos — Próxima ação na tarefa (confirmar com a Karina)** —
  hoje a tarefa mostra "—"; ela não respondeu se preferia mostrar a
  própria tarefa. Também: a Próxima ação pula tarefa finalizada/cancelada,
  mas não pula Bloqueado nem respeita dependência — perguntar se deve.
  - *Aberto em:* 2026-10-09

- [ ] **Projetos — detalhes das subtarefas (09/10)** — subtarefa
  finalizada mostra a data "Finalizado" vazia (as que vieram da checklist
  não têm data). Código antigo da checklist (pop-up, célula) segue no
  arquivo sem uso: dá pra apagar numa limpeza, com OK.
  - *Aberto em:* 2026-10-09

- [ ] **Projetos — dependências: próximos (ideias, 09/10)** — (1) o
  Carinha/detalhador já tem `dependeDe` no formato; falta ele preencher ao
  criar sequências. (2) Próxima ação ainda não pula tarefa travada —
  perguntar se deve. (3) Depende de só aceita tarefa da mesma entrega.
  - *Aberto em:* 2026-10-09

- [ ] **Projetos — Nome numa linha só (ideia, 09/10)** — linhas ainda
  crescem com nome longo; dá pra fazer igual ao Critério (… e clicar
  expande). Só se a Karina quiser.
  - *Aberto em:* 2026-10-09


- [ ] **Projetos — as outras 7 das "11 novas federações"** — a etapa
  "Fechar 11 novas federações" (entrega "Chegar a 50 federações-membro") só
  tem 4 tarefas: Angola, Reino Unido, EUA e Mongólia (as que estavam na
  Tasks). A Karina passa as outras 7, e cada uma vira uma tarefa "Fechar a
  federação de X como membro".
  - *Aberto em:* 2026-10-08

- [ ] **Projetos — Wrap Up de 2026: responsáveis e prazos** — a entrega
  nova tem 9 tarefas sugeridas, sem responsável nem prazo.
  - *Aberto em:* 2026-10-08

- [ ] **Projetos — progresso pela checklist (ideia)** — tarefa com
  checklist mostra 0% até ser marcada como finalizada (ex.: Angola com 4 de
  5 passos feitos). Dá pra calcular o progresso da tarefa pela checklist.
  Só se a Karina quiser.
  - *Aberto em:* 2026-10-08

- [ ] **Apagar a tabela temporária `public._mig_projetos`** (Supabase) —
  usada só pra gravar a migração da Tasks pra Projetos em 08/10; já não
  serve. O `drop table` precisa de confirmação da Karina no conector e não
  foi confirmado. Está com RLS ligado (ninguém lê pela API). Rodar:
  `drop table public._mig_projetos;`
  - *Aberto em:* 2026-10-08

- [ ] **Projetos — o que fazer com a Tasks antiga** — a Projetos agora tem
  o conteúdo da Tasks (`tasks2`), mas a Tasks continua igual e o robô
  ainda lê `tasks2`. Decidir: a equipe passa a usar só a Projetos? A Tasks
  fica só leitura / sai do menu? O robô passa a ler `projetos`? Enquanto
  isso, mudanças numa não aparecem na outra.
  - *Aberto em:* 2026-10-08

- [ ] **Projetos — Bloqueios: proposta aguardando a Karina** — cada
  bloqueio teria: o que trava, quem destrava (pessoa/org), "cobrar em"
  (data que fica vermelha quando passa) e "resolvido" (em vez de apagar).
  Os bloqueios ficam nas etapas e tarefas, e a entrega mostra a soma.
  Sugerir o status Bloqueado, e o Detalhador preenche ao quebrar uma
  entrega. **Não construir antes do OK.**
  - *Onde:* `index.html`, bloco "PROJETOS" (`abrirPopBloqueios`,
    `bloqueios[]`); `worker/instrucoes/detalhador.md`.
  - *Aberto em:* 2026-10-08

- [ ] **Projetos — Carinha escrevendo no Histórico** (ideia, aguardando a
  Karina): o robô registraria no Histórico das linhas os pedidos que
  chegam por WhatsApp e e-mail (`registrar(e, texto, {tipo:"nota",
  canal, pediu})`). Faz parte das fases do robô; não fazer agora.
  - *Aberto em:* 2026-10-08

- [ ] **Guia Projetos — próximos passos** — publicada em 08/10 (Changelog
  5ª; Etapas e Tarefas na 6ª; Notion/Checklist/Histórico na 8ª). Falta: a Karina dizer se a **ordem das
  colunas** fica por navegador (hoje) ou vai pra nuvem; confirmar os limites das cores (7 dias / 3 atrasadas); a
  Karina dizer se a coluna **País** fica (ela pediu Pessoas e Orgs).
  Decidir se Projetos substitui a Tasks (piloto)/Gestão.
  - *Onde:* `index.html`, bloco JS "PROJETOS"; seção `projetos`.
  - *Aberto em:* 2026-10-08

- [ ] **LW 2027 — próximos itens** — os países a sondar a Karina e a
  equipe vão pôr na mão, na entrega "Captação de hosts" (decisão de
  08/10). "Buscar parceiro host" por enquanto não. Cada stop fechado →
  item "Stop do Ladies Weekend 2027" em "Stops fechados" (modelo de etapas
  no contexto das duas entregas; demanda `task-1791476194895`).
  - *Aberto em:* 2026-10-08

- [ ] **Pessoa com subcategoria ("Serviços")** — a Nina está no cadastro
  do piloto com `categoria: "Serviços"`, sem país. A Dash ainda não mostra
  nem filtra subcategoria de pessoa (Equipe / Serviços / Contatos…).
  Entra na tela de cadastro (fase 6 do BAIER, "CRM ligado às tags").
  - *Aberto em:* 2026-10-08

- [ ] **Frentes** — a Karina ofereceu explicar as frentes (Federações,
  Comitê = comitê feminino, Institucional, Marketing, Iniciativa).
  Perguntar o que cabe em cada uma e registrar na instrução do Detalhador.
  - *Aberto em:* 2026-10-08

- [ ] **Detalhador — fase 0 em uso (08/10)** — testar com demandas reais
  aqui nas sessões (instrução em `worker/instrucoes/detalhador.md`). A cada
  demanda: anotar o que a instrução não cobriu e ajustar o arquivo (com OK
  da Karina). As demandas feitas viram exemplos e casos de teste do
  Carinha na fase 3 do BAIER.
  - *Aberto em:* 2026-10-08

- [ ] **Guia Gestão (protótipo, 07/10)** — Karina olhar e dizer o que
  levar pro projeto. Hoje é isolada (dados só no navegador). Decidir: o
  modelo dela (Entrega › Item › Etapa + plano do dia) substitui a Tasks
  (piloto) ou as duas convivem? Se virar o caminho, ligar à nuvem e ao
  Carinha nas fases 2–5 do projeto BAIER.
  - *Aberto em:* 2026-10-07

- [x] **Religar o Carinha pra Isabela, Leonardo e Roberto** — feito 13/10
  (modo só e-mail). Pausado em
  07/10 (`proativo = false`). Quando a Karina liberar, rodar a "volta" de
  `sql/2026-10-07_pausa_mensagens_equipe.sql`.
  - *Aberto em:* 2026-10-07

- [ ] **Assistente da equipe (projeto do chefe, 06/10) — piloto na Dash** —
  projeto de assistente que transforma demanda vaga em entregas/etapas,
  planeja o dia em blocos com o Google Calendar e fecha o dia. Comparação e
  plano no doc "Assistente da equipe × o que já temos"
  (claude.ai/code/artifact/f67348f9-beca-42c0-8291-bae6467fcf37).
  - *Decisões da Karina (07/10):*
    1. Base continua na Dash (não vai pro Notion).
    2. Sem nível novo; renomear Projeto → **Entrega**, Entregável → **Item**,
       Tarefa → **Etapa**; Objetivo e Meta mantêm o nome. **Forms** deixa
       de ser tipo de linha (hoje `ehForms` na tarefa) e vira um formulário
       que se adiciona a uma etapa (confirmar: só etapa ou qualquer nível).
    3. Cada pessoa conecta o próprio Google (Gmail + Agenda) na Dash e
       recebe avisos do próprio e-mail/agenda. Todos são do Workspace da WPF
       (app interno; confirmar na doc do Google). **Substitui** as regras
       "e-mail só pra Karina" (21/09) e "Leonardo/Roberto só tarefas"
       (22/09) — mas só quando isso for aplicado.
    4. Ritual obrigatório, dias úteis: abertura 9h (no lugar do check-in
       9h25) e fechamento 19h.
    5. Resumo diário da equipe só pra Karina por enquanto (regra de 22/09
       segue valendo pra Isabela).
    6. Campos novos: obrigatórios só no Item (responsável, fim, critério de
       conclusão); "próxima ação" e "precisa de detalhamento" calculados;
       "depende de" e link de evidência opcionais; status novo
       **Aguardando** (quem destrava, desde quando, próximo retorno).
    7. Piloto só com a Karina, 2 semanas, demandas reais (uma WPF + Ladies
       Weekend 2026 da CBTH).
  - *Como aplicar:* **numa cópia isolada da Tasks** (como a Tasks 2),
    só depois portar pra Tasks real. Ordem: cópia com nomes/campos →
    semana 1 (detalhamento + fechamento 19h) → conexão Google → semana 2
    (abertura 9h com agenda) → Tasks real + equipe. Cada passo com OK.
  - *Metodologia BAIER (07/10, Karina): o projeto todo passa letra a letra,
    sem criar nada no banco até as 5 letras serem aprovadas.*
    **B (aprovado 07/10):** plano do dia, blocos e fechamento em tabelas
    próprias (`wpf_agente_planos`, `wpf_agente_blocos`,
    `wpf_agente_fechamentos`, 1 linha por pessoa/dia); bloqueio atual na
    etapa + histórico em `wpf_agente_bloqueios`; modelos de rotina numa
    seção da Dash, editáveis na tela; tokens Google em `wpf_agente_google`
    (trancada, só o robô lê, nunca na Dash); **CRM entra agora** como fonte
    (contato/empresa ligado à etapa, interações); **áudio no WhatsApp
    entra**. Entradas: tarefas, WhatsApp, Gmail, Calendar, Read AI, Slack,
    CRM, formulários, KPIs.
    **Tags (aprovado 07/10):** linha nenhuma é mais país/pessoa/estado/
    empresa; o trabalho é o nome e o resto vira tag. Toda linha tem
    Responsáveis + tags de **Pessoas** (equipe e contatos do CRM, com visual
    diferente pra cada), **Lugares** (WPF só países, CBTH só estados) e
    **Empresas**, várias de cada. **Pessoa existe por si** e pode ser ligada
    a um ou mais países/estados (o contato deixa de morar dentro de um país
    do CRM). Uma coluna única "Tags" (chips por tipo) no lugar de País.
    Linha de baixo herda as tags de cima (clarinhas) e soma as próprias.
    Linhas que hoje são país/pessoa: o Carinha propõe em lote nome novo +
    tags, Karina aprova. CRM e Avisos Gerais passam a ler as tags de lugar.
    **A (aprovado 07/10):** um Carinha conversa (piloto) e chama 7
    especialistas — Detalhador, Planejador, Acompanhador, Fechamento,
    Triagem, Resumo, Redator; conectores em código: WhatsApp, transcrição
    de áudio, Gmail (ler e enviar por pessoa), Google Calendar,
    Dash/Supabase, CRM, Read AI, Slack. Haiku: Carinha, Acompanhador,
    Triagem, Fechamento; Sonnet: Detalhador, Planejador, Resumo. Redator
    **envia** o e-mail depois do "sim". CRM: o Carinha **propõe** registrar
    a interação. Áudio **sem custo**: Workers AI do Cloudflare
    (`@cf/openai/whisper-large-v3-turbo`, ~47 neurons/min; 10 mil neurons
    grátis por dia ≈ 200 min/dia; acima disso falha no plano Free, não
    cobra). Tags: Detalhador e Triagem sugerem; conector do CRM cria
    pessoa/empresa nova com "sim".
    **I (aprovado 07/10):** instruções em `worker/instrucoes/` (1 arquivo
    por agente) + espelho num doc pra Karina aprovar; estrutura fixa
    (objetivo, entradas, pode/não pode, saída JSON conferida pelo código,
    exemplos) + 6 regras comuns; bateria de casos por agente (os 8 do doc
    do chefe + nossos) rodando com a IA antes de publicar. Persona igual à
    de hoje. Planejador: 9h–19h, almoço 12h–13h, 20% livre. Fechamento:
    aviso às 18h e fechamento às 19h (sem resposta → fica pra abertura).
    Acompanhador: cobrança no máx. 1x/dia, no "próximo retorno". Redator:
    e-mail sai da conta e com a assinatura de quem pediu; o que não é de
    ninguém pode sair "do Carinha" (falta decidir a caixa dele). Resumo pra
    Karina às 19h30.
    **E (aprovado 07/10):** dias úteis — 9h abertura (Planejador, blocos
    no Calendar com "sim"); 9h30–18h Triagem e Acompanhador; Detalhador e
    Redator a qualquer hora; 18h aviso do fechamento; 19h fechamento; 19h30
    Resumo pra Karina. Item vago: Detalhador pergunta **na hora**. Segunda:
    tudo normal (abertura e avisos). Reuniões seg/qua/sex 10h: seg = WPF
    (Isabela repassa a Tasks da WPF), qua = livre (assuntos em andamento),
    sex = CBTH (Isabela repassa a Tasks da CBTH); Resumo prepara a pauta de
    cada uma. E-mail "do Carinha": apelido gratuito ligado à conta da
    Karina (respostas caem pra ela).
    **R (aprovado 07/10):** 7 telas na Dash, só pra Karina no piloto,
    nesta ordem: Tasks (piloto) com Tags, Aguardando, Meu dia (+ agenda
    "Planejamento"), Painel da gestora (com os indicadores do piloto), Pauta
    (só Karina; também no WhatsApp), CRM ligado às tags, Histórico do
    Carinha. Empresas existem por si, como as pessoas.
    **Custo mínimo (Karina, 07/10):** tudo que é regra em código; Haiku em
    todos os agentes, Sonnet só de reserva com teto diário (substitui o
    Sonnet fixo do A). Estimativa ~US$ 3/mês no piloto, ~US$ 10/mês com 4.
    **Projeto completo, com 8 fases de construção:** doc "Assistente da
    equipe — projeto em BAIER"
    (claude.ai/code/artifact/0c3c2576-d277-4bca-95a7-5523989c473c).
    Aguardando a aprovação do doc pra começar a fase 1.
    **Fase 1 (07/10):** tags e cadastro único no ar; reorganização em lote
    da WPF no ar. **Falta:** CBTH (reorganizar depois, junto com os estados
    duplicados dentro do mesmo agrupador); tela pra editar o cadastro
    (lugares de uma pessoa/empresa) — vem com "CRM ligado às tags" (fase 6).
  - *Passo 1 feito (07/10):* aba Tasks (piloto) no ar (Changelog 07/10).
    Karina usar e dizer o que ajustar. Faltou da lista: "depende de" só
    entre etapas do mesmo Item; tirar um formulário anexado não tem botão
    (só apagando o formulário); no piloto não há "Recarregar da Tasks real"
    (pra recomeçar: apagar `tasksPiloto*` no Supabase + `wpf_tasksp_*` no
    navegador).
  - *A decidir no passo 2:* o Carinha lê só `tasks2*`; pra pilotar com
    dados reais, ou aponta o Carinha pra cópia (`tasksPiloto*`), ou porta
    antes.
  - *Onde:* `index.html` (Tasks), `worker/whatsapp-bridge.js`, Google Cloud
    (app OAuth interno do Workspace WPF).
  - *Aberto em:* 2026-10-07

- [ ] **Plano "Settings e Carinha" — etapas 2 a 7** — plano de 25/09
  (PDF da Karina). Etapa 1 (Settings) feita. Falta:
  2. Acesso por empresa travado no banco (política de `wpf_dashboard_data`
     pela empresa da seção) — depois da etapa 1 no ar.
  3. + Ação › Escrever e-mail (só WPF; interação registrada automática) —
     depende da Karina reinstalar o script do Gmail com envio e criar
     `GMAIL_ENVIO_URL` + código no Cloudflare.
  4. + Ação › Mandar mensagem (abre o WhatsApp da Karina).
  5. + Ação › Pesquisar — depende de recarga do crédito da Anthropic.
  6. Caixinha "Próximo passo". 7. Chat do Carinha com o contexto da tela.
  - *Decisões que faltam:* assinatura dos e-mails (nome, cargo, telefone;
    alguém em cópia?) e teto de pesquisas por dia (sugestão: 20).
  - *Onde:* `index.html`, `worker/whatsapp-bridge.js`, `worker/gmail-script.gs`
  - *Aberto em:* 2026-09-25

- [ ] **Ligar o bloqueio das permissões** — a Settings grava, mas
  `PERMISSOES_LIBERADAS_PARA_TODOS = true` e `colabCan()` ainda lê as
  permissões antigas (seção `users`). Pra ligar: `colabCan()` passa a ler
  `currentUser.permissoes` (padrão do papel quando a chave falta), cada item
  do `CATALOGO_PERMISSOES` ganha a trava na tela (vários ainda não têm:
  editar nome, restaurar histórico, CRM), empresas "Resp."/"Acesso" passam
  a filtrar responsáveis e seções, e a constante vira `false`. Só com o OK
  da Karina, depois de ela configurar cada pessoa.
  - *Onde:* `index.html` (`colabCan`, `CATALOGO_PERMISSOES`)
  - *Aberto em:* 2026-09-25

- [ ] **Conferir a Dash no celular com dados reais** — a versão de celular
  (25/09) foi testada sem login; olhar Tasks cheia (rolagem de lado, Nome
  preso), CRM/planilha, Carinha e pop-ups num celular de verdade.
  - *Onde:* `index.html`, bloco `@media (max-width: 760px)`
  - *Aberto em:* 2026-09-25

- [ ] **"Restaurar" do Histórico da Tasks volta a seção inteira** — em
  24/09 19:40 alguém restaurou a CBTH pra 22/09 e desfez dois dias de
  trabalho (ver Changelog 5ª de 24/09). O botão restaura TUDO, não só o que
  sumiu. Ideia: avisar no botão ("desfaz tudo que foi feito depois de
  dd/mm") ou trocar por "trazer de volta só as linhas que sumiram".
  Também: conferir com a Karina/Isabela se o "Projeto Social Media LW
  2026" (21/09) e o "Ladies Weekend 2026" (23/09) são duplicados.
  - *Aberto em:* 2026-09-24

- [ ] **CSS das abas que saíram** — o código e o HTML de Geral, Goals, Tasks
  antiga, Members, Committee, Social, Slack e Settings saíram em 24/09; o
  CSS delas (~uns 100 KB) ficou, por segurança (classes compartilhadas).
  Dá pra limpar numa sessão calma, com os testes visuais.
  - *Aberto em:* 2026-09-24

- [ ] **Voltar versão do dashboard (sem tela)** — a tela de backup/versões
  (Settings) saiu em 24/09. As versões continuam sendo guardadas
  (`historicoGeral` na nuvem, 1 a cada 30 min, até 10) e a Tasks tem o
  Histórico dela. Pra restaurar CRM/usuários: pelo conector do Supabase,
  copiar `historicoGeral[i].data.<seção>` pra seção (guardar cópia antes,
  como em 24/09).
  - *Aberto em:* 2026-09-24

- [ ] **Apagar as cópias `bkp_*_2026-09-24_*`** (1858_estragado, 1940_restaurar_antigo, antes_restauro) do
  Supabase quando a Karina confirmar que o CRM restaurado está certo.
  - *Aberto em:* 2026-09-24

- [ ] **Lista de responsáveis: "Leonardo Martins"** — a lista de usuários
  (seção `users`) tem "Leonardo Martins" e "Leonardo Cavarge"; o login
  `leonardo` é o Cavarge. Se o Martins for resto, tirar da seção `users`.
  - *Aberto em:* 2026-09-24

- [ ] **Isabela: F5 e conferir** — depois da correção de 24/09 (Changelog,
  2ª de 24/09). Ela dá F5; se o rodapé mostrar "navegador sem espaço", a
  Dash continua salvando na nuvem, mas vale limpar dados do site no Chrome
  dela. Conferir no bloco Aumentar alcance da marca (CBTH) se falta algo
  além do Ladies Weekend 2026 restaurado — o que foi criado no dia 24 e se
  perdeu não tinha cópia na nuvem (talvez no Histórico local dela).
  Olhar o log do Supabase nos próximos dias: não devia mais aparecer
  `statement timeout` em `wpf_dashboard_data`.
  - *Aberto em:* 2026-09-24

- [ ] **Salvar só a linha editada (não a seção inteira)** — ideia da
  Karina, aprovada como próximo passo. Hoje cada envio leva a seção inteira
  (Tasks da CBTH ~190 KB); o timeout vinha dos históricos (resolvido), mas
  mandar só a linha mudada é o certo a longo prazo: envio mínimo e menos
  chance de uma pessoa atropelar a outra. Exige função no banco que aplica
  a mudança na seção (ex. RPC com jsonb) e trocar o envio da sincronização.
  Sessão dedicada.
  - *Aberto em:* 2026-09-24

- [ ] **Apagar a cópia `bkp_tasks2__cbth_2026-09-24_antes_restauro`** do
  Supabase quando a Karina confirmar que a restauração ficou certa (é só
  uma cópia; nada lê essa seção).
  - *Aberto em:* 2026-09-24

- [ ] **Todo mundo dar F5 depois do CRM de 24/09** — publicado (commit
  `b96665c`). Quem ficar com a Dash antiga aberta devolve as colunas antigas
  de contato — a migração refaz sem duplicar, mas os tipos de empresa novos
  só voltam pra nuvem quando alguém com a versão nova salvar algo no CRM.
  - *Aberto em:* 2026-09-24

- [ ] **Sessão aberta sem o repo nas fontes não publica direto** — em
  24/09 o push voltou a dar `not in this session's authorized repository
  set` (o token funciona; depende de a tarefa ser aberta com
  `karinabupp/wpf` como fonte — não contornar). Caminho que funcionou:
  o **Chrome da Karina** pela extensão Claude in Chrome (logado como
  karinabupp) → `github.com/karinabupp/wpf/upload/main` (ou `/upload/main/claude`),
  `file_upload` do arquivo que a sessão entregou, commit, e conferir o
  sha256 do raw no repo. O navegador embutido do app **não** está logado
  no GitHub.
  - *Aberto em:* 2026-09-24

- [ ] **Tipos de empresa: só dá pra acrescentar** — "+ Novo tipo…" cria;
  renomear ou apagar um tipo não tem tela (fica em `tiposEmpresa` no pacote
  `members2`/`members2__cbth`). Se pedir: um gerenciador igual ao de áreas
  da Tasks (dois cliques, mostra quantas empresas usam).
  - *Aberto em:* 2026-09-24

- [ ] **Equipe nas pessoas da interação vem da lista de usuários**
  (`usersList`, a de Settings) — hoje aparecem "Leonardo Martins" e
  "Leonardo Cavarge". Se um for resto, tirar da lista ou filtrar pelos
  nomes da `wpf_acesso`.
  - *Aberto em:* 2026-09-24

- [ ] **Robô (agente) e as interações do CRM** — o agente lê `members2*`,
  então já "vê" contatos, empresas e interações no JSON, mas nada foi
  feito pra ele usar isso (ex.: "qual foi a última conversa com a
  Rússia?", registrar interação pelo WhatsApp). Ideia pra depois.
  - *Aberto em:* 2026-09-24

- [ ] **Bolinha do Carinha tapa o "+ Coluna" da planilha do CRM** (canto
  inferior direito, só pra login `karina`). Dá pra arrastar a bolinha, mas
  vale mudar a posição inicial dela ou subir a barra da planilha.
  - *Aberto em:* 2026-09-24

- [ ] **Robô: reuniões (Read AI) na regra de 22/09** — a regra da Karina
  lista pra ela "as dela + Slack + e-mail"; os avisos de itens de reunião
  (e de sistema) continuam indo pra admin. Confirmar com ela se ficam.
  - *Aberto em:* 2026-09-22

- [ ] **Aviso de mudança de datas em massa** — Karina perguntou (22/09) se
  o robô avisa quando alguém muda muitas datas. Proposta: a Dash registra
  quem mudou cada data; o robô junta (ex.: 5+ prazos da mesma pessoa em 1h).
  Pendente: pela regra de 22/09, aviso sobre tarefas dos outros só quando
  ela pedir — precisa ela dizer se isso é exceção. Faltam também as 3
  escolhas (limite, só Fim ou Início também, de quem).
  - *Aberto em:* 2026-09-22

- [ ] **Slack: conferir o 1º aviso de verdade** — publicado em 22/09
  (Changelog, 7ª). Mandar uma mensagem num canal onde o bot está e ver se
  chega no WhatsApp em até ~5 min, com os botões Criar tarefa / Ver
  mensagens / Já vi. Se não chegar: conferir se a ponte ainda grava em
  `wpf_slack_messages` (a última era de 19/09) e o marcador
  `slack_visto_<tel>` em `wpf_agente_config`.
  - *Aberto em:* 2026-09-22

- [ ] **Robô: repetir a pergunta do print** — depois de 22/09 (Changelog,
  2ª de 22/09): Karina manda "Tem alguma tarefa minha em deadline hj? Ou
  late?" e confere que ele responde só as dela e cita a equipe com nome.
  - *Aberto em:* 2026-09-22

- [ ] **Presença: conferir com duas pessoas de verdade** — publicada em
  21/09 (Changelog, 14ª). Testada só com canal simulado. Se as bolinhas não
  aparecerem: console do navegador ("presença: CHANNEL_ERROR") e logs do
  Realtime no Supabase; conferir as 2 regras em `realtime.messages`.
  Opcional (endurecer): Supabase → Project Settings → Realtime → desligar
  "Allow public access" (a Dash não usa canal público).
  - *Aberto em:* 2026-09-21

- [ ] **Robô: conferir os avisos novos na prática** — publicados em 21/09
  (Changelog, 12ª). Olhar nos próximos dias: se está avisando pouco demais
  (as réguas: atraso "recente" = 2 dias úteis; Deadline só hoje/amanhã com
  3+ abertas); se os rascunhos do "Falar com X" soam bem; se o "Já vi,
  deixa comigo" está escondendo algo que devia voltar. Ajustes são nas
  constantes do bloco "Avisos (regras revistas em 21/09)".
  - *Não feito:* avisar a Karina quando a pessoa toca "Já vi" num recado.
  - *Aberto em:* 2026-09-21

- [ ] **Login: todos trocarem a senha provisória** — Karina já trocou e
  testou (21/09). Isabela, Leonardo e Roberto: F5 na Dash, e-mail do
  trabalho + senha provisória, senha nova. Conferir em `wpf_acesso`
  (`precisa_trocar_senha = false` pros 4).
  - *Aberto em:* 2026-09-21

- [ ] **Opcional: proteção contra senha vazada no Supabase** — aviso do
  próprio Supabase (Authentication → Sign In / Providers). Pode ser recurso
  só de plano pago. Também opcional: mínimo de 8 caracteres no Auth (a Dash
  já exige 8).
  - *Aberto em:* 2026-09-21

- [ ] **Planilha de Marketing é pública** — a Dash lê a planilha do Google
  como CSV público (link "qualquer pessoa"), e o ID está no `index.html`
  público. Risco baixo (são KPIs), mas qualquer um lê. Fechar exigiria a
  Dash ler por outro caminho (ex. o robô copiar pro Supabase).
  - *Onde:* `index.html`, leitura `gviz/tq?tqx=out:csv`.
  - *Aberto em:* 2026-09-21

- [ ] **Agente: todo mundo mandar o primeiro "oi" + template aprovado** —
  o check-in diário (21/09) só alcança quem já falou com o robô (janela
  aberta). Isabela, Leonardo e Roberto precisam mandar uma mensagem pro
  número do robô uma vez. Conferir a aprovação do template `aviso_dash`
  na Meta (sem ele, janela fechada + assunto = espera).
  - *Aberto em:* 2026-09-17 · *revisado em:* 2026-09-21

- [ ] **Agente: aba Tasks antiga e históricos ficaram de fora** — por
  decisão de custo (21/09) o agente lê só `tasks2*` e `members2*`. Se um dia
  quiser "o que mudou esta semana" com mais alcance, dá pra resumir os
  históricos em código antes de mandar. Nada a fazer agora.
  - *Aberto em:* 2026-09-21

- [ ] **O que só a Karina consegue fazer (nas próximas sessões)** — desde
  18/09 o Claude publica o **Worker** sozinho (push em `worker/` dispara o
  GitHub Actions) e roda SQL pelo **conector do Supabase** (conta certa
  conectada em 18/09). Continua só com a Karina:
  - *Cloudflare:* criar/editar os segredos do Worker.
  - *Meta:* aprovar template, mexer em número/verificação.
  - *Aberto em:* 2026-09-17 · *revisado em:* 2026-09-18

- [ ] **Sync: mesmo campo da mesma linha editado ao mesmo tempo** — continua
  valendo o último a gravar naquele campo.
  - *Contexto:* limite aceito na proposta de 15/09. Resolver 100% exige
    Supabase Realtime ou uma linha por tarefa na tabela (hoje é uma linha
    por seção). Só vale se isso aparecer na prática.
  - *Onde:* `index.html`, `juntarNo`.
  - *Aberto em:* 2026-09-15

- [ ] **Ctrl+Z da Tasks 2 depois de uma atualização vinda de outro PC** — a
  pilha de desfazer guarda retratos da tabela; desfazer depois que chegou
  uma edição de outra pessoa pode trazer de volta o estado anterior dela.
  - *Contexto:* observado ao ler o código em 15/09, **não testado nem
    corrigido**. Caminho provável: limpar a pilha de desfazer quando
    `aplicarDaNuvem` trouxer `tasks2`.
  - *Onde:* `index.html`, Tasks 2 (snapshot de desfazer) + `aplicarDaNuvem`.
  - *Aberto em:* 2026-09-15

- [ ] **Uma sessão por vez mexendo na Dash** — em 11/09 duas sessões
  implementaram o mesmo pedido (arrastar pra baixo) em paralelo, de jeitos
  diferentes, e uma teve que substituir a outra.
  - *Contexto:* as sessões não se enxergam. Sugestão: antes de começar,
    toda sessão roda `git fetch` e compara com o HEAD que leu no início; e
    Karina evita abrir duas tarefas pro mesmo pedido. (15/09: mais um commit
    sem Changelog, `7b718a8`.) Também vale: as
    sessões que publicaram entre 01/09 e 11/09 **não registraram nada neste
    Changelog** (o histórico delas está só nas mensagens de commit do repo).
  - *Onde:* processo de trabalho.
  - *Aberto em:* 2026-09-11

- [ ] **Bug: "Colar aqui" não abre a linha que recebeu as cópias** — a
  intenção do código é expandir o destino pra mostrar o que chegou.
  - *Contexto:* no handler do `#tasks2-bulk-colar` está
    `tasksExpanded[alvo.id] = true`, mas `tasksExpanded` é um `Set`; o
    certo é `tasksExpanded.add(alvo.id)`. A cópia funciona, só não abre a
    linha. Achado em 11/09, **não corrigido** (fora do pedido; precisa de OK).
  - *Onde:* `index.html`, bloco Tasks 2, listener de `tasks2-bulk-colar`.
  - *Aberto em:* 2026-09-11

- [ ] **Decidir se o rascunho vira a versão oficial ou é descartado** — a aba
  Tasks 2 é código duplicado; quanto mais tempo ela viver, mais ela diverge
  da aba Tasks original.
  - *Contexto:* a duplicação total foi escolha consciente (isolamento máximo).
    Quando as mudanças do rascunho estiverem aprovadas, o caminho é portar as
    diferenças pra aba Tasks e **remover** o bloco Tasks 2 inteiro — os cinco
    pontos de inserção estão documentados no Changelog de 31/08. **Atenção:**
    a coluna Projeto inteira (chip, select, `projetosData`, gerenciador) só
    existe no rascunho; portar significa levar isso junto, incluindo a chave
    de localStorage e a decisão de sincronizar ou não com a nuvem.
  - *Onde:* `index.html`, blocos `tasks2-*` e o bloco JS "TASKS 2".
  - *Aberto em:* 2026-08-31

- [ ] **A coluna Projeto não sincroniza com a nuvem** — hoje `projetosData`
  vive só no `localStorage` deste navegador.
  - *Contexto:* é consequência correta do isolamento do rascunho (nada de
    `scheduleCloudSave`), mas na hora de virar oficial isso precisa de
    decisão: os projetos vão pro payload do Supabase junto com o resto? Se
    sim, precisam entrar no `loadFromCloud`/save e ganhar tratamento de
    conflito, senão dois navegadores criam listas divergentes.
  - *Nota de 11/09:* pelo histórico do repo, o Tasks 2 passou a sincronizar
    com a nuvem (commit `86cb0c1`, "Sync Tasks 2 and Members 2 to the
    cloud") e a coluna virou "Área". Conferir numa próxima sessão se este
    item ainda vale.
  - *Onde:* `index.html`, `PROJETOS_STORAGE_KEY` / `saveProjetosData()`.
  - *Aberto em:* 2026-09-01

## Observado, sem ação necessária agora

- **Workers na conta Cloudflare (21/09):** `wpf-whatsapp-bridge` (robô,
  repo `worker/`), `wpf-slack-bridge` (Slack, repo `worker-slack/`, rotas da
  Dash exigem login), `operations` (espelho do GitHub Pages). Apagados em
  21/09: `wpf-whatsapp-webhook` (robô antigo, com `/send` aberto) e
  `yellow-smoke-f7d6` (IA da Social, aberto pra qualquer um — a IA da
  Social ficou desligada na Dash; religar = recriar o Worker trancado).

- **Dados do Agente de Gestão (WhatsApp), pra não caçar de novo.** App ID
  `1138081025211466`; número do robô `+55 11 97261-7434`; Phone Number ID
  `1414890888363584`; WABA ID `1758272028835115`; Worker
  `wpf-whatsapp-bridge` em `wpf-whatsapp-bridge.worldpokerfederation.workers.dev`;
  tabelas `wpf_whatsapp_messages` e `wpf_agente_pessoas`; página
  `karinabupp.github.io/wpf/privacy.html`. Segredos ficam **só** no Worker
  (inclusive a secret key do Supabase e a chave da Anthropic). Crédito da
  Anthropic: US$ 10 em 17/09. (17/09)

- **Avisos Gerais guarda status manuais que não aparecem mais.** Desde
  16/09 o quadro é calculado da Tasks; os status escolhidos à mão antes
  continuam em `statusPorQuadro["avisos-gerais"]`. Se um dia voltar a ser
  manual, eles reaparecem. Dá pra limpar, mas só com OK. (16/09)

- **Inicialização salva antes da nuvem carregar.** Ao abrir a página, o
  código de seeds/migrações chama `scheduleCloudSave` ~5 vezes, e a
  inicialização do mapa grava federações logo depois da carga. Desde 15/09
  o envio espera a primeira carga dar certo, então isso não sobe mais dado
  de exemplo; mas essas gravações de inicialização continuam existindo.

- **`versaoUtil` pode travar o histórico geral.** Se a versão mais recente
  guardada tiver uma seção crítica com itens e o estado atual tiver essa
  seção vazia (ex. metas de exemplo → nuvem sem metas), nenhuma versão nova
  é guardada até isso mudar. Visto nos testes de 15/09 e contornado na
  migração; a regra em si não foi mexida. (15/09)

- **"Hoje" do Deadline e do Late é em UTC.** `todayISO()` usa
  `toISOString()`, então depois das 21h em São Paulo o dashboard já
  considera o dia seguinte (uma tarefa pode virar Late/Deadline 3h antes).
  Já era assim com o Late; o Deadline só seguiu a mesma régua. Corrigir é
  trocar `todayISO` pra data local — mexe também na aba Tasks original,
  então precisa de OK. (11/09)

- **Seletores no Safari antigo.** A lista de Status/Área/País abre via
  `showPicker()`. Em navegador sem esse recurso o seletor abre como antes,
  mas aí não dá pra *começar* uma seleção arrastando em cima dele (dá pra
  começar em outra célula e passar por cima). (11/09)

- **Os tons de roxo dos projetos ficaram órfãos.** Em 01/09 o chip virou
  cinza único e `tomDoProjeto()` passou a ignorar a fila. `PROJETO_TONS` e o
  campo `p.tom` continuam no código de propósito — voltar às cores é
  literalmente desfazer um `return`. Efeito colateral que existia e sumiu
  junto: depois de excluir um projeto, o próximo criado podia repetir a cor
  de um existente (o tom vinha de `projetosData.length % 8`). Se um dia as
  cores voltarem, esse bug volta com elas — a correção é pegar o próximo tom
  livre em vez do próximo da fila.

- **O bloco Tasks 2 fica no fim do `<script>`.** Isso significa que qualquer
  erro síncrono anterior no script mata a aba Tasks 2 junto. Confirmado de
  novo em 01/09, e dessa vez sem stub: no ambiente de teste a CDN não é
  alcançável, o `d3 is not defined` estoura, e a aba Tasks 2 simplesmente não
  renderiza (a Tasks original renderiza, porque o init dela vem antes). Em
  produção o d3 carrega normal, então não é um problema real — mas se um dia
  a dash ficar sem CDN, é a primeira coisa a quebrar. **Para testar o Tasks 2
  em ambiente sem rede:** servir d3/topojson/chart.js do `node_modules` via
  `page.route` do Playwright, apontando pras URLs da jsdelivr. (Usado de
  novo em 11/09 com `playwright-core` + Chromium de `/opt/pw-browsers`.)

- **`renameAssigneeEverywhere` / `removeAssigneeEverywhere` não tocam o
  rascunho.** Renomear ou apagar um usuário em Settings atualiza as tasks
  reais e deixa o rascunho com o nome antigo. É consequência esperada do
  isolamento; o botão "Recarregar do original" resolve.

---

## Concluídos

- [x] **Gravação em `tasksPiloto` pelo conector** — resolvido em 08/10
  (4ª): os cancelamentos não chegaram no banco; o conector grava (UPDATE
  de teste e a reestruturação do LW 2027 passaram). Se voltar a cancelar,
  conferir se o pedido de aprovação do Supabase apareceu pra Karina.

- [x] **Limpeza da Dash (24/09)** — saíram do código Geral, Goals, Tasks
  antiga, Members, Committee, Social, Slack e Settings; metas automáticas
  leem do Marketing; KPIs de federações contam do CRM; históricos leves.
  Ver Changelog 24/09 (3ª/4ª).

- [x] **Daily Digest desligado** — Karina cancelou no Google em 21/09.

- [x] **Login de verdade na Dash (Supabase Auth)** — feito em 21/09 (ver
  Changelog, 11ª). Dash, Slack e respostas de formulário só pra equipe
  logada; senhas antigas apagadas do banco e dos navegadores.
- [x] **Agente: primeiro teste de verdade no WhatsApp** — Karina testou em
  21/09: tudo certo.
- [x] **Agente: Read AI (renovação do token) e script do Gmail** —
  confirmados pela Karina em 21/09.
- [x] **Trocar o token do GitHub das instruções** — feito em 21/09
  (fine-grained, só `karinabupp/wpf`, Contents + Workflows); o antigo foi
  revogado. As sessões publicam direto com ele.
- [x] **De onde vem `operations.worldpokerfederation.workers.dev`** — é um
  Worker que só espelha o GitHub Pages (`karinabupp.github.io/wpf/`). Tudo
  que é publicado no repo chega lá. (21/09)
- [x] **Liberar escrita no repo** — resolvido: o token novo publica direto
  (21/09).

- [x] **Publicar a correção do abrir/fechar com filtro (16/09)** — commit
  `06e64b8` publicado, sha256 `d8eba116…7698` confere, Pages `built`.

- [x] **Publicar a correção de sincronização (15/09)** — commit `1aacd4c`
  publicado direto desta sessão, sha256 `516c5d37…c6e9` confere, Pages
  `built`. Pendência fora do código: todo mundo dar refresh na Dash.

- [x] **Subir o `index.html` de 11/09 no GitHub** — feito por Karina:
  commit `4edaea3` ("Add files via upload"), sha256 do `index.html` no repo
  confere com o entregue (`b0b475d9…28e5`). Contém as 4 mudanças do dia.

- [x] **Subir o `index.html` da sessão de 01/09 no GitHub** — superado: o
  repo já está muitos commits à frente (HEAD `a943bd5` em 11/09).

- [x] **Subir o `index.html` com a aba Tasks 2 no GitHub** — feito; o HEAD
  `c175538` já contém a aba.

- [x] **Definir acesso ao repositório no GitHub** — resolvido parcialmente em
  2026-08-31: o token do projeto dá **leitura** (clone/ls-remote funcionam) no
  `karinabupp/wpf`. A parte de escrita virou item próprio acima.
