# Changelog — WPF Dash

Registro de todas as alterações feitas no dashboard. Atualizado ao final de
toda sessão em que algo for alterado.

**Formato de cada entrada:**

- **Data** — dia da sessão
- **O que mudou** — descrição objetiva da alteração
- **Onde** — arquivo, aba ou componente afetado
- **Por quê** — motivo/contexto da mudança

---

## 23/12/2026 — 2027: projeto Comitê Feminino e porcentagem pela meta

Pedido e OK da Karina (viu a prévia v6 e mandou publicar). Código (`index.html`) e dados (seção `projetos_2027`).

- **Porcentagem = meta, não tarefas:** o número grande de cada projeto, o do menu e a barra de cada objetivo mostram o resultado (federações ou territórios fechados). Tarefas prontas, tarefas na semana e atrasadas ficam em segundo plano. Federações usa países-chave (0 de 3); a meta de 50 não está no plano do Leonardo e segue só na linha "Engajar os membros". "Organizar a entrada das outras" fica sem % porque a meta conta a partir de 17/05.
- **Projeto novo "Comitê Feminino":** 4 objetivos, 17 etapas, 122 tarefas. Book of Rules (29/01), grupos femininos em 11 territórios (30/09), 3 cargos do board (05/03) e 12 federações com representante (30/06). Contatos só depois do Book of Rules. Grupos citados são pistas; a meta é por território.
- **Como a meta conta:** `resultado.conta` diz a parte cujas ações prontas somam (ex.: "2.F"); `resultado.principal` marca a meta que vira o número grande.
- **Dados:** a linha "Estruturação Comitê" e as três de dentro viraram os 4 objetivos (mesmos ids e histórico); o resto não mudou. Backup: `bkp_2026_12_23_antes_comite`. Script: `sql/2026-12-23_comite_feminino_2027.sql`.
- **Onde:** `rp()`, `pr()` e `rbar()` em `telas2027()`; `contar27()` e `resultados27()` no bloco 2027; `normalizar` (resultado.conta, resultado.principal).
- **Por quê:** a porcentagem de tarefas não dizia se a meta estava perto.
- **Testes** (cópia local, computador e celular): sem erros.

## 23/12/2026 — 2027: telas dos projetos (Plano de Federações), menu único e cores de status

Pedido e OK da Karina (viu a prévia v2 e mandou publicar). Código (`index.html`) e dados (seção `projetos_2027`).

- **Menu único:** o menu de ícones abre com os nomes. Em 2027 ele abre sozinho e traz Visão geral, Operação, os projetos e "Sem plano" dentro. Clicar de novo em 2027, ou no botão ao lado do logo, recolhe. Nas outras abas fica como a pessoa deixar (`localStorage.wpf_menu_aberto`). No celular a barra de baixo é a mesma e a troca de projeto é por uma lista no topo.
- **Visão geral:** todo projeto pelos mesmos pontos (prontas, andou na semana, falta, atrasadas, progresso por objetivo, resultado, etapa atual).
- **Operação:** ações abertas de todos os projetos por urgência; o que espera outra etapa fica separado.
- **Projeto:** as quatro visões do plano do Leonardo (Objetivos e ações, Quadro, Linha do tempo, Por mês), filtro por responsável, busca e detalhe com edição.
- **Resultados de Federações** lidos da própria Dash (CRM, Projetos, Social Calendar). Alcance, imprensa e custo não existem na Dash.
- **Cores de status, sempre as mesmas:** a fazer cinza, em andamento amarelo, atrasada vermelho, pronta verde. Prazo vencido fica vermelho sozinho. Roxo fechado (#5C4679) no lugar do vibrante, inclusive no item ativo do menu em todas as abas.
- **Sem plano:** a tabela antiga da 2027 continua, só com os 16 projetos que ainda não têm plano.
- **Dados:** 372 ações em 27 etapas. Duas linhas antigas viraram os objetivos 1 e 4 (mesmo id e histórico); as outras 16 não mudaram. Backup: `bkp_2026_12_23_antes_plano_2027`. Script: `sql/2026-12-23_plano_2027.sql` (o texto do plano não está no repo, que é público).
- **Onde:** `telas2027()`, bloco MENU ÚNICO, adaptador `api27`/`projetos27()`/`resultados27()` no bloco 2027, campos novos em `normalizar` (numero, quando, repete, depende, plano, projeto, contexto, resultado); CSS `.q27`, `#nav-p27-sub`.
- **Por quê:** acompanhar vários projetos do mesmo jeito. **Projeto novo entra na mesma estrutura:** objetivo, etapa, parte, ação, com `plano` e `projeto` preenchidos na linha de objetivo.
- **Testes** (cópia local, computador e celular): as telas, filtro, busca, marcar, editar, criar e excluir, menu; sem erros.

## 21/12/2026 — 2027: coluna Relevância e "Na nossa mão" só com Sim/Não

Pedido e OK da Karina. Só código (`index.html`, bloco 2027); nenhum dado do banco mudou e a Projetos não mudou.

- **Coluna nova "Relevância"** (depois de "Na nossa mão"), calculada e não editável: média simples de Prioridade (Alta 3 · Média 2 · Baixa 1), Dificuldade **invertida** (Baixa 3 · Média 2 · Alta 1) e Na nossa mão (Sim 3 · Não 1). Alta a partir de 2,5; Média de 1,5 a 2,4; Baixa abaixo de 1,5. Sem os três campos preenchidos mostra "—". Não é gravada no banco.
- Clicar no título ordena; o 1º clique põe o mais relevante em cima.
- **"Na nossa mão":** saiu a opção Parcial (conferido antes: nenhuma linha usava).
- **Onde:** `relevancia()`, `COLUNAS` (`relev`), `CELULAS.relev`, `chaveOrdem`, `NOSSA_MAO`, `RANK_MAO`, `ocultas`; CSS `.p27-relev`.
- **Por quê:** ver de uma vez o que vale fazer primeiro em 2027.
- **Testes** (cópia local, com as notas reais): 16 linhas preenchidas com a conta certa, vazia com "—", recálculo ao editar, ordenação; sem erros.

## 18/12/2026 — CBTH: removido "Ligar para cobrar" e ajustados os prazos da cobrança de estatutos

Pedido e OK da Isabela. Só dados (Supabase). Script: `sql/2026-12-18_cbth_remove_ligar.sql`. Backup: `bkp_2026_12_18_antes_cbth_sem_ligar` (revision 22997 → 22998).

- **Removidas as 21 subtarefas "Ligar para cobrar"** (todas as federações). A cobrança agora termina no reforço.
- **"Reforçar cobrança" vencido (AL, AM, BA, MA, RO):** prazo 07–08/12 → 21/12.
- **Prazo de "Estatuto atualizado"** = prazo do reforço: 21/12 nas 6 contatadas; 08 a 13/01/2027 nas 15 sem contato. Datas de início mantidas.
- **Conferido:** só sumiram as 21 subtarefas (com seus 36 registros de histórico); 26 itens com prazo alterado, nenhum outro campo mudou, nenhuma data de início mudou.

---

## 18/12/2026 — CBTH: cobrança de estatutos atualizada pela planilha "Contatos feitos"

Pedido e OK da Isabela. Só dados (Supabase); nenhum arquivo de código mudou. Script: `sql/2026-12-18_cbth_contatos_estatutos.sql`. Backup antes: `bkp_2026_12_18_antes_cbth_contatos` (revision 22996 → 22997).

- **Contatadas (AL, AM, BA, MA, RJ, RO):** subtarefa "Cobrar estatuto e 3 últimas atas" → Finalizado (18/12); "Estatuto atualizado" → Em andamento, com a próxima ação no campo Próxima ação (ex.: MA analisar documentação; AM marcar reunião sobre ata/assembleia; BA decidir com o jurídico se precisa registrar a federação; RJ cobrar retorno).
- **RJ:** "Reforçar cobrança" remarcado para 21/12 (não retornou em 14/12).
- **SC:** "Estatuto atualizado" reaberto (Finalizado → Em andamento): enviou o estatuto, mas pediu reunião sobre ata e assembleia.
- **14 sem contato registrado (AC, PA, RR, CE, PB, PE, RN, SE, DF, GO, MT, PR, MG, SP, RS):** as 3 cobranças remarcadas para janeiro, nas mesmas ondas: 05, 06, 07 e 08/01 (1º contato), 08 a 13/01 (reforço) e 15 a 20/01 (ligação).
- **Conferido:** 1037 itens antes e depois, 59 alterados (exatamente os do plano), 0 removidos. Reforço e ligação das contatadas (exceto RJ) ficaram como estavam.

---

## 16/12/2026 — CBTH: formulário de confirmação do CBPE 2027 e guia Forms na CBTH

Pedido e OK da Isabela ("faz tudo"). Backup: não houve alteração de dado existente, só uma linha nova.

- **`cbpe-2027.html` (novo):** página pública do formulário, com a logo da CBTH (a mesma de `CBTH_LOGO_SRC`) e o mesmo motor de `women-in-poker.html` (lê `wpf_forms`, grava em `wpf_form_responses`), em português. Prazo de resposta 15/01/2027.
- **Supabase (`wpf_forms`):** linha nova `cbth-cbpe-2027-confirmacao`, publicada, 7 perguntas: federação (27 estados), responsável, WhatsApp, confirma participação (Sim / Não / Ainda não sei), atletas e forma de pagamento (à vista ou até 6x, com o aviso de que o total ou a 1ª parcela vence em 31/01/2027) só para quem responde Sim, e observações. Script: `sql/2026-12-16_form_cbpe_2027_confirmacao.sql`.
- **`index.html`:** a guia Forms (planilha de respostas) passa a aparecer também na CBTH. `FSH_FORMS` virou `FSH_FORMS_POR_ORG`: a WPF continua com os mesmos dois formulários; a CBTH vê só o do CBPE 2027. Nada mais mudou (11 linhas novas, 4 alteradas). Checagem de sintaxe dos scripts com o mesmo resultado antes e depois (o único alerta é o trecho com `<script>` dentro de texto, já existente).
- **Permissão:** usa a já existente `fshVer` (sem função nova).
- **Ajuste (15:10):** a pergunta de forma de pagamento passa a aparecer para todas as federações, não só para quem responde Sim (só dado em `wpf_forms`; a de atletas continua só para Sim).
- **Ajuste (15:12):** rótulo da pergunta encurtado para "Forma de pagamento".
- **Ajuste (15:12):** pergunta de quantidade de atletas retirada; o formulário fica com 6 perguntas (nenhuma resposta tinha sido enviada).
- **Ajuste (15:14):** retirado da pergunta de pagamento o aviso "o pagamento total, ou a primeira parcela, deve ser feito até 31/01/2027".

---

## 23/12/2026 — Resposta automática: contato respondeu, o sistema cancela as tentativas e registra no CRM

Pedido e OK da Isabela ("esse processo deve acontecer automaticamente para todos que responderem"; resumo do conteúdo no CRM; "próxima opção" fica bloqueada).

- **O que mudou:** na leitura do Gmail de hora em hora, quando um país (sem grupo/cassino) tem resposta de pessoa mais nova que o nosso último envio, o servidor (1) lê a conversa e resume em português (IA, sem e-mails/links/telefones); (2) cancela no Dash a 2ª e a 3ª tentativas ainda não enviadas (`-s1-r3`, `-s1-r4`); (3) bloqueia "Contatar a próxima opção" (`-s1-r7`); (4) acrescenta o resumo no CRM (`members2`, interação "Painel (automático)"). Cada tarefa ganha linha no histórico.
- **Não faz:** não envia e-mail, não muda o status do CRM nem as datas; ignora resposta automática (a IA devolve "AUTOMATICA"), e-mail interno e respostas anteriores a 23/12 13h (UTC).
- **Segurança:** backup `bkp_<seção>_<data>_resposta_auto_<país>_<id>` antes de cada gravação, trava por `updated_at` (3 tentativas; se a Dash estiver sendo editada, tenta na hora seguinte), registro em `wpf_agente_auditoria` e controle do que já foi tratado em `wpf_painel_gmail` (chave `respostas`).
- **Onde:** `worker/whatsapp-bridge.js` (`painelRespostasNovas`, `aplicarRespostaProjetos`, `aplicarRespostaCrm`, `painelGravaDash`, `painelRespostasRodada`; chamada ao fim de `painelGmailRodada`). Só código novo; nada existente foi alterado.
- **Dados (já feitos, com backup):** Hungria — 3ª tentativa (`pj-cl-f14-p77-s1-r4`) cancelada (`bkp_projetos_2026-12-23_hungria_r4`) e "Contatar a próxima opção" (`-r7`) bloqueada (`bkp_projetos_2026-12-23_hungria_r7`), porque o Tatár respondeu em 19/12.
- **Testes:** 21 verificações novas (detecção, país/grupo, cancelar/bloquear, sem duplicar, backup, conflito) + os 95 testes anteriores do worker; sem falhas.

## 23/12/2026 — Leitura do Gmail a cada hora, resposta à Hungria e registros no CRM

Pedido e OK da Isabela (a resposta do Gergely Tatár, de sábado 19/12, só apareceu hoje no painel).

- **Worker (`worker/whatsapp-bridge.js`, mudança só aditiva):** a leitura automática do Gmail do painel deixa de ser uma por dia e passa a rodar a cada hora (uma leitura a cada ≥50 min), entre 9h e 19h de São Paulo, só em dias úteis (trava de fim de semana da rodada continua). Nova função `painelLeituraDevida`. Testes do worker: 31 + 57 + 7 novos sem falhas. Publica em produção ao subir (arquivos em `worker/**`).
- **Painel (`acoes.py` → `painel.html`):** nova ação para a Hungria "Responder ao Gergely Tatár: propor uma reunião": explica as iniciativas da WPF (Nations Cup, Ladies Weekend, TDA + WPF Summit), o apoio aos membros e a proposta de reconhecer o campeonato nacional, e propõe videochamada de 30 min com a Karina em sexta 15/01/2027, 15h de Budapeste (11h em Brasília). Não cita a IFMP; Karina em cópia.
- **CRM (`members2`):** registradas a resposta do Tatár (19/12, Hungria) e a confirmação do Valerii para 13/01 (23/12, Quirguistão). Backup `bkp_members2_2026-12-23_hungria_quirguistao`.

## 21/12/2026 — Painel: pedido de reunião ao Valerii com data (Quirguistão)

Pedido da Isabela (texto dela, revisado): o e-mail agora diz que a equipe jurídica analisou os documentos e propõe uma videochamada de 30 min com a Karina Bupp em quarta, 13/01/2027, às 20h de Bishkek (UTC+6) = 11h em Brasília, com opção de outros horários. Responde ao Valerii, que escreveu de novo em 21/12 perguntando quando teria retorno. Karina em cópia; sem promessa de decisão ou credenciamento. Só `acoes.py` → `painel.html`; testes sem falhas.

## 18/12/2026 — Quirguistão: background check, resumo no CRM e pedido de reunião

Pedido e OK da Isabela. Análise dos 5 documentos de 04/12 e buscas públicas sobre o Valerii Orgish feitas em 18/12 (nada copiado de dados pessoais como PIN, endereços ou datas de nascimento).

- **Dash:** nova tarefa `pj-cl-f14-p86-s12` "Fazer background check do Valerii Orgish" (Isabela, andamento, até 22/12). "Verificar documentos" (s5, Karina) e "Realizar a análise jurídica dos documentos" (s11) já existiam e foram mantidas. Backup `bkp_projetos_2026-12-18_quirguistao_bgcheck`.
- **CRM (`members2`):** duas interações em 18/12 (análise dos documentos e background; identidade do Valerii não confirmada, pode ser homônimo). Backup `bkp_members2_2026-12-18_quirguistao_pesquisa`.
- **Painel (`acoes.py` → `painel.html`):** nova ação "Responder ao Valerii: propor uma reunião" (resposta na thread, Karina em cópia; só propõe uma reunião de 30 min com a Karina, sem promessa de decisão ou credenciamento; não usa a pesquisa).

## 18/12/2026 — Auditoria Dash × Gmail × CRM × painel (todos os países) e correções

Pedido e OK da Isabela ("tanto Dash quanto Gmail e painel têm que refletir as mesmas infos, vale para todos os países"). Auditoria de leitura em todos os países com processo ativo; batem nos três: Portugal, Lituânia, Holanda, Vietnã, Sérvia, Eslovênia, Croácia, Grécia, Finlândia e Marrocos. Divergências achadas e corrigidas (backup antes de cada gravação):

- **Portugal, 3ª cobrança:** status "Bloqueado" → "Não iniciado" (pedido dela). Backup `bkp_projetos_2026-12-18_portugal_c9_status`.
- **Áustria:** a tarefa "2ª tentativa" estava Finalizada em 14/12, mas a Isabela confirmou que não enviou e o Gmail não tem e-mail depois de 03/12. Voltou para "Não iniciado" (sem data de finalização; histórico registrado). Backup `bkp_projetos_2026-12-18_austria_r3`.
- **CRM (`members2`):** registradas as respostas que só existiam no Gmail: Eslováquia (Ján Packa, 10/12) e Quirguistão (Valerii Orgish/OVP, 10/12, aguarda decisão e pedido de credenciamento). Backup `bkp_members2_2026-12-18_gmail_respostas`.
- **Painel:** novo aviso "⚠ Resposta de X no Gmail em dd/mm ainda não está no CRM" no card (visível também na aba do CRM), quando o Gmail tem resposta mais nova que a última interação real do CRM (ignora linhas "[Projeção]", respostas automáticas e mais de 60 dias). Arquivos: `painel.html`. Testes t18–t32 sem falhas.
- **Não alterado (só observado):** "Último contato" ainda sem os envios de 18/12 (Gmail lido em 17/12; atualiza em "Ler Gmail agora"); linhas "[Projeção]" do CRM (Áustria, Finlândia, Marrocos) com datas antigas.

## 18/12/2026 — Portugal: prazos de cobrança de documentos dentro da janela de 6 meses

Pedido e OK da Isabela. A carta de Observer Member foi enviada em 10/12/2026 (Gmail: 13:20, Karina em cópia, sem resposta do Diogo até agora); os 6 meses terminam em 10/06/2027. Backup: seção `bkp_projetos_2026-12-18_portugal_prazos` (revisão 23037). Só datas; nenhuma tarefa de outro país foi alterada (conferido contra o backup).

- 3ª cobrança 16/12 → 11/01; 4ª 18/01 → 10/02 (2 meses); 5ª 15/02 → 10/03; 6ª 15/03 → 09/04 (4 meses); 7ª 12/04 → 10/05.
- Cobrança final e aviso "não dá pra manter a posição": 17/05 → 26/05 (15 dias antes do fim, como antes).
- "Tirar o país do site" e "Reiniciar o processo de contato" (tarefas da Karina; só a data): 01/06 → 10/06. Fim do projeto de Portugal e de "Coletar documentos": 01/06 → 10/06.
- Não mexi: tarefas canceladas, abrir a federação (15/01), verificar documentos (15/02) e página no site (15–22/12). A 3ª cobrança está "Bloqueado" por edição da própria Isabela (18/12 09:35), mantido.
- **Onde:** seção `projetos` (Supabase), tarefas `pj-cl-f14-p26…`.

## 18/12/2026 — Painel: ação já feita no Dash não é oferecida de novo + prazo para nova tentativa

Pedido da Isabela (caso Albânia: 2ª tentativa enviada pelo Dash, mas o card continuava oferecendo o envio) e regra dela: "só pode liberar o envio de novo e-mail depois que passar o prazo". Sem alteração de dados; só `painel.html`.

- **Feito vale em qualquer navegador:** a ação de tentativa (2ª e 3ª) passa a aparecer como feita quando a tarefa correspondente está finalizada no Dash (r3 → 2ª tentativa, r4 → 3ª), não só quando ficou salvo no navegador de quem enviou.
- **"✔ Feito" atualizado:** reflete a última tentativa realmente enviada ("2ª tentativa enviada", "3ª tentativa enviada"), em vez do texto antigo.
- **Prazo:** o botão de enviar uma nova tentativa fica bloqueado até a data da etapa (ex.: 2ª tentativa só em 01/01), com aviso "Ainda dentro do prazo" e a data de liberação.
- **Onde:** `painel.html` (`auto()`, `feitoDe`, bloqueio no formulário de e-mail). Testes: t18–t30 sem falhas + 3 novos (Albânia, antes do prazo, prazo chegou).

## 17/12/2026 — Painel: ações que acompanham a conversa do Gmail (regra geral)

- **"Responder a <nome>":** quando o Gmail mostra que o contato respondeu e aguarda a nossa resposta (resposta com menos de 45 dias), o card do país ganha no topo essa ação, com o e-mail e a conversa certos, Karina em cópia e a confirmação de sempre. Não duplica quando já existe uma ação "Responder…" pendente (ex.: Eslováquia).
- **Botão "Sugerir resposta":** pede à IA um rascunho a partir da conversa (no idioma do contato, curto, sem promessas, sem IFMP, sem jogo de azar, sem inventar fatos). O texto entra no campo, editável; nada é enviado sozinho. O e-mail vazio agora é bloqueado.
- **Avisos:** a tentativa antiga avisa "o contato já respondeu em dd/mm"; e-mail de primeiro contato avisa se o Gmail já mostra envio da equipe; resposta avisa se a equipe já respondeu depois do contato.
- **Worker (só adições, produção):** nova rota `POST /google/painel/sugerir` (só conversas de endereços vigiados, no máximo 20 por hora por pessoa, registro na auditoria `painel_sugerir`, modelo Sonnet, devolve só texto) e os fatos do Gmail passam a trazer e-mail, conversa e assunto da última resposta do contato.
- Testes: worker 57 + 31 verificações; painel t18–t30 ok.

---

## 17/12/2026 — Painel: Eslováquia segue a conversa (ação feita + resposta ao Ján Packa)

- A ação "Escrever ao contato de poker indicado pelo Banco Casino" passou a constar como **feita em 09/12** (a Isabela já enviou o e-mail pelo Gmail; o Dash já estava com as tarefas finalizadas).
- Nova ação **"Responder ao Ján Packa (Banco Casino Bratislava)"**, na mesma conversa, com a Karina em cópia: responde à pergunta dele de 10/12 ("o que vocês têm em mente?"), resume reconhecimento de campeonato, divulgação e conexão com as federações, propõe uma call com a Karina e pergunta sobre associação nacional. Envio só com a confirmação no painel; ao enviar, registra no CRM e deixa "Em conversa · aguardar resposta".
- Só `painel.html`. Nada foi gravado no Dash/CRM por esta mudança.

---

## 17/12/2026 — Painel + CRM: dados nas abas certas e aba do painel enxuta

- **Texto cortado corrigido:** as interações do CRM no painel eram cortadas em 160 caracteres (leitura apenas). Agora o card mostra o insight das últimas interações (ou, sem insight, a última interação inteira, até 800 caracteres) e uma linha com status, tipo, parceiro e total de interações. A lista de organizações, contatos e interações saiu do card do painel (já existe nas abas do CRM).
- **`index.html` (só adições):** a aba **Pipeline** da janela do país ganhou "Último contato (Gmail)" com o insight (um bloco por organização/contato vigiado) e a aba **Empresas** mostra o último contato e o insight dentro de cada organização. Só leitura, pelo worker; quem não vê o Painel de ação não vê esses blocos, e se o worker falhar eles somem sem erro.
- **Aba "Painel de ação" no CRM (modo compacto):** ficou só com o necessário: etapa e saúde, ✔ Feito, Falta fazer (próxima ação), Atenção, Último contato (com insight) e os botões (enviar, registrar etc.).
- Nenhum dado foi gravado nem alterado. Testes: painel t18–t28 ok; `index.html` sem erro de sintaxe; formatação do último contato testada isolada. A conferência visual no CRM só é possível depois da publicação.

---

## 17/12/2026 — Painel + CRM: etapa 2 (aba "Painel de ação" na janela do país do CRM)

- **`index.html` (só adições):** a janela do país no CRM ganhou a aba **Painel de ação** (ao lado de Pipeline, Contatos, Empresas e Tarefas). Ela abre o card do país do painel dentro da janela: etapa do funil e saúde, próxima ação, último contato por organização com insight, contatos e CRM. Ao trocar de país, a aba acompanha. Quem não tem a permissão `tabPainel` não vê a aba.
- **`painel.html`:** novo modo compacto (`?compacto=1&pais=…`) que mostra só o card do país; nesse modo não refaz a vigilância do Gmail (só lê novidades e CRM).
- As gravações continuam as mesmas (backup + checagem de versão), tanto pelo painel quanto pelo CRM, e as duas telas usam o mesmo `members2`.
- Botão "Abrir no CRM" no painel: dispensado (decisão da Isabela, 17/12), pois as duas telas mostram a mesma informação.
- Testes: painel t18–t28 ok; `index.html` sem erro de sintaxe. Falta conferir no uso real (abrir um país no CRM e olhar a aba).

---

## 17/12/2026 — Painel + CRM: etapa 1 da junção (CRM alimenta o painel)

- **Vigilância pelo CRM:** o painel lê os e-mails de contatos e organizações do CRM (`members2`, só leitura) e passa a vigiá-los no Gmail, agrupados por organização (ex.: "Austria · Casinos Austria"). Contato sem organização vai para o país. Ignora e-mails da WPF; não duplica o que já foi associado na mão nem o que já vem do funil.
- **Último contato** (card do país, funil e membros): mostra também os grupos vindos do CRM, com data e insight.
- **Card do país (funil):** ganhou o bloco CRM (status, tipo, parceiro, organizações, interações) e, nos dois cards, a lista de **contatos** com cargo, organização, e-mail e telefone.
- **Associar remetente** agora também cria o contato (e a organização, se informada) no CRM do país, sem duplicar, com backup `bkp_members2_…_painel_contato_…` e checagem de versão. Nada existente é alterado.
- Só `painel.html`; worker e `index.html` intactos. Testes t18–t27 ok.
- **Pendente (etapa 2):** aba "Painel de ação" na janela do país do CRM e o botão "Abrir no CRM".

---

## 17/12/2026 — Painel: caixa de novidades mais limpa

- **Novidades do Gmail:** um bloco por país (nome + etiqueta curta, ex.: "respondeu 10/12 · falta responder"), insight em cinza embaixo e botão Registrar à direita. Some o "(insight de dd/mm)"; só aparece o aviso quando o insight está desatualizado.
- **Remetentes novos:** viram cards pequenos e clicáveis (nome e data); ao clicar abre o card com e-mail, assunto, país, contato/organização, Associar e Ignorar (um aberto por vez). Sai o "abrir o e-mail".
- Convites ("Aceito:"), devoluções ("Undeliverable") e respostas automáticas ficam escondidos no painel (nota "N automáticos ignorados"); nada é apagado no banco.
- Só `painel.html`; worker, CRM e Dash intactos. Testes t18–t26 ok.

---

## 16/12/2026 — Insight automático ao ler o Gmail

- **Worker (só adições):** depois de "Ler Gmail agora" (e da leitura diária das 9h), os países com e-mail mais novo que o insight (máx. 5 por rodada) são resumidos pela IA (Haiku, a mesma chave `ANTHROPIC_API_KEY` já usada pelo Carinha) e gravados em `wpf_painel_gmail`/`insights`. Só o texto da conversa vai à API (sem anexos, sem trechos citados); o resumo sai sem links, e-mails, valores ou telefones.
- Se a IA falhar, o insight antigo é mantido e o aviso "há e-mail mais novo" continua. Sem e-mail novo, não há chamada (sem custo).
- Painel: sem mudança (já mostra o que o worker devolve).
- Testado: 49 verificações no worker (inclui IA simulada, falha da IA, limite de 5, remoção de links) e 31 de envio.

---

## 16/12/2026 — Insight do último contato (Gmail)

- **Dados:** 18 insights (resumo de 2–3 frases, sem links, valores, documentos ou telefones) gravados em `wpf_painel_gmail`, chave `insights` (tabela própria do painel; nada do CRM/Dash foi alterado). Países: Eslováquia, Quirguistão, Lituânia, Vietnã, Holanda, Áustria, Portugal, Bulgária (SPT e Hristina) e 9 só com envio.
- **Worker:** `GET /google/painel/novidades` passa a devolver também `insights` (mudança aditiva de 1 linha).
- **Painel:** a caixa "Novidades do Gmail" mostra o insight no lugar do link "abrir o e-mail"; o mesmo aparece em "Último contato" no card do país e, nos membros, por botão de contato. Se chegou e-mail mais novo que o insight, aparece o aviso para pedir atualização.
- Testado: 40 verificações no worker, 31 de envio e os fluxos do painel (t18–t25).

---

## 16/12/2026 — Bulgária no CRM e "Último contato" por contato (menu no card)

- **CRM (members2, gravado 16/12 com backup `bkp_members2_2026-12-16_bulgaria_contatos`, revisão 59 → 60):** Bulgária ganhou as organizações **Smart Poker Tour** (tipo Federação; membro; presidente Simeon Tsonev, contato Mariya Arabadzhieva) e **National Federation of Tournament Poker of Bulgaria (em contato)** (tipo Outros; Hristina Nikolova, fundadora, só em contato, não é membro e não tem relação com o SPT), 3 contatos, `partner` = Smart Poker Tour e a interação `int_cl_bg01` (16/12). Status "Membro" e todo o resto preservados (conferido contra o backup).
- **Painel, aba Membros:** card da Bulgária mostra o Smart Poker Tour como membro (presidente e contato) e a Hristina como "Em contato". **Último contato (Gmail)** agora tem **botões de menu, um por contato ou organização**; cada um mostra "Recebido de Fulano em dd/mm · nosso último envio por Beltrana: dd/mm".
- **Triagem:** ao associar um e-mail, campo opcional **"contato ou organização"**; sem nome vai para "Outros". Vínculos da Bulgária já gravados (Mariya → Smart Poker Tour; Hristina → Hristina Nikolova).
- **Worker:** o último envio passa a contar também e-mails de outros membros da equipe (ex.: resposta da Karina), com nome de quem enviou/recebeu; a contagem de tentativas segue só da Isabela. `assocPais` agora devolve `{email, grupo}`.
- Testado com Gmail simulado (38 verificações no worker e o fluxo do painel).

## 16/12/2026 — Painel de ação na Dash: membros na triagem e "Último contato"

- **Associar a este país** agora lista o funil e também todos os países da aba Membros (sem repetir nomes), além do campo "ou outro país".
- **Aba Membros:** nova linha **"Último contato (Gmail)"** no card do país, a partir da leitura diária (sem link): "Recebido do contato em dd/mm · nosso último envio: dd/mm" (ou o inverso). Se o e-mail foi vinculado e ainda não lido, mostra "E-mail vinculado… aparece após a próxima leitura"; sem vínculo, orienta a vincular em "Remetentes novos". Espaço do "Insight" já reservado (aparece quando houver texto salvo; ainda não é gerado).
- **Worker:** ao associar, a leitura do Gmail roda na hora (no máximo a cada 2 min); `GET /google/painel/novidades` devolve também os e-mails vinculados por país (`assocPais`). Nenhuma tabela nova nem gravação no Dash/CRM.
- Testado com Gmail simulado (32 verificações no worker e o fluxo do painel).

## 16/12/2026 — Painel de ação na Dash: remetentes novos (triagem do Gmail)

- **Leitura diária:** além dos países vigiados, o worker lista e-mails recebidos pela Isabela nos últimos 14 dias de endereços que o painel não vigia (sem colegas `@worldpokerfederation.org`, sem automáticos/newsletters, sem promoções/social/atualizações). Guarda só nome, e-mail, assunto (80 caracteres), data e link; nunca o texto. Máximo de 30 itens.
- **Painel:** seção "Remetentes novos" na caixa de novidades, com **Associar a este país** (escolher o país da lista ou digitar outro) e **Ignorar**. Associar passa a vigiar o remetente e a conversa a partir da próxima leitura. **Não cria card de país nem grava no Dash/CRM.**
- **Worker:** rota nova `POST /google/painel/triagem` (ignorar/associar, com login da Dash, auditoria `painel_triagem`); `GET /google/painel/novidades` devolve também ignorados e associados. Usa a mesma tabela `wpf_painel_gmail` (chaves `triagem` e `novidades.remetentes`); nenhuma tabela nova.
- Testado com Gmail simulado (29 verificações no worker e o fluxo no painel).

## 16/12/2026 — Painel de ação na Dash: botão "Enviar teste para mim"

- Na tela de confirmação do envio, novo botão **"Enviar teste para mim"**: manda o mesmo e-mail (com anexo) só para o e-mail de quem está logada, com a Karina em cópia e `[TESTE]` no assunto. Não grava nada no Dash nem no CRM, não marca a ação como feita e não entra na conversa real (ignora a thread).
- **Worker:** `validarEnvioPainel` aceita `teste: true` somente quando o destinatário é o próprio e-mail da pessoa logada; a trava da Karina em cópia continua valendo; auditoria registra `enviar_teste`. Nenhuma outra função alterada.
- Testado com Gmail simulado (31 verificações no worker e o fluxo no painel).

## 14/12/2026 — Painel de ação dentro da Dash (etapa 4: Gmail diário, meio-termo)

- **Como funciona:** o worker lê o Gmail da Isabela uma vez por dia útil (a partir das 9h, dentro da rodada do Google que já existia) e guarda só fatos (datas de último e-mail do contato e do nosso, quantidade de envios na conversa principal, link), nunca o texto. **O worker não grava nada no Dash nem no CRM.** O painel mostra a caixa "Novidades do Gmail" com um botão "Registrar no Dash e no CRM" por item; o registro usa a gravação de sempre (backup, conferência de conflito) e não repete o que já foi registrado.
- **Banco:** tabela nova `wpf_painel_gmail` (chave, dados, atualizado_em; RLS ligado, sem políticas: só o worker acessa). Nenhuma tabela existente foi alterada.
- **Worker:** rotas novas `POST /google/painel/vigiar` (o painel envia a lista de contatos por país ao abrir), `GET/POST /google/painel/novidades` ("Ler Gmail agora" só para a Isabela, no máximo a cada 10 min) e a chamada `painelGmailRodada` depois da `googleRodada`, isolada por try/catch. Leitura com poucas chamadas (buscas agrupadas + leitura em lote).
- **`painel.html`:** caixa de novidades, botão "Ler Gmail agora", envio da lista de vigilância ao abrir.
- **Limites:** a primeira leitura é no próximo dia útil às 9h (ou pelo botão, na conta da Isabela). Só vigia países com contato/conversa conhecidos nas ações do painel (16 hoje). Fim de semana não lê (regra do worker). Reunião, documentos recebidos e abertura ainda não são detectados.
- Testado com Gmail e banco simulados (18 verificações no worker + fluxo do painel: aparecer, registrar, não repetir).

## 13/12/2026 — Painel de ação dentro da Dash (etapa 3: enviar e-mail)

- **Worker (`worker/whatsapp-bridge.js`)**: rota nova `POST /google/painel/enviar`, só acrescentada (nenhuma função existente foi alterada; só entraram a rota e os nomes novos no `_teste`). Envia da conta Google da pessoa logada na Dash, com assinatura, anexo PDF buscado no Drive pelo servidor e resposta na mesma conversa (In-Reply-To/References lidos do Gmail).
- **Travas no servidor**: login da Dash obrigatório; Karina sempre em cópia (exceto quando ela mesma envia); 1 a 5 destinatários válidos; até 3 anexos PDF (5 MB no total); 20 envios por hora por pessoa; cada envio fica na auditoria (`secao = painel_email`).
- **`painel.html`**: o botão de enviar e-mail funciona na Dash. Nova tela de confirmação do envio, com prévia completa do e-mail (para, cópia, assunto, texto, anexo) e uma caixa "Conferi…" que precisa ser marcada para liberar o botão "Confirmar e enviar o e-mail". "Já enviei por fora" continua disponível.
- Testado com chamadas simuladas (24 verificações no worker e o fluxo completo no painel). Primeiro envio real: só para a Isabela, Karina em cópia.

## 13/12/2026 — Painel de ação dentro da Dash (etapa 2: gravar no Dash/CRM)
- **O que mudou:** na aba "Painel de ação" da Dash, os botões que só registram agora gravam de verdade: reagendar (+1, +3, +7, +14 dias), anotar no CRM, respostas do candidato, "Contato caiu", "Trocar de candidato". Em e-mails, novo botão "Já enviei por fora: só registrar no Dash e no CRM". O "Modo teste" saiu desta versão (a tela "Confirmar" continua antes de gravar). Enviar e-mail segue desligado na Dash (etapa 3).
- **Como grava:** 1) backup do `projetos` e do `members2` (`bkp_…_painel_…`); 2) grava a seção só se ninguém a alterou desde a leitura (compara `updated_at`; se mudou, relê e refaz, preservando o que a outra pessoa salvou); 3) confere relendo. Autor no histórico: "Painel de ação (e-mail de quem está logado)". Se o CRM falhar depois do Dash, o painel avisa.
- **Onde:** só `painel.html`. `index.html` da Dash não mudou.
- **Testado:** em simulação (JSDOM), incluindo conflito de gravação simulado (a alteração da outra pessoa foi preservada). **Não testado com gravação real**: o primeiro uso real será uma anotação simples de CRM, com a Isabela presente.

## 11/12/2026 — Painel de ação dentro da Dash (etapa 1: só leitura)
- **O que mudou:** novo ícone "Painel de ação" no menu da Dash (logo abaixo do Observer), abrindo dentro da Dash a tela do painel (Funil, Fazer agora, Membros, Plano). Lê o Dash/CRM ao vivo com o login da própria Dash. Nesta etapa **não envia e-mail e não grava**: botões de ação desligados, "Modo teste" fixo, Gmail indisponível. O painel do Claude continua sendo o que envia e grava.
- **Onde:** `index.html` (ícone `nav-painel`, área `painel-view` com iframe, `NAV_VIEWS`, permissão `tabPainel` liberada para todos, entrada na lista de permissões em Settings, só na org WPF) e arquivo novo `painel.html` (gerado do mesmo código do painel do Claude, com leitura via Supabase da Dash). Nenhum dado do Dash/CRM alterado.
- **Por quê:** a Isabela pediu o painel dentro da Dash. Etapas seguintes: 2) gravar no Dash/CRM; 3) enviar e-mail (rota nova no worker, com anexo e resposta na conversa); 4) leitura automática do Gmail; 5) aposentar o painel do Claude.
- **Testado:** em simulação (JSDOM, sem login real): leitura das tarefas, contagem do CRM e gaveta de CRM; envio e gravação bloqueados. **Não testado com login real na Dash** (conferir após publicar).

## 09/12/2026 — Painel único (funil + ações + membros + plano) e correções
- **O que mudou:** o painel passou a ser um só, com abas Funil, Fazer agora, Membros e Plano (conteúdo do dashboard anterior). Cada país fica na coluna da próxima etapa (já enviou 2ª → coluna 3ª tentativa; nova coluna "Próxima opção"; Slovakia em "Em conversa"). Nomes dos países voltaram a aparecer nos cards (cor do texto do botão). Prévia do rascunho de Portugal agora mostra Assunto/Para/Cópia/texto, com avisos, e o botão só registra no Dash/CRM depois do envio pelo Gmail.
- **Onde:** página publicada "Painel de ação · 50 Federações" (artefato). Nenhum arquivo do repositório nem dado do Dash/CRM alterado nesta etapa.
- **Simulação do painel (16:50):** a simulação agora mostra o erro exato do banco quando não confirma (antes podia terminar sem mensagem). O SQL da simulação da Slovakia foi testado direto no banco e roda sem erro (nada foi alterado).
- **Slovakia — envio real (09/12, ~16:36):** Isabela enviou pelo painel o e-mail ao contato de poker (j.packa25@gmail.com), Karina em cópia. Dash: s1-r9 finalizada, próxima etapa "Aguardar resposta do contato indicado" (+7 dias). CRM: interação registrada (6 no total). Backups: `bkp_projetos_2026-12-09_painel_slovakia_mxgj2voe` e `bkp_members2_2026-12-09_painel_slovakia_mxgj2voe`.
- **Portugal — carta enviada (10/12):** Isabela enviou a carta de Observer Member ao Diogo Cardoso (diogofmc@gmail.com) em 10/12, 13:20 (Brasília), direto pelo Gmail, Karina em cópia, PDF anexado (o painel não registrou, pois o envio foi fora dele). Dash: tarefa "Enviar a Observer Member letter" (pj-cl-f14-p26-s4-c8) finalizada em 10/12, com histórico. CRM: interação int_cl_pt02 (prazo de 6 meses até 10/06/2027; pontos de situação aos 2 e 4 meses). Backups: `bkp_projetos_2026-12-10_portugal_carta` e `bkp_members2_2026-12-10_portugal_carta`. Planilha: Plano e Países atualizados. Painel: Portugal mostra a carta como feita (10/12), próxima ação "Aguardar resposta do Diogo" (17/12) e o item do Plano marcado ✔.
- **Painel — "Contato caiu" em todas as etapas (09/12, 17:25):** o botão "Contato caiu: passar para a próxima opção" (antes só em "Em conversa") aparece na gaveta de qualquer país com contato (não aparece em "Sem contato", onde ainda não há contato). Ao confirmar: cancela as tentativas restantes (se houver), reabre a tarefa "Contatar a próxima opção" (s1-r7) com prazo +2 dias úteis, anota no CRM e coloca o país em "Próxima opção". Testado só em simulação (Modo teste); nada gravado.
- **Painel — botão "Pedir pesquisa à Claude" (09/12, 17:10):** criado e retirado a pedido da Isabela no mesmo dia (a página não aciona o chat sozinha, então só copiava o texto). Gaveta voltou ao que era antes; nada gravado no Dash/CRM.
- **Planilha (09/12, 16:45–17:00):** aba Plano com datas em texto dd/mm (estavam lidas como mês/dia), ações feitas desde 01/12 em ordem cronológica (✔, verde), linha obsoleta do Panama removida; formatação das abas Países e Plano; Slovakia atualizada em Países.
- **Painel — leitura do banco (09/12, 16:55):** o aviso "Não consegui conferir a leitura" era só falha do painel em ler a resposta do banco (a gravação estava correta). Corrigido o leitor de respostas do Supabase (aceita texto com `<untrusted-data>`, `{result}`, lista e JSON escapado). Isso também afetava etapas ao vivo, barras do CRM e a trava da gravação automática pelo Gmail.
- **Slovakia (16:20):** a Isabela respondeu direto pelo Gmail ao Banco Casino (09/12) e o Banco Casino indicou j.packa25@gmail.com como contato de poker. Dash: tarefa "Responder ao Banco Casino Bratislava" (s1-r8) finalizada; criada "Escrever ao contato de poker indicado pelo Banco Casino" (s1-r9, 10/12). CRM: interação int_cl_sk05. Backups: bkp_projetos_ e bkp_members2_2026-12-09_slovakia_contato. Painel e planilha com o e-mail novo dirigido ao contato indicado (Karina em cópia); o rascunho anterior, de 09/12, deixou de ser usado. Texto revisado (16:40): segue a conversa sem repetir o que já foi enviado (1ª e 2ª tentativas e a resposta de 09/12), apresenta iniciativas da WPF (Nations Cup, Ladies Weekend, TDA + WPF Summit) e o reconhecimento de campeonato nacional, pergunta sobre a história dele com o poker e se aceita explorar uma parceria; sem oferta de reunião. Dash: 3ª tentativa (s1-r4) cancelada; "Contatar a próxima opção" (s1-r7, 23/12) mantida como alternativa. Backup: bkp_projetos_2026-12-09_slovakia_cancela_3a. Painel: nova ação "Contato caiu: passar para a próxima opção" para países em "Em conversa".
- **Gmail grava no Dash/CRM (15:15):** o painel verifica o Gmail uma vez por dia (ao abrir) e pelo botão "Verificar Gmail agora" (sem repetição a cada 10 minutos). Com o Modo teste desligado, grava sozinho no Dash e no CRM (com backup bkp_*_gmail_*): 2ª/3ª tentativa enviada pelo Gmail (finaliza a tarefa, ajusta as datas seguintes a partir da data do envio) e resposta do candidato (cancela as tentativas restantes e registra no CRM). Antes de gravar confere o Dash e não repete se a tarefa já está finalizada ou cancelada. Com o Modo teste ligado só move o card, sem gravar.
- **Gmail automático e Philippines (15:00):** o painel lê o Gmail ao abrir e a cada 10 minutos (conector Gmail: search_threads e get_thread, só leitura) e atualiza sozinho, só no painel (Dash/CRM não são gravados): candidato que respondeu vai para "Em conversa" com a ação "Responder ao candidato"; 2ª/3ª tentativa enviada direto pelo Gmail avança o país para a etapa seguinte, com data +7 dias. A caixa "Novidades no Gmail" foi retirada a pedido da Isabela (15:00); a detecção continua. Philippines: parceiro Metro Card Club (Drive), contato Mylene Advincula (mylene@acehigh.com; conversa por WhatsApp), cobrança de documentos já com o e-mail dela.
- **Dash, Panama (14:50):** tarefa "Buscar e contatar candidato 1" (pj-cl-f14-p60-s1) com prazo movido de 23/11 para 16/12, com registro no histórico. Backup: bkp_projetos_2026-12-09_panama_prazo. CRM não alterado.
- **Datas e bloqueios (14:45):** Netherlands, Vietnam e Portugal em 10/12 confirmadas. Ecuador em 16/12, aguardando movimentação do contato (Justin Crespo). USA, UK e NZ ficam bloqueados, sem data, aguardando decisão do Leonardo. Panama usa o mesmo contato do Ecuador (Justin Crespo): também em "Em conversa", aguardando até 16/12; sem movimentação, pesquisar outro contato em cada país, de forma independente. Painel e planilha (abas Países e Plano) atualizados; Dash/CRM não alterados.
- **Membros (15:10):** Germany, India, Kazakhstan e Pakistan voltaram à lista (são membros; só não estão no site, marcados "Fora do site"); 48 países. A gaveta e o card mostram o nome da federação, tipo, e-mail, telefone, site, redes e diretoria, lidos das páginas do site da WPF (32 países com página) mais os dados do CRM. Países sem página no site (Argentina, Canada, Chile, Puerto Rico, Bulgaria, Cyprus, Ireland, Poland, Romania, Uganda, Malaysia e os 5 fora do site) ficam sem nome/contato. Bulgaria (Smart Poker Tour) e Ireland (Irish Poker Open) com nome informado pela Isabela. Dash/CRM não foram alterados.
- **Drive, Portugal e Membros (14:30):** painel ligado ao Google Drive (conector declarado: download_file_content). Portugal agora envia tudo pelo painel: e-mail com a carta em PDF (buscada do Drive) + registro no Dash/CRM; caminho do rascunho do Gmail removido. Nome corrigido para "Associação Portuguesa de Póquer" (assunto, texto, CRM e funil). Aba Membros refeita a partir do site da WPF (43 nações + Germany, India, Kazakhstan, Pakistan e Portugal marcados "Fora do site"): clicar no país abre a gaveta com link do site, eventos, torneio, nota e dados do CRM ao vivo. Removidos: bloco "Vão a eventos, mas ainda não são membros", a legenda LW/NC/TDA e o rodapé do Funil.
- **Outras ações só com botões (14:20):** sem campos para digitar; respostas, prazos (+1, +3, +7, +14 dias) e notas viraram botões com texto sugerido.
- **Novas ações no painel (14:10):** em cada país, "Outras ações": candidato respondeu (cancela tentativas restantes e vai para Em conversa), trocar de candidato, reagendar a próxima ação e anotar no CRM. Testadas só em simulação (nada gravado).
- **Ajustes (14:00):** barras do CRM lidas ao vivo do CRM (Membros = 45 + 3 Observer = 48); etapas e datas dos países em tentativa lidas ao vivo do Dash; Croatia e Greece em "Próxima opção" (achar outro contato, 16/12); datas propostas para países sem data (Netherlands, Vietnam, Portugal 10/12; Ecuador, USA, UK, New Zealand 16/12); aba Plano simplificada e gerada do funil (também na aba Plano da planilha).
- **Planilha (13:40):** coluna Situação removida; etapas alinhadas às novas colunas (próxima etapa a fazer; numeração 1–9). Aba Membros do painel igual à do dashboard antigo (barras do CRM, saúde, filtros por região, cartões com eventos e torneio, não-membros).
- **Por quê:** feedback da Isabela (13:10). Causa do e-mail "esquisito" de Portugal: a prévia exibia o JSON bruto do rascunho; além disso o rascunho de 03/12 traz resto do Mailtrack (`##mt_unsubscribe_link##`) que não é substituído se enviado por API.

## 09/12/2026 — Painel de ação (envio de e-mail e registro pela página)
- Nova página "Painel de ação · 50 Federações" (artifact ae776b2a…): funil por etapa, gaveta por país com rascunho editável, botão de enviar pelo Gmail (com confirmação e checagem do guia) e gravação no Dash e no CRM com backup. Começa em "modo teste" (não envia nem grava).
- Conectores declarados: Gmail (send_message, get_draft) e Supabase (execute_sql). Aprovação da Isabela em 09/12 (envio direto com confirmação; gravação automática).
- Rascunhos criados para 2ª/3ª tentativa (10 países), Slovakia, Netherlands, Vietnam, Lithuania, New Zealand (fontes citadas) e cobrança de documentos; Portugal usa o rascunho já no Gmail.
- Simulação da gravação testada no banco (desfeita no fim); nenhum e-mail enviado nos testes.

---

## 09/12/2026 — Slovakia: resposta ao Banco Casino e países parados
- Dash: criada a tarefa "Responder ao Banco Casino Bratislava" (Isabela, 16/12) em Slovakia. CRM: interação de 09/12 (resposta do Banco Casino e rascunho de resposta no Gmail).
- Painel e planilha: Panama, Ecuador, Philippines e Singapore marcados como parados (vermelho); Slovakia com prazo 16/12; aba Atenção removida da planilha. Kyrgyzstan confirmado em "Análise e abertura".
- Backups: bkp_projetos e bkp_members2 de 09/12 (antes_sk_resposta).

---

## 09/12/2026 — Lithuania (reunião), Montenegro (site) e etapas do painel
- Dash: Lithuania com a cadência encerrada por resposta positiva (07/12) e reunião WPF & LSPF marcada para 10/12 (tarefas Buscar e contatar, Apresentar a WPF e Fazer reunião ajustadas). Montenegro: tarefa de retirar a bandeira do site finalizada.
- CRM: interação de 07/12 em Lithuania (resposta e reunião); projeções de 3ª tentativa e próxima opção marcadas como canceladas.
- Painel: etapas Reunião, Aguardando documentos e Análise e abertura; card "Atenção" removido; coluna Contato na planilha.
- Backups: bkp_projetos e bkp_members2 de 09/12 (antes_lt_mne).

---

## 09/12/2026 — Painel e planilha: etapas detalhadas e textos simples
- Painel: funil com 9 etapas (Pesquisa, 1ª, 2ª e 3ª tentativa, Em conversa, Abertura, Site, Boas-vindas, Membro), segundo as tarefas da Dash.
- Planilha: abas Países, Plano e Atenção com poucas colunas e frases curtas.
- Dash e CRM não foram alterados.

---

## 09/12/2026 — Kyrgyzstan: resposta ao Valerii registrada e análise jurídica criada
- Dash: criada a tarefa "Realizar a análise jurídica dos documentos" (Isabela, 09/12 a 16/12) e atualizada a próxima ação do país.
- CRM: interação de 09/12 (resposta enviada; equipe legal vai analisar os 5 documentos).
- Backups: bkp_projetos e bkp_members2 de 09/12 (antes_kg_analise). Nenhum outro nó alterado.

---

## 09/12/2026 — Painel "Funil das 50 Federações" atualizado e planilha criada
- Painel (artefato, fora do repositório): dados atualizados com a Dash (feito / falta fazer), textos encurtados, sem categorias novas; título com a data.
- Planilha criada com os dados do painel (abas Países, Plano, Atenção).
- Dash e CRM não foram alterados nesta etapa.

---

## 2026-12-09 — Macao: "Criar página no site" bloqueada

- **O que mudou:** `pj-cl-f14-p41-s7` ("Criar página no site") bloqueada, junto com "Postar página no site" (já bloqueada), porque a federação de Macao não avançou. E-mail ao Lifas sobre a bandeira de Montenegro enviado pela Isabela (item do Próximos Passos atualizado).
- **Onde:** Supabase › `projetos` (rev. 13187 → 13188), backup `bkp_projetos_2026-12-09_antes_macao_s7`.
- **Por quê:** pedido da Isabela. Verificado contra o backup: só essa tarefa e os pais calculados mudaram, nenhum nó removido.

---

## 2026-12-09 — 2ª tentativa de Serbia, Slovakia e Slovenia; Macao bloqueada; regra do atraso

- **O que mudou:** Serbia, Slovakia e Slovenia: 2ª tentativa enviada em 09/12 (1 dia depois do prazo) e finalizada; pela regra nova, a 3ª tentativa foi para 16/12 (antes 15/12) e a próxima opção para 23/12 (antes 22/12). CRM: uma interação de 2ª tentativa em cada país. Macao: "Postar página no site" (`pj-cl-f14-p41-s8`) bloqueada, porque a federação não avançou. Guia: nova regra "tentativa atrasada desloca as seguintes".
- **Onde:** Supabase › `projetos` (rev. 13185 → 13187), backups `bkp_projetos_2026-12-09_antes_macao_bloqueio` e `bkp_projetos_2026-12-09_antes_2tent_rs_sk_si`; `members2` (rev. 46 → 47), backup `bkp_members2_2026-12-09_antes_2tent_rs_sk_si`; `worker/instrucoes/prospeccao-federacoes.md`.
- **Por quê:** pedido da Isabela. Verificado contra os backups: só os nós de Serbia, Slovakia, Slovenia e Macao mudaram (mais os pais calculados), nenhum nó removido; no CRM só os 3 países. Rascunho de e-mail ao Lifas (retirar a bandeira de Montenegro do site) criado no Gmail, sem envio.

---

## 2026-12-09 — Ajustes de tarefas em atraso (Malaysia, Observer letter, reunião de projetos)

- **O que mudou:** Malaysia: as três tarefas de cobrança dos papéis foram unificadas em "Cobrar os papéis da federação e perguntar se o secretário já os submeteu" (`pj-cl-f14-p42-s4-c4`, finalizada); "Cobrar novamente os papéis…" (`-c3`) e "Confirmar sobre envio de documentação" (`pj-mwz011n1p19s`) ficaram canceladas, sem apagar nada. "Aprovar com Karina envio de Obs Member letter" finalizada (ok da Karina; a carta ainda não foi enviada). "Definir a data da reunião de projetos" com prazo 08/12 → 06/01/2027, responsável mantida (Isabela).
- **Onde:** Supabase › `projetos` (rev. 13184 → 13185), backup `bkp_projetos_2026-12-09_antes_ajustes_atrasos`.
- **Por quê:** pedido da Isabela. Verificado contra o backup: nenhum nó removido; mudaram só as 5 tarefas e os pais calculados. Rascunhos da 2ª tentativa de Serbia, Slovakia e Slovenia criados no Gmail (nas threads da 1ª), sem envio.

---

## 2026-12-09 — Latvia: candidato Olympic Voodoo Casino e 1ª tentativa

- **O que mudou:** Latvia com candidato Olympic Voodoo Casino (latvia@oc.eu, e-mail do site do Olympic Casino, informado pela Isabela), pela exceção dos países só com poker em cassino. Projetos: r1, r5, r6 e 1ª tentativa finalizados em 09/12; 2ª em 16/12, 3ª em 23/12, próxima opção em 30/12 (antes 21/12, 28/12 e 04/01). CRM: empresa e 2 interações (Pesquisa e 1ª tentativa). O campo `torneios` foi preservado.
- **Onde:** Supabase › `projetos` (rev. 13183 → 13184), backup `bkp_projetos_2026-12-09_antes_letonia`; `members2` (rev. 45 → 46), backup `bkp_members2_2026-12-09_antes_letonia`; Gmail (e-mail enviado pela Isabela).
- **Por quê:** pedido da Isabela. Verificado contra os backups: só a Latvia mudou (mais os pais calculados), nenhum nó removido; no CRM só a Latvia. Alertas: base legal da exceção é dedutiva (nenhuma fonte diz literalmente que poker fora de cassino é proibido); o e-mail é uma caixa geral da Olympic; a LPF está sem canal.

---

## 2026-12-09 — Hungary: candidato MPSz e 1ª tentativa

- **O que mudou:** Hungary com candidato Magyar Póker Szövetség (MPSz, Gergely Tatár, presidente, pokerszovetseg@gmail.com). Projetos: r1, r5, r6 e 1ª tentativa finalizados em 09/12; 2ª em 16/12, 3ª em 23/12, próxima opção em 30/12 (antes 17/12, 24/12 e 31/12). CRM: empresa, contato e 2 interações (Pesquisa e 1ª tentativa). O campo `torneios` (Mirage Poker) foi preservado.
- **Onde:** Supabase › `projetos` (rev. 13181 → 13183), backups `bkp_projetos_2026-12-09_antes_hungria` e `bkp_projetos_2026-12-09_hungria_tag`; `members2` (rev. 44 → 45), backup `bkp_members2_2026-12-09_antes_hungria`; Gmail (e-mail enviado pela Isabela).
- **Por quê:** pedido da Isabela. Verificado contra os backups: só a Hungary mudou (mais os pais calculados), nenhum nó removido; no CRM só a Hungary. Alerta: o e-mail vem de página antiga (sem atividade confirmada depois de 2021). Exceção dos cassinos não se aplica (a lei permite pôquer fora de cassino).

---

## 2026-12-09 — Guia de prospecção: modelo de e-mail para cassinos

- **O que mudou:** novo subitem "Modelo de e-mail para cassinos" na seção "Exceção: países só com poker em cassino", baseado no e-mail enviado à Áustria (03/12): apresentação da WPF, 3 formas de trabalhar juntos e pergunta única sobre quem responde por poker/torneios.
- **Onde:** `worker/instrucoes/prospeccao-federacoes.md`.
- **Por quê:** pedido da Isabela ("usa esse modelo para casinos e considera isso pros próximos"). Nada removido; só acréscimo.

---

## 2026-12-09 — Greece: candidato Regency Casino Thessaloniki e 1ª tentativa; New Zealand bloqueada

- **O que mudou:** Greece sem federação ativa com contato verificável (a Greek Poker Federation só aparece em listas antigas da IFMP e da IFP). A Isabela aplicou a exceção dos países só com poker em cassino e enviou a 1ª tentativa ao Regency Casino Thessaloniki (marketing@rct.regency.gr e guestservices@rct.regency.gr, Karina em cópia), no modelo dos cassinos (o e-mail da Áustria), pedindo a pessoa responsável por poker e torneios. Dash: tag da empresa; "Pesquisar candidato", "Coletar os contatos", "Escrever e revisar o e-mail" e "Fazer a 1ª tentativa" finalizadas (09/12), com histórico; datas da 2ª (16/12), 3ª (23/12) e próxima opção (30/12) já estavam assim e não foram alteradas. CRM: empresa Regency Casino Thessaloniki e interações int_wpf_gr01 (pesquisa, com a exceção e as fontes) e int_wpf_gr02 (e-mail). New Zealand: "Pesquisar candidato", "Coletar os contatos" e "Escrever e revisar o e-mail" ficaram Bloqueadas (mesmo padrão do United Kingdom), com histórico: aguardando a decisão do Leonardo sobre seguir com o Tony Hachem ou seguir em frente.
- **Onde:** Supabase › `projetos` (rev. 13180 → 13181), backup `bkp_projetos_2026-12-09_antes_grecia_nz`; `members2` (rev. 43 → 44), backup `bkp_members2_2026-12-09_antes_grecia`; Gmail (e-mail enviado pela Isabela).
- **Por quê:** pedido da Isabela. Verificado contra os backups: só nós da Greece e da New Zealand (mais os pais calculados) mudaram na Projetos, nenhum nó removido; no CRM só a Greece mudou. Alertas: a base legal da exceção é uma fonte comercial (SoMuchPoker) e dois relatos de fiscalização (ERT, Naftemporiki), sem o artigo da lei, e a Karina ainda precisa validar; o e-mail passa de 150 palavras (modelo da Áustria); o e-mail de marketing vem de fontes de terceiros (Hendon Mob e Global Poker Index).

---


## 2026-12-09 — Denmark: candidato definido (Dansk Poker Forbund) e 1ª tentativa registrada

- **O que mudou:** a Isabela escolheu a Dansk Poker Forbund (DPF), presidente Jens Christian Nielsen, e enviou a 1ª tentativa a jesbondo@hotmail.com (Karina em cópia). Dash: tags do país (pessoa e associação); "Pesquisar candidato", "Coletar os contatos", "Escrever e revisar o e-mail" e "Fazer a 1ª tentativa" finalizadas (09/12), com histórico; 2ª tentativa 16/12, 3ª 23/12, próxima opção 30/12 (histórico "Adiado"). CRM: DPF (e-mail e telefone), contato Jens Christian Nielsen, interações int_wpf_dk01 (pesquisa) e int_wpf_dk02 (e-mail). Exceção do cassino não necessária (pôquer permitido mediante licença).
- **Onde:** Supabase › `projetos` (rev. 13179 → 13180), backup `bkp_projetos_2026-12-09_antes_dinamarca`; `members2` (rev. 42 → 43), backup `bkp_members2_2026-12-09_antes_dinamarca`; Gmail (e-mail enviado pela Isabela).
- **Por quê:** pedido da Isabela ("enviado, faz o commit e o push"). Verificado contra os backups: só nós da Denmark (e os ancestrais calculados) mudaram na Projetos, nenhum nó removido; no CRM só a Denmark mudou. Alertas: e-mail e cargo vêm de diretório sem data; por decisão da Isabela o e-mail tem só um fato do candidato (o guia pede dois).

---


## 2026-12-09 — Croatia: contato via Merit Casinos (Ivan Bojanović) e 1ª tentativa registrada

- **O que mudou:** Croatia sem federação ativa com contato verificável (HPS de Dubrovnik e Croatian Poker Players Association de 2021, ambas sem e-mail ou telefone). Candidato: Ivan Bojanović (presidente da associação em 2021; LinkedIn o lista como Poker Event Manager no Grand Casino Lav, sem confirmação de que é a mesma pessoa). A Isabela enviou a 1ª tentativa a info@meritcasinos.com (Karina em cópia), pedindo encaminhar ao Ivan ou passar o contato. Dash: tags do país (empresa, pessoa, associação); "Pesquisar candidato", "Coletar os contatos", "Escrever e revisar o e-mail" e "Fazer a 1ª tentativa" finalizadas (09/12), com histórico; 2ª tentativa 16/12, 3ª 23/12, próxima opção 30/12 (histórico "Adiado"). CRM: empresa Merit Casinos (Grand Casino Lav), contato Ivan Bojanović (sem e-mail), interações int_wpf_hr01 (pesquisa) e int_wpf_hr02 (e-mail). Exceção do cassino não aplicada.
- **Onde:** Supabase › `projetos` (rev. 13178 → 13179), backup `bkp_projetos_2026-12-09_antes_croacia`; `members2` (rev. 41 → 42), backup `bkp_members2_2026-12-09_antes_croacia`; Gmail (e-mail enviado pela Isabela).
- **Por quê:** pedido da Isabela. Verificado contra os backups: só os 8 nós da Croatia (`pj-cl-f14-p07` e `-s1-r1` a `-r7`) mudaram na Projetos, nenhum nó removido; no CRM só a Croatia mudou. Alertas: info@meritcasinos.com não foi confirmado como e-mail atual do grupo; o World Casino Directory marca o Merit Grand Lav como fechado.

---


## 2026-12-09 — Albania: candidato definido pela exceção do cassino e 1ª tentativa registrada

- **O que mudou:** Albania sem federação ativa nem organizador local independente. A Isabela aplicou a exceção dos países só com poker em cassino (Karina, 23/11) e escolheu o Arena Casino Tirana. Enviou a 1ª tentativa a info@arena-casino.com (Karina em cópia), pedindo a pessoa responsável por poker e torneios. Dash: "Pesquisar candidato", "Coletar os contatos", "Escrever e revisar o e-mail" e "Fazer a 1ª tentativa" finalizadas (09/12); tag de empresa Arena Casino Tirana; cadência com histórico "Adiado": 2ª em 16/12, 3ª em 23/12, próxima opção em 30/12. CRM: empresa Arena Casino Tirana (tipo Outros, info@arena-casino.com), interação "Pesquisa" com o motivo da exceção e a fonte legal, e interação da 1ª tentativa; status segue Lead.
- **Onde:** Supabase › `projetos` (rev. 13177 → 13178), backup `bkp_projetos_2026-12-09_antes_albania_arena`; `members2` (rev. 39 → 40), backup `bkp_members2_2026-12-09_antes_albania_arena`; Gmail (e-mail enviado pela Isabela).
- **Ajuste (mesmo dia):** a pendência "confirmar com a Karina a base legal do poker fora de cassino" foi removida a pedido da Isabela, do Próximos Passos e do texto da interação `int_wpf_al01` no CRM (`members2` rev. 40 → 41, backup `bkp_members2_2026-12-09_antes_remover_pendencia_albania`).
- **Por quê:** pedido da Isabela. Verificado contra os backups: só os 8 nós da Albania mudaram na Projetos (3120 nós); no CRM só a Albania mudou. Sem pessoa que decide identificada: info@ir.al (e-mail geral do Arena Center) não foi usado.

---

## 2026-12-09 — Montenegro: 1ª tentativa enviada registrada na Dash e no CRM

- **O que mudou:** Isabela enviou o e-mail da 1ª tentativa ao Crnogorski Poker Savez (Karina em cópia). "Escrever e revisar o e-mail" e "Fazer a 1ª tentativa" finalizadas (09/12), com histórico. Cadência reprogramada com histórico "Adiado": 2ª tentativa 16/12, 3ª tentativa 23/12, próxima opção 30/12. CRM: interação `int_wpf_me04` (1ª tentativa, com assunto e próximas datas).
- **Onde:** Supabase › `projetos` (rev. 13176 → 13177), backup `bkp_projetos_2026-12-09_antes_1a_tentativa_montenegro`; `members2` (rev. 38 → 39), backup `bkp_members2_2026-12-09_antes_1a_tentativa_montenegro`.
- **Por quê:** pedido da Isabela. Verificado contra os backups: só os 5 nós do Montenegro (`-s1-r2`, `-r3`, `-r4`, `-r6`, `-r7`) mudaram; contagem de nós igual (3120).

---

## 2026-12-09 — Montenegro: e-mail da 1ª tentativa refeito conforme o guia

- **O que mudou:** o primeiro rascunho (08/12) reprovava no checklist do guia de prospecção (genérico, sem fatos do candidato, mais de 150 palavras, várias perguntas, sem Karina em cópia, afirmações sobre a WPF não conferidas). Foi apagado e substituído por um rascunho novo no Gmail: ~100 palavras, Karina em cópia, assunto específico, 2 fatos do Savez (fonte: página de member nations do IFMP, que não é citada no texto por pedido da Isabela em 09/12: formado em agosto de 2013; Zoran Ivanović presidente e Aleksandar Sekulović CEO; meta de tornar o poker "number one" como esporte em Montenegro), 1 frase sobre a WPF tirada do site (worldpokerfederation.org/ru/?p=26503) e uma pergunta simples. Não enviado.
- **Onde:** Gmail (rascunho). Nada alterado no Supabase.
- **Por quê:** pedido da Isabela de conferir o e-mail contra as regras. Alerta: os fatos do Savez vêm de página do IFMP de 2013; atividade recente não confirmada.

---

## 2026-12-08 — Montenegro: candidato cadastrado e projeto "10 Grupos Fem Membros" excluído

- **O que mudou:** Montenegro: tags da tarefa do país com a empresa Crnogorski Poker Savez e as pessoas Zoran Ivanović e Aleksandar Sekulović; "Pesquisar candidato" e "Coletar os contatos" finalizadas (08/12) com histórico. Rascunho do e-mail da 1ª tentativa criado no Gmail para crnogorskipokersavez@gmail.com (não enviado). Próxima opção registrada: telefone do Savez ou Poker Room Zlatica.
- **Incidente registrado:** em 07/12 às 13:10 UTC o projeto "10 Grupos Fem Membros" (126 nós) foi excluído do `projetos` (rev. 22861 → 13175). Confirmado pela Isabela como exclusão proposital. As reprogramações de 07/12 feitas nesse projeto (26 tarefas do Mapeamento e outras) deixaram de existir com ele. Backup do estado anterior: `bkp_projetos_2026-12-07_antes_rebalancear_atrasos`.
- **CRM (mesmo dia):** Montenegro (já Lead no quadro Federações) recebeu a empresa Crnogorski Poker Savez (tipo Federação, e-mail crnogorskipokersavez@gmail.com), os contatos Zoran Ivanović e Aleksandar Sekulović (sem cargo, e-mail e telefone) e a interação `int_wpf_me03`. Status mantido como Lead; contagens do painel e do CRM não mudam.
- **Onde:** Supabase › `projetos` (rev. 13175 → 13176), backup `bkp_projetos_2026-12-08_antes_montenegro_candidato`; `members2` (rev. 37 → 38), backup `bkp_members2_2026-12-08_antes_lead_montenegro`; Gmail (rascunho).
- **Por quê:** aprovação da Isabela. Nenhum outro dado foi alterado (verificado contra os backups).

---

## 2026-12-07 — Tarefas em atraso reprogramadas para hoje e amanhã

- **O que mudou:** 60 tarefas em atraso (não iniciadas/em andamento, não bloqueadas, de todos os responsáveis) tiveram o prazo alterado: 30 para 07/12 e 30 para 08/12, divididas por ordem de prazo original (blocos inteiros por país/região). Início ajustado só quando coincidia com o fim ou ficava depois dele. Histórico "Reprogramado a pedido da Isabela (07/12)" registrado em cada tarefa. Tarefas de preparação do Montenegro mantidas em 07/12 (antes da 1ª tentativa). Tarefas bloqueadas não foram tocadas.
- **Onde:** Supabase › `projetos` (rev. 22859 → 22861). Backups: `bkp_projetos_2026-12-07_antes_reprogramar_atrasos` e `..._antes_rebalancear_atrasos`.
- **Por quê:** pedido da Isabela para zerar os atrasos. Pais recalculados pelo Dash. Datas da cadência posterior (2ª/3ª tentativa, próxima opção) não foram alteradas. Alterações de terceiros feitas no Dash entre 22855 e 22859 foram preservadas.

---
## 2026-12-07 (2ª entrada) — UK: tarefas de preparação da prospecção bloqueadas

- **O que mudou:** a pedido da Isabela, as tarefas "Pesquisar candidato", "Coletar os contatos" e "Escrever e revisar o e-mail" do United Kingdom (prazo 04/12) passaram a Bloqueado, com histórico (UK depende da liberação da Karina antes de seguir). Demais tarefas e datas do UK intactas.
- **Onde:** Supabase `projetos` (revisão 22854 para 22855; `pj-cl-f14-p35-s1-r1`, `-r5`, `-r6`). Backup: `bkp_projetos_2026-12-07_antes_bloqueio_uk`. Conferido: 3247 nós antes e depois, só essas 3 tarefas alteradas.

## 2026-12-07 — 2ª tentativa de Morocco, Finland e Lithuania registrada na Dash

- **O que mudou:** a Isabela enviou em 07/12 a 2ª tentativa de Morocco (Tanger Poker Club), Finland (Suomen Pokerinpelaajat ry) e Lithuania (LSPF, reagendamento da reunião para quinta 10/12, 15h). As 3 tarefas "Fazer a 2ª tentativa" (prazo 04/12) foram finalizadas em 07/12, com histórico. 3ª tentativa (11/12) e próxima opção (18/12) mantidas.
- **Onde:** Supabase `projetos` (revisão 22853 para 22854; `pj-cl-f14-p66-s1-r3`, `pj-cl-f14-p12-s1-r3`, `pj-cl-f14-p21-s1-r3`). Backup: `bkp_projetos_2026-12-07_antes_2a_tentativa`. Conferido: 3247 nós antes e depois, só essas 3 tarefas alteradas.

## 2026-12-04 (8ª entrada) — Ponto de atenção "Dependência da Europa" removido

- **O que mudou:** removido do painel o ponto de atenção "Dependência da Europa", a pedido da Isabela. Restam 2: "Bloqueios sem decisão" e "Prospecção ainda sem resposta".
- **Onde:** artefato do painel (dataset de atenção); `claude/Changelog.md`.

## 2026-12-04 (7ª entrada) — Conferência de alinhamento entre as abas do painel

- **O que mudou:** conferidos números do funil, do CRM, das regiões, da saúde, dos pontos de atenção e do plano contra o pipeline e o CRM (todos consistentes: 34 em pipeline, 48 membros, Lead 24). Ajustes no Plano de ação: Quirguistão (já cadastrado no CRM e na Dash; resta definir datas das tarefas), higiene do CRM passou a citar também a China, e o plano de CSM deixou de citar documentação (decisão da Isabela de manter documentação fora da saúde).
- **Onde:** artefato do painel (dataset do plano); `claude/Changelog.md`.

## 2026-12-04 (6ª entrada) — Painel: Ecuador e Panama movidos para Abertura

- **O que mudou:** no funil do painel, Ecuador e Panama passaram de "1º contato enviado" para "Abertura", alinhando ao status do CRM. United Kingdom e China seguem em "Sem contato" no funil (CRM: Negociação), a pedido da Isabela. Funil final: Sem contato 16, 1º contato enviado 7, Em conversa 4, Abertura 7. Também a pedido da Isabela, USA passou de "Abertura" para "Em conversa" (Em conversa 4, Abertura 7 após o ajuste). CRM e Dash não foram alterados.
- **Onde:** artefato do painel (dataset pipeline); `claude/Changelog.md`.

## 2026-12-04 (5ª entrada) — Andorra com status Lead no CRM (quadro Federações) e no painel

- **O que mudou:** Andorra tinha status vazio no quadro Federações e ficava fora do gráfico do CRM. Com a autorização da Isabela, o status passou a Lead (Leads no CRM: 23 para 24) e o gráfico do painel foi atualizado. O quadro Ladies 2026 não foi alterado (Andorra segue Membro, arquivo da Karina). No projeto das 50 federações a Andorra já existia (`pj-cl-f14-p85`, 1ª tentativa em 28/12); nada mudou na Dash.
- **Onde:** Supabase `members2` (revisão 36 para 37); artefato do painel (dataset crm_status).
- **Backup:** `bkp_members2_2026-12-04_antes_andorra_lead`.

## 2026-12-04 (4ª entrada) — Plano de ação do painel: reunião de desbloqueio removida

- **O que mudou:** removida do plano de ação do painel a ação "Reunião de desbloqueio com a Karina: USA, UK e Panama" (prazo 10/12), a pedido da Isabela. O plano ficou com 16 ações, renumeradas.
- **Onde:** artefato do painel (dataset do plano); `claude/Changelog.md`.
- **Por quê:** decisão da Isabela; o ponto de atenção "Bloqueios sem decisão" segue no painel.

## 2026-12-04 (3ª entrada) — Pontos de atenção do painel reduzidos

- **O que mudou:** removidos do painel os pontos "Margem curta para chegar a 50", "Abertura trava em documentos e site", "CRM e Dash desalinhados", "Saúde da base (CSM) só mede eventos" e "Carga de prospecção em dezembro", a pedido da Isabela. Restam 3: bloqueios sem decisão, prospecção sem resposta e dependência da Europa.
- **Onde:** artefato do painel (dataset de atenção); `claude/Prox-Passos.md`.
- **Por quê:** os pontos não representavam a operação (interações e comunicação por WhatsApp, fora do CRM).

## 2026-12-04 (2ª entrada) — Quirguistão (contato inbound) no painel, CRM e Dash; ajuste do gráfico do CRM

- **O que mudou:** painel de apresentação: Kyrgyzstan incluído em "Em conversa"
  (Ásia) com base no e-mail de 04/12 do Valerii Orgish, presidente da
  "Federation of Intellectual-Sport Poker of the Kyrgyz Republic", que informou
  o registro da federação e enviou 5 documentos (em russo, ainda não analisados);
  linha "Sem status" removida do gráfico de status do CRM; atenção e plano
  atualizados. Com a autorização da Isabela, Kyrgyzstan também foi cadastrado:
  CRM (quadro Federações, status Lead, empresa, contato Valerii Orgish e 2
  interações: 09/11 e 04/12) e projeto das 50 federações (Ásia,
  `pj-cl-f14-p86`, busca e contato do candidato finalizados em 09/11, demais
  tarefas do modelo, sem datas; próxima ação: analisar os documentos e
  responder). Leads no CRM: 22 para 23.
- **Onde:** Supabase `members2` (revisão 35 para 36) e `projetos` (22852 para
  22853); artefato do painel; `claude/Changelog.md` e `claude/Prox-Passos.md`.
  Backups: `bkp_members2_2026-12-04_antes_kyrgyzstan` e
  `bkp_projetos_2026-12-04_antes_kyrgyzstan`.
- **Por quê:** contato inbound com a federação já registrada. Nada da Karina
  foi alterado.

## 2026-12-04 — Prospecção dos novos países: um contato por dia útil

- **O que mudou:** os 11 países criados em 03/12 (Albania, Greece, Hungary,
  Latvia, Moldova, Russia, Algeria, Senegal, Guatemala, China e Andorra)
  tiveram as datas redistribuídas para uma 1ª tentativa por dia útil, em vez de
  3 por dia: Albania 08/12, Greece 09/12, Hungary 10/12, Latvia 14/12, Moldova
  15/12, Russia 16/12, Algeria 17/12, Senegal 21/12, Guatemala 22/12, China
  23/12 e Andorra 28/12; Montenegro segue em 07/12. 2ª, 3ª e próxima opção a
  +7, +14 e +21 dias (cadências até 18/01/2027); pesquisa e e-mail no dia
  anterior (ou no mesmo dia nas segundas). Sextas e 25/12 e 01/01 sem 1ª tentativa.
  Painel: datas, plano de ação e pontos de atenção atualizados.
- **Onde:** Supabase `projetos` (revisão 22851 para 22852); artefato do painel;
  `claude/Changelog.md` e `claude/Prox-Passos.md`. Backup:
  `bkp_projetos_2026-12-04_antes_1_por_dia`.
- **Por quê:** pedido da Isabela: 3 primeiros contatos por dia era pesado.
  Nada da Karina foi alterado.

## 2026-12-03 (5ª entrada) — 11 leads do CRM incluídos no projeto das 50 federações; painel com candidato e organização

- **O que mudou:** criados em `pj-cl-f14` os países Albania, Greece, Hungary,
  Latvia, Moldova, Russia e Andorra (Europa), China (Ásia), Guatemala (Américas),
  Algeria e Senegal (África), com as tarefas s1 a s10 e a cadência no modelo
  de Croatia/Serbia (pesquisa, contatos e e-mail no dia anterior à 1ª tentativa;
  2ª, 3ª e próxima opção a +7, +14 e +21 dias). 1ª tentativa: 07/12 (Albania,
  Greece, Hungary), 08/12 (Latvia, Moldova, Russia), 09/12 (Algeria, Senegal,
  Guatemala) e 10/12 (China, Andorra); responsáveis Isabela Castro e Karina Bupp.
  A pista de candidato/torneio do CRM ficou na próxima ação do país. Painel: os
  11 entram como "Sem contato" (16 no total) com cards de candidato e de
  organização/torneio (também nos demais países do pipeline); seção de leads
  fora do projeto removida; atenção e plano atualizados.
- **Onde:** Supabase `projetos` (revisão 22850 para 22851); artefato do painel;
  `claude/Changelog.md` e `claude/Prox-Passos.md`. Backup:
  `bkp_projetos_2026-12-03_antes_11_leads`.
- **Por quê:** pedido da Isabela para tirar os leads do CRM da reserva e
  prospectá-los. Status no CRM mantidos (Lead; China em Negociação). Nada da
  Karina foi alterado.

## 2026-12-03 (4ª entrada) — Montenegro: prazos da prospecção e da tarefa do Lifas

- **O que mudou:** país Montenegro (`pj-cl-f14-p74`) com datas no modelo de
  Croatia e Serbia: pesquisa, contatos e e-mail em 04/12; 1ª tentativa 07/12,
  2ª 14/12, 3ª 21/12 e próxima opção 28/12; tarefa do Lifas (remover do site)
  de 04/12 a 10/12. Painel: Montenegro e plano de ação com as datas. Só campos
  vazios foram preenchidos. UK e New Zealand não foram alterados (UK aguarda a
  reunião de desbloqueio; New Zealand em stand-by).
- **Onde:** Supabase `projetos` (revisão 22849 para 22850); artefato do painel;
  `claude/Changelog.md`. Backup: `bkp_projetos_2026-12-03_antes_prazos_montenegro`.
- **Por quê:** o país precisava de cadência para entrar na prospecção.
  Nada da Karina foi alterado.

## 2026-12-03 (3ª entrada) — CRM: Armenia, Chile e Israel incluídos como Membro; Montenegro corrigido; painel "Jornada das federações"

- **O que mudou:** quadro Federações do CRM: Armenia, Chile e Israel criados como
  Membro (documentos confirmados) e Ireland alterada de Abertura para Membro por
  decisão da Isabela (documentação ainda pendente; a organização não será
  cobrada), cada um com uma interação de registro. Montenegro foi criado como
  Membro e corrigido no mesmo dia para Lead, pois não é membro (consta no site
  por engano). Membros no CRM: 41 para 45; Abertura: 8 para 7.
  Malaysia e Philippines (observer members no site) continuam em Abertura na
  Dash. Projetos: país "🇲🇪 Montenegro" (`pj-cl-f14-p74`) criado em Europa no
  FEDS50 (radar de prospecção, sem datas de cadência), com a tarefa `s11`
  "Remover Montenegro da lista de membros do site" para Roberto Lifschitz.
  Painel de apresentação (artefato Dash): abas "Jornada das federações"
  (ícone "Pipeline de abertura") e "Pipeline de membros", com saúde (CSM por
  eventos: LW 2025/2026, Nations Cup 2025/2026 e anfitriões do TDA Summit),
  filtros por saúde e por região e torneios da federação (Social Calendar da
  Dash). Contagem de 48 membros (45 do CRM mais Malaysia, Philippines e
  Portugal, observer members sinalizados nos cards; Portugal aguarda a carta);
  Montenegro entra como "Sem contato" na Europa. Card de cada país abre como
  pop-up ao clicar no país da jornada. Nova aba "A contatar": países do
  FEDS50 ainda sem contato (Denmark, Croatia, United Kingdom, New Zealand e
  Montenegro) e os 11 leads do CRM fora do projeto, ainda sem tarefa.
- **Onde:** Supabase `members2` (`statusPorQuadro.federacoes`, revisão 33 para 35)
  e `projetos` (revisão 22848 para 22849); artefato do painel;
  `claude/Changelog.md` e `claude/Prox-Passos.md`. Backups:
  `bkp_members2_2026-12-03_antes_incluir_5_federacoes`,
  `bkp_members2_2026-12-03_antes_montenegro` e
  `bkp_projetos_2026-12-03_antes_montenegro`.
- **Por quê:** a página Member Nations do site da WPF lista federações que a
  Dash não tinha; só entraram as com documentos confirmados. Montenegro não é
  membro e precisa sair do site. Nada da Karina foi alterado.

## 2026-12-03 (2ª entrada) — Áustria: e-mail de retomada ao Thomas Lamatsch (Casinos Austria)

- **O que mudou:** Áustria: tarefas de pesquisa, contatos, e-mail e 1ª tentativa
  finalizadas em 03/12; 2ª (10/12), 3ª (17/12) e próxima opção (24/12)
  mantidas; `pj-cl-f14-p02` ganhou a próxima ação. CRM Austria criado:
  empresa Casinos Austria AG, contato Thomas Lamatsch e 8 interações (histórico
  de 2025/2026, pesquisa que descartou a APSA, e-mail de hoje e 3 projeções).
  Próximos Passos: novo item da Áustria.
- **Onde:** Supabase `projetos` (`pj-cl-f14-p02`) e `members2` (Austria);
  `claude/Prox-Passos.md`. Backup: `bkp_2026_12_03_antes_at_envio`.
- **Por quê:** o candidato é um operador que já conhecíamos; a federação
  nacional (APSA) está inativa. Nada da Karina foi alterado.

## 2026-12-03 — Portugal: cadastro no CRM da Dash (Diogo Cardoso / APJP)

- **O que mudou:** CRM Portugal criado: empresa Associação Portuguesa de Jogadores
  de Poker (APJP, em constituição), contato Diogo Cardoso
  (diogofmc@gmail.com, +351 910 190 776) e uma interação com os materiais do
  Drive. Status do quadro mantido em "Abertura". Próximos Passos: item da
  carta de Portugal atualizado com o destinatário.
- **Onde:** Supabase `members2` (Portugal); `claude/Prox-Passos.md`. Backup:
  `bkp_2026_12_03_antes_pt_crm`.
- **Por quê:** Portugal não existia no CRM da Dash (o cadastro anterior estava
  em outro sistema). Nada da Karina foi alterado.

- **Também em 03/12:** tarefa "Compartilhar o PDF com o Leonardo" (USA, Projeto
  USA National Pro, `pj-mx548548yp11`) marcada como finalizada a pedido da
  Isabela (já tinha sido feito). Backup: `bkp_2026_12_03_antes_usa_pdf`.

## 2026-12-02 (5ª entrada) — Holanda: Thomas (ONK Poker) respondeu; visão geral enviada

- **O que mudou:** Holanda: tarefas `-r3` (2ª tentativa), `-r4` (3ª) e `-r7`
  (próxima opção, 22/12) finalizadas em 02/12 por não serem mais necessárias;
  `pj-cl-f14-p23` ganhou a próxima ação. CRM Netherlands: contato Thomas Smedema
  (CEO do ONK Poker) e 2 interações (resposta dele e e-mail da Isabela com a
  visão geral e o processo). Próximos Passos: item da Holanda reescrito; o item
  do Vietnã agora registra que o overview da Holanda foi enviado e que a
  pergunta ao Raymond foi feita por WhatsApp.
- **Onde:** Supabase `projetos` (`pj-cl-f14-p23`) e `members2` (Netherlands);
  `claude/Prox-Passos.md`. Backup: `bkp_2026_12_02_antes_nl_resposta`.
- **Por quê:** o ONK respondeu em 02/12 e a Isabela enviou a visão geral no
  mesmo dia. Nada da Karina foi alterado.

## 2026-12-02 (4ª entrada) — Vietnã: reunião com o Thanh e e-mail com o processo

- **O que mudou:** reunião de 02/12 e e-mail enviado pela Isabela (processo e
  informações necessárias) registrados. Tarefas `-r3` (2ª tentativa), `-r4` (3ª)
  e `-r7` (próxima opção, 18/12) do Vietnã marcadas como finalizadas em 02/12
  por não serem mais necessárias; `pj-cl-f14-p50` ganhou a próxima ação.
  CRM Vietnam: as 3 interações "[Projeção]" viraram 3 reais (resposta do Thanh
  em 29/11, reunião e e-mail de 02/12).
- **Onde:** Supabase `projetos` (`pj-cl-f14-p50`) e `members2` (Vietnam);
  `claude/Prox-Passos.md`. Backup: `bkp_2026_12_02_antes_vn_reuniao`.
- **Por quê:** o contato respondeu e a reunião aconteceu; as tentativas
  seguintes não se aplicam mais. Alterações da Karina de hoje (2027, Leonardo)
  preservadas.

## 2026-12-02 (3ª entrada) — Leonardo Martins e Leonardo Cavarge viram um só (Leonardo Cavarge)

Pedido e OK da Karina. Só banco da Dash; nenhum código mudou (o código não
citava "Leonardo Martins").

- Backup antes: tabela `bkp_2026_12_02_antes_unir_leonardo` (historicoGeral,
  projetos, projetos_2027, tasks2, tasks2Historico, users).
- Todo "Leonardo Martins" virou "Leonardo Cavarge" em Projetos (16), 2027
  (20), Tasks (4) e nos históricos (Histórico geral 15, Histórico das Tasks
  48), incluindo responsáveis, menções e autores. Nenhuma linha tinha os dois
  nomes ao mesmo tempo (conferido; havia limpeza de repetidos pronta).
- Lista antiga de usuários (`users`): ficou só a conta de login "leonardo"
  (agora com nome Leonardo Cavarge e e-mail leonardo@worldpokerfederation.org);
  a conta de login "Leonardo Cavarge" foi apagada. O acesso de verdade
  (tabela `wpf_acesso`, por e-mail) já era só leonardo@worldpokerfederation.org,
  nome Leonardo Cavarge — não mexido.
- Conferido 30s depois: nenhum "Leonardo Martins" voltou.

---
## 2026-12-02 (2ª entrada) — 2027: chips de responsável à direita, na linha dos objetivos, e filtrando

Pedido e OK da Karina. Só código (`index.html`, bloco 2027).

- Faixa de pessoas saiu de cima dos chips e foi pra mesma linha dos chips de
  objetivo, encostada à direita (`.p27-chips-linha`; o bloco esquerdo do topo
  agora ocupa a largura toda — `.p27-topo-esq`). Se não couber, desce
  alinhada à direita.
- Chips de responsável clicáveis: filtram os projetos da pessoa (ou "Sem
  responsável"); clicar de novo tira. Chip ativo pinta na cor da pessoa; os
  outros ficam apagados. As contagens dos chips de pessoa ignoram o próprio
  filtro de pessoa (respeitam os outros).

---
## 2026-12-02 — 2027: clicar no título ordena; projetos por pessoa acima dos chips

Pedido e OK da Karina. Só código (`index.html`, bloco 2027).

- **Ordenar pela coluna:** clique simples no título → crescente; 2º clique →
  decrescente; 3º → ordem normal. Sem ícone: o título da coluna ordenada fica
  em negrito e mais escuro. Só muda a vista (ordem gravada não mexe); fica
  salvo no navegador (`wpf_p27_ordem_vista`). Ordena os projetos e, dentro de
  cada um, as linhas de dentro. Vazios sempre no fim. Critérios: texto em
  ordem alfabética; Prioridade/Dificuldade Alta→Média→Baixa; Na nossa mão
  Sim→Parcial→Não; Tempo em dias (1 mês = 30; Indefinido depois de todos);
  Custo numérico; Objetivo na ordem da lista. Arrastar coluna e mudar largura
  seguem iguais; arrastar linha fica desligado enquanto houver ordenação (aviso).
- **Projetos por pessoa:** faixa acima dos chips de objetivo com bolinha de
  iniciais, primeiro nome e quantos projetos (1º nível, responsável calculado
  conta; respeita os filtros); "Sem responsável" no fim. Passar o mouse
  mostra a lista de projetos da pessoa.
- Conferido num print de teste da faixa.

---
## 2026-12-01 (40ª entrada) — CBTH: cronograma de cobrança individual de estatuto e atas

Pedido da Karina (o pedido no grupo já foi enviado; começam as cobranças individuais). Só dados (Supabase); nenhum arquivo de código mudou. Script: `sql/2026-12-01_cbth_cobranca_estatutos.sql`. Backup antes: `bkp_2026_12_01_antes_cbth_cobranca` (revision 20954 → 20955).

- **Dash CBTH › Projetos (`projetos__cbth`):** em "Estatuto atualizado" das 21 federações membro com essa tarefa Não iniciada, 3 subtarefas novas (Isabela Castro, Não iniciado): "Cobrar estatuto e 3 últimas atas" (1º contato), "Reforçar cobrança" (+3 dias úteis) e "Ligar para cobrar" (+5 dias úteis).
- **Ondas:** Norte (AC, AM, PA, RO, RR) 02/12 · 07/12 · 14/12; Nordeste I (AL, BA, CE, MA) 03/12 · 08/12 · 15/12; Nordeste II (PB, PE, RN, SE) 04/12 · 09/12 · 16/12; Centro-Oeste/PR (DF, GO, MT, PR) 07/12 · 10/12 · 17/12; Sudeste/RS (MG, RJ, SP, RS) 08/12 · 11/12 · 18/12. Prazo final 18/12.
- **Fora:** SC e TO (estatuto já Finalizado); PI e MS (Troca), AP e ES (Lead).
- **Não mexido:** nenhuma tarefa existente (conferido: 974 itens antes, 1037 depois, 63 novos, 0 alterados, 0 removidos); datas da tarefa-mãe "Estatuto atualizado" seguem 01/06/2027. *(Registrado em 16/12: a entrada ficou pendente de envio ao repositório em 01/12.)*

---
## 2026-12-01 (39ª entrada) — Slack: item da mensagem à Kathy retirado do Próximos Passos

A Isabela marcou "Enviar mensagem à Kathy…" (`pj-lw27-n74`) como Finalizado na Dash em 01/12 (19:48 Brasília), confirmado por consulta. Só documentação; nenhum dado nem código mudou. Retirado de `Prox-Passos.md` o item "Slack: mandar a mensagem à Kathy", que ficou sem pendência.

---
## 2026-12-01 (38ª entrada) — Portugal: "Aprovar com Karina envio de Obs Member letter" passa para 02/12

Pedido da Isabela (finalizar amanhã). Só dados (Supabase); nenhum arquivo de código mudou. Backup antes: `bkp_2026_12_01_antes_pt_data`.

- **Dash (`pj-mwj8xs354td8`):** início e fim 01/12 → 02/12/2026; histórico registrado. Status segue Não iniciado.
- **Não mexido:** "Enviar a Observer Member letter" (`pj-cl-f14-p26-s4-c8`) já estava em 02/12, mesmo dia da aprovação.

---
## 2026-12-01 (37ª entrada) — "Excluir o grupo do Slack" concluída

Pedido da Isabela (ela fez o downgrade do Slack). Só dados (Supabase); nenhum arquivo de código mudou. Backup antes: `bkp_2026_12_01_antes_slack`.

- **Dash (`pj-lw27-n73`):** "Excluir o grupo do Slack" → Finalizado em 01/12.
- **Não mexido:** `pj-lw27-n74` (mensagem à Kathy sobre o fim da cobrança do Slack) segue Não iniciado, prazo 09/12.

---
## 2026-12-01 (36ª entrada) — Aba "Women's Committee" removida da Dash

Pedido e OK da Isabela (a compilação das respostas não é mais necessária). Desfaz a 13ª entrada no código.

- **`index.html`:** removidos os 4 acréscimos da 13ª entrada (botão do menu, `comite-view` com o iframe, `nav-comite` em `NAV_VIEWS` e o carregamento ao clicar). Só linhas removidas (16), nenhuma outra alterada. Checagem de sintaxe dos scripts com o mesmo resultado antes e depois (o único alerta é do trecho com `<script>` dentro de texto, já existente antes); nenhuma referência restante a `nav-comite`, `comite-view`, `comite-frame` ou `relatorio-comite`.
- **`relatorio-comite.html`:** apagado do repositório (continua no histórico do git).
- **Preservado:** tabela `wpf_wc_relatorio` no Supabase (relatório, edições e comentários) e `sql/2026-12-01_relatorio_comite.sql`, sem alteração. Formulário `womens-committee.html`, tarefas/frente "Comitê" e CRM "Membros - Comitê Fem" não foram tocados.
- **Docs:** retirados do `Prox-Passos.md` os itens "Women's Committee (aba da Dash): conferir no login real" e "Relatório do comitê: limpar a coluna Em poucas palavras".

---
## 2026-12-01 (35ª entrada) — Slovakia: candidato Banco Casino Bratislava e 1ª tentativa registrada

Pedido e OK da Isabela. Só dados (Supabase) e documentação; nenhum arquivo de código mudou. Backups antes: `bkp_2026_12_01_antes_sk_pesquisa` e `bkp_2026_12_01_antes_sk_envio`.

- **Pesquisa:** não há federação nacional ativa com contato verificável (a "Slovak Poker Federation" de Dag Palovič só aparece em fontes antigas; a SPA, IČO 42133441, só tem entrada de registro). Escolhido o Banco Casino Bratislava, maior sala de poker do país (aprovado pela Isabela). Legal: Lei 30/2019, regulador ÚRHH; poker só com licença.
- **Envio:** e-mail enviado em 01/12 19:19 (Brasília) a info@bancocasino.sk, Karina em cópia, conferido no Gmail (assunto "Banco Casino Bratislava and the World Poker Federation"). A Isabela editou o rascunho: o texto enviado pergunta só quem é a pessoa certa no Banco Casino (sem a pergunta sobre federação).
- **Dash (`pj-cl-f14-p30`):** `-r1`, `-r2`, `-r5`, `-r6` → Finalizado em 01/12; `-r3` 08/12, `-r4` 15/12, `-r7` 22/12.
- **CRM (`members2`, Slovakia):** empresas `emp_sk_banco` (info@bancocasino.sk) e `emp_sk_spa` (só registro); interações `int_cl_sk01` e `int_cl_sk02`.
- **Docs:** em `Prox-Passos.md`, removidas 2 cópias repetidas do item da Slovenia e os 2 itens da Serbia já resolvidos (PSS e "próxima opção"); incluído o item da Slovakia.

---
## 2026-12-01 (34ª entrada) — Serbia: 1ª tentativa ao Grand Casino Admiral registrada

Pedido e OK da Isabela. Só dados (Supabase); nenhum arquivo de código mudou. Backup antes: `bkp_2026_12_01_antes_rs_envio2`.

- **Envio:** e-mail enviado em 01/12 19:04 (Brasília) a info@gcb.rs, Karina em cópia, conferido no Gmail (assunto "Grand Casino Admiral poker and the World Poker Federation"). Sem devolução no momento do registro.
- **Dash (`pj-cl-f14-p29`):** `-r2`, `-r5`, `-r6` → Finalizado em 01/12; `-r3` 08/12, `-r4` 15/12, `-r7` 22/12.
- **CRM (`members2`, Serbia):** interação `int_cl_rs04`.

---
## 2026-12-01 (33ª entrada) — Serbia: e-mail à PSS devolvido; próxima opção (Grand Casino Admiral / Poker Tours)

Pedido e OK da Isabela. Só dados (Supabase); nenhum arquivo de código mudou. Backup antes: `bkp_2026_12_01_antes_rs_bounce` (projetos e members2).

- **Motivo:** o e-mail à PSS (np@pokerss.rs) voltou no Gmail: domínio pokerss.rs inexistente (NXDOMAIN). Sem atividade da PSS desde 2014 e sem redes sociais próprias encontradas.
- **Dash (`pj-cl-f14-p29`):** `-r2` e `-r6` voltaram a Não iniciado (02/12); `-r5` voltou a Em andamento; `-r3` 09/12, `-r4` 16/12, `-r7` 23/12. `-r1` segue Finalizado. Histórico registrado em cada tarefa.
- **CRM (`members2`, Serbia):** PSS marcada como "e-mail devolvido, provavelmente inativa"; Grand Casino Admiral com info@gcb.rs, +381 11 22 02 800 e en.grandcasinobeograd.rs (fonte: página de 2019 da Kongres Magazine, e-mail não verificado); interação `int_cl_rs03`.
- **Ressalva:** a Poker Tours (+45 70 2000 80, pokertours.dk, facebook.com/pokertours) não tem e-mail público; ambas as opções são operadores comerciais, não federação.

---
## 2026-12-01 (32ª entrada) — Slovenia: candidato Poker zveza Slovenije, CRM e 1ª tentativa

Pedido e OK da Isabela. Só dados (Supabase) e um e-mail enviado por ela; nenhum arquivo de código mudou. Backups: `bkp_2026_12_01_antes_si_pesquisa` e `bkp_2026_12_01_antes_si_envio`.

- **Slovenia (`pj-cl-f14-p31`):** `-r1`, `-r5` (pesquisa e contatos) → Finalizado em 01/12. E-mail enviado em 01/12 18:56 (Brasília) a info@poker-zveza.si, Karina em cópia, conferido no Gmail: `-r2` e `-r6` → Finalizado; `-r3` 08/12, `-r4` 15/12, `-r7` 22/12.
- **CRM (`members2`, Slovenia):** empresas Poker zveza Slovenije (Federação, info@poker-zveza.si, poker-zveza.si), HIT Casino Perla e Mond Casino (mond@hit.si), estas duas como reserva; contato Zoran Špindler (representante legal no registro; função na federação não confirmada); interações `int_cl_si01` (pesquisa, ranking e ressalvas) e `int_cl_si02` (1ª tentativa). Campo `torneios` mantido.
- **Ressalvas:** federação registrada em 2023, só e-mail geral; o e-mail enviado saiu com um erro de digitação ("organizatons"), sem consequência para o registro.

---
## 2026-12-01 (31ª entrada) — Netherlands: 1ª tentativa registrada; comitê: 2 tarefas removidas; Serbia: candidato PSS e CRM

Pedido e OK da Isabela. Só dados (Supabase); nenhum arquivo de código mudou. Backups antes: `bkp_2026_12_01_antes_nl_envio` e `bkp_2026_12_01_antes_rs_pesquisa` (projetos e members2).

- **Netherlands:** e-mail enviado ao ONK Poker em 01/12 (conferido no Gmail; Karina em cópia). `-r2`, `-r5`, `-r6` → Finalizado; `-r3` 08/12, `-r4` 15/12, `-r7` 22/12. Interação `int_cl_nl02` no CRM.
- **Comitê:** removidas as tarefas "Incluir as integrantes do comitê no grupo do WhatsApp" e "Enviar a mensagem de boas-vindas ao grupo".
- **Serbia (`pj-cl-f14-p29`):** `-r1` (Pesquisar candidato) → Finalizado, candidato Poker Savez Srbije; `-r5` (Coletar os contatos) → Em andamento. Demais tarefas e datas inalteradas.
- **CRM (`members2`, Serbia):** empresas PSS (Federação, np@pokerss.rs, pokerss.rs), Grand Casino Admiral Belgrade e Poker Tours (organizador do Scandinavian Open Poker Championship, tel. +45 70 2000 80), como opção reserva; interação `int_cl_rs01` com ranking, legal e ressalvas. Campo `torneios` mantido. Sem contato com nome: nenhum publicado.
- **Serbia, envio (mesma entrada):** e-mail enviado em 01/12 18:50 (Brasília) a np@pokerss.rs, Karina em cópia, conferido no Gmail (assunto "Poker Savez Srbije and the World Poker Federation"). `-r2`, `-r5`, `-r6` → Finalizado; `-r3` 08/12, `-r4` 15/12, `-r7` 22/12. Interação `int_cl_rs02` no CRM. Backup: `bkp_2026_12_01_antes_rs_envio`.
- **Ressalvas:** PSS sem atividade confirmada (página do IFMP de 2019) e pokerss.rs não abriu em 01/12; o e-mail np@pokerss.rs vem só do IFMP.

---
## 2026-12-01 (30ª entrada) — Netherlands: candidato escolhido (ONK Poker), CRM e rascunho do e-mail

Pedido e OK da Isabela. Só dados (Supabase) e um rascunho no Gmail dela (não enviado); nenhum arquivo de código mudou. Backup antes: tabela `bkp_2026_12_01_antes_nl_pesquisa` (projetos e members2).

- **Projetos:** `pj-cl-f14-p23-s1-r1` (Pesquisar candidato, Netherlands) → Finalizado, 01/12/2026. Nada mais mudou.
- **CRM (`members2`, Netherlands):** empresas ONK Poker (Outros, info@onkpoker.nl) e Stichting Nederlandse PokerBond (Federação, 2ª opção, atividade não confirmada); contatos Mathijs Jonkers e Evert-Jan van IJzendoorn (cofundadores do ONK Poker); interação "Pesquisa" com o ranking, o porquê e as ressalvas. Campo `torneios` mantido.
- **Ressalva registrada:** em consulta pública ao governo, o ONK Poker disse ter receita da promoção de cassinos online (critério de independência do guia).
- **Rascunho de e-mail** (Gmail da Isabela, para info@onkpoker.nl, Karina em cópia): não enviado; falta o OK da Isabela.

---
## 2026-12-01 (29ª entrada) — Respostas à Lupe e à Maureen marcadas como enviadas

Pedido da Isabela (ela enviou os e-mails). Só dados (seção `projetos`). Backup antes: tabela `bkp_projetos_2026_12_01_antes_envios`. As duas tarefas "Enviar a resposta à Lupe" e "à Maureen" (Comunicação com o comitê) passaram a Finalizado, 01/12/2026. Nada mais foi alterado.

---
## 2026-12-01 (28ª entrada) — IFMP (Kathy) em "Projetos a desenvolver com federações"

Pedido e OK da Isabela. Só dados (seção `projetos`, Supabase); nenhum arquivo de código mudou. Backup antes: tabela `bkp_projetos_2026_12_01_antes_ifmp`. Gravação com trava de linha; ids únicos conferidos.

- **Nova etapa "IFMP"** dentro de "Projetos a desenvolver com federações" (`pj-mx55vq35bwd6`), com: combinar como e quando conversar com a Kathy (tarefa movida de "Projetos WPF", mesmo id); entender como o IFMP funcionaria e o que precisamos providenciar do nosso lado; mapear países-alvo (2 tarefas); avaliar o encaixe na WPF (riscos e contrapartidas/custos); devolver os próximos passos à Kathy. Datas e responsáveis são sugestões.
- Removido o grupo vazio "Kathy (IFMP)" de "Projetos WPF" (antes "Projetos fora do comitê", renomeado na Dash). Ficou só o da Maureen.
- **Não mexi no USA National Program da Lupe:** já tinha sido movido na Dash para dentro de 🇺🇸 United States of America ("Projeto USA National Program"). Mantido onde está.

---
## 2026-12-01 (27ª entrada) — Ecuador e Panamá: reorganizados para reiniciar o processo com novo candidato

Pedido e OK da Isabela. Só dados (seção `projetos`, Supabase); nenhum arquivo de código mudou. Backup antes: tabela `bkp_projetos_2026_12_01_antes_ec_pa_reiniciar`. Gravação com trava de linha sobre a versão mais recente (a revisão andou com saves da Dash durante o trabalho, então o backup pode estar um pouco atrás); ids únicos conferidos.

- **Em cada país:** "Abrir a federação", "Coletar documentos" (com as filhas) e "Verificar documentos" passaram para dentro de "Buscar e contatar candidato" (ids, histórico e datas preservados). No Panamá, "Apresentar a WPF" também entrou (já estava assim no Ecuador).
- **"Reiniciar o processo":** recebeu a cópia de "Buscar e contatar candidato", só com as tarefas principais (Pesquisar, Contatar, Receber a resposta, Recontatar, Apresentar a WPF, Abrir a federação, Coletar documentos com Estatuto e Registro, Verificar documentos), não iniciada e sem datas. Cobranças e background check ficaram só nos originais. No Ecuador a tarefa já existia (Isabela); no Panamá foi criada (Karina, prazo 07/12).
- **Panamá:** removidas "Tirar o país do site" e "Reiniciar o processo de contato" (o país já não está no site). Criada "Efetuar background check dos candidatos" (Isabela, finalizada, 17/11, como no Ecuador; a data é a do Ecuador, ajustar se for outra).
- A Dash recalcula status e contadores ao abrir; os pais podem mudar de status (antes finalizados, agora com tarefas bloqueadas ou em andamento dentro).

---
## 2026-12-01 (26ª entrada) — 2027: chip "Sem objetivo" e acabamento de Tempo/Custo

Pedido e OK da Karina. Só código (`index.html`, bloco 2027).

- Chips do topo: último chip, cinza, "Sem objetivo" (x/total; clicar filtra
  os projetos sem objetivo, clicar de novo tira — usa o filtro `SEM_FRENTE`
  que já existia).
- Tempo e Custo com a mesma letra (12,5px, mesma cor); número e unidade do
  Tempo colados (`field-sizing: content`); cabeçalhos de Prioridade,
  Dificuldade, Na nossa mão, Tempo e Custo centralizados, como o conteúdo.
- Conferido num print de teste.

---
## 2026-12-01 (25ª entrada) — 2027: novas cores dos objetivos, "Na nossa mão", Tempo em dias/meses e Custo centralizado

Pedido e OK da Karina.

**Código (`index.html`, bloco 2027):**
- Cores: Autoridade Comunidade azul #2f6fd0, Autoridade Membros azul piscina
  #17a2c4, Autoridade Stakeholders roxo claro #a98ae0, Caminho do Mundial roxo
  #7a4ab5 (chip e barrinha). O bloco CSS das cores foi refeito num só.
- "100% na nossa mão?" → **Na nossa mão**; "Tempo que demora" → **Tempo**
  (também no Histórico). Larguras 130px.
- Tempo deixou de ser texto livre: número + dias/meses, ou Indefinido
  (`lerTempo`/`montarTempo`; guarda "3 meses", "14 dias", "1 mês",
  "Indefinido"). Escolher dias/meses sem número começa em 1. Centralizado.
- Custo centralizado. Recuo dos níveis 5 e 6 alinhado ao corte de 12px.

**Banco:** backup `bkp_projetos_2027_2026_12_01_antes_tempo` (revision 12936 → 12937).
- Tempos convertidos: 3 semanas → 21 dias; 2 semanas → 14 dias; 1 semana → 7
  dias; Indeterminado → Indefinido; textos com "cerca de/uns" → só o número
  e a unidade. Cada troca no Histórico.
- "Federações que já existem: cerca de 3 meses" foi pra Descrição do 43/50
  Federações Nacionais; "Custo de 0 a 15 mil" pra Descrição do Online.

---
## 2026-12-01 (24ª entrada) — 2027: Autoridade Comunidade de volta (roxo claro); WPF APP com esse objetivo

Pedido e OK da Karina.

- Código (`index.html`, bloco 2027): "Autoridade Comunidade" (`comunidade`)
  volta como 1ª opção do Objetivo, cor roxo claro #a98ae0 (chip e barrinha).
  Ordem: Comunidade · Membros · Stakeholders · Caminho do Mundial.
- Banco: WPF APP ganhou o objetivo Autoridade Comunidade (não tinha nenhum),
  com entrada no Histórico. Backup `bkp_projetos_2027_2026_12_01_antes_app_comunidade`
  (revision 12935 → 12936).

---
## 2026-12-01 (23ª entrada) — 2027: cabeçalho sem ícones e responsável com uma letra só

Pedido e OK da Karina. Só código (`index.html`, bloco 2027); Projetos não mudou.

- Nomes das colunas sem o ícone na frente (Aa, @, ⚑, ▲, ◑, $…): `tituloCol`
  devolve só o título.
- Responsável calculado (linha com algo dentro) estava maior e cinza; agora
  tem a mesma letra (12,5px), cor e recuo dos outros. Continua sem abrir a
  lista ao clicar (é calculado; a dica ao passar o mouse diz isso).

---
## 2026-12-01 (22ª entrada) — 2027: 3 objetivos com novas cores, nome mais perto da borda e linhas mais baixas

Pedido e OK da Karina. Só código (`index.html`, bloco 2027). A Karina já tinha
tirado Autoridade Comunidade dos 4 projetos pela Dash; banco não mexido.

- Objetivo com 3 opções: Autoridade Membros (azul #2f6fd0), Autoridade
  Stakeholders (azul piscina #17a2c4) e Caminho do Mundial (roxo #7a4ab5).
  Autoridade Comunidade saiu. Barrinha da linha segue a mesma cor.
- Começo da linha mais enxuto: recuo de 20px → 8px (12px a menos em cada
  nível) e setinha e "+" numa casinha só (com algo dentro: setinha; o "+" de
  nova filha aparece ao passar o mouse, depois do nome). Substitui a regra de
  13/10 das "duas casinhas fixas".
- Linhas mais baixas: Tempo que demora virou campo de uma linha (corta com
  "…"; texto inteiro ao passar o mouse e ao clicar) e as células têm 3px em
  cima e embaixo.
- Conferido num print com a folha de estilo da Dash (linhas de exemplo).

---
## 2026-12-01 (21ª entrada) — 2027: "Autoridade" vira "Objetivo", cor por objetivo, texto centralizado e primeira camada removida

Pedido e OK da Karina.

**Código (`index.html`, só bloco 2027):**
- Coluna "Autoridade" passa a se chamar **Objetivo** (mesmo campo `frs`).
  Opções: Autoridade Comunidade (`comunidade`), Autoridade Membros (`membro`),
  Autoridade Stakeholders (`stakeholders`) e Caminho do Mundial (`mundial`,
  novo). Mídia saiu. Chips do topo, filtro ("Sem objetivo"), dica da barrinha
  e Histórico usam os nomes novos.
- Cada objetivo tem uma cor (Comunidade verde #3b8a3e, Membros azul #2f6fd0,
  Stakeholders roxo #7a4ab5, Caminho do Mundial laranja dourado #c98a14) no
  chip e na barrinha do começo da linha (tons mais claros nos níveis de
  dentro; sem objetivo = cinza). Com mais de um objetivo, a barrinha usa o 1º
  na ordem da lista.
- Prioridade, Dificuldade e "100% na nossa mão?" com o texto centralizado.
- A coluna "Objetivo" antiga (`objs`) já estava fora da tabela desde 27/11;
  não foi mexida.

**Banco (`projetos_2027`):** backup `bkp_projetos_2027_2026_12_01_antes_tirar_camada`
(revision 12919 → 12920).
- Apagadas as linhas Estrutura Institucional, Caminho do Mundial e Integração
  TDA-WPF; os 16 projetos de dentro subiram para o primeiro nível, na mesma
  ordem, com tudo o que tinham. WPF APP não mudou.
- Os 6 de Caminho do Mundial ganharam o objetivo Caminho do Mundial; Ladies
  Weekend 2027 (só tinha Mídia) ficou só com Caminho do Mundial.
- Histórico de cada projeto que subiu registra a mudança (autor "Claude (a
  pedido da Karina)").

---
## 2026-12-01 (20ª entrada) — 2027: colunas preenchidas no WPF APP; Integração TDA-WPF regravada (só banco da Dash)

Pedido e respostas da Karina (uma resposta valendo para todos do WPF APP).
Backup antes: tabela `bkp_projetos_2027_2026_12_01_antes_app` (revision
12917, já sem a Integração). Nenhum arquivo de código foi alterado.

- **Integração regravada:** às 16h17 a Dash aberta da Karina (ainda na versão
  anterior) salvou por cima e apagou os valores da entrada anterior. Os mesmos
  valores foram gravados de novo. A Karina tirou a linha "TDA" do WPF APP
  nesse salvamento; isso foi mantido.
- WPF APP (Jogador, Torneios e Clubes, Federações (Networking, etc)):
  Comunidade e Membro · Média · Média · Sim · "3 meses" · R$ 0 (as taxas das
  lojas Apple/Google não contam: a WPF já paga — Karina).
- Responsáveis sem mudança. Histórico de cada campo com autor "Claude (a
  pedido da Karina)". Revision final 12919.

---
## 2026-12-01 (19ª entrada) — 2027: colunas preenchidas em Integração TDA-WPF (só banco da Dash)

Pedido e respostas da Karina. Backup antes: tabela
`bkp_projetos_2027_2026_12_01_antes_integracao` (revision 12917 → 12918).
Nenhum arquivo de código foi alterado. A Karina tinha tirado "Aprimorar/Crescer
a parceria" e subido as 4 linhas de dentro; "Formalizar a parceria" ficou vazio
(pedido dela). Ordem: Autoridade · Prioridade · Dificuldade · 100% na nossa
mão? · Tempo · Custo.

- Site da TDA: Stakeholders · Baixa · Baixa · Sim · "2 semanas" · R$ 0.
- Divulgação do App como ferramenta: Stakeholders (saiu Comunidade) · Baixa ·
  Baixa · Sim · "1 semana" · R$ 0.
- TDA em outros continentes: Stakeholders · Média · Média · Não · "3 meses" · R$ 0.
- Ativo ao dealers (dealer school): Stakeholders · Baixa · Média · Sim · "3
  meses" · R$ 0.
- Responsáveis sem mudança. Histórico de cada campo com autor "Claude (a
  pedido da Karina)".

---
## 2026-12-01 (18ª entrada) — Projetos: Ladies Weekend 2027 estruturado em etapas e tarefas

Pedido e OK da Isabela. Só dados (seção `projetos`, Supabase); nenhum arquivo de código mudou. Backup antes: tabela `bkp_projetos_2026_12_01_antes_lw2027_estrutura`. Revisão 21420 → 21421; nada fora de `pj-lw27` foi alterado (conferido contra o backup), ids únicos, Newsletter intacto.

- **`pj-lw27` agora tem 7 etapas** (substituem as 2 criadas na 15ª entrada, que eram da própria sessão): Definições do evento (decisões sem responsável); Preparar a reunião de 06/01 (inclui garantir o retorno da Luana sobre a data, Karina e Leonardo); Regras e diretrizes (só Karina e Isabela, rascunho em 29/01); Material de apoio para patrocínio (sem responsáveis, datas alinhadas às regras); Comitê: projetos e cargos (fevereiro), com os cargos Global Affairs, Marketing e Head da África e, em cada um, sugestões de nomes com tarefas; Comunicação com o comitê (itens de hoje já finalizados ou em andamento; grupo do WhatsApp, boas-vindas, exclusão do grupo do Slack e aviso à Kathy sobre a cobrança); Projetos fora do comitê (Lupe/USA National Program, Kathy/IFMP, Maureen).
- Sedes e organizadores ficou de fora por enquanto (depende de 06/01).
- Datas e responsáveis são sugestões; nomes dos cargos vêm do relatório e estão marcados como não verificados.

---
## 2026-12-01 (17ª entrada) — 2027: colunas preenchidas em Caminho do Mundial (só banco da Dash)

Pedido e respostas da Karina, um projeto por vez. Backup antes: tabela
`bkp_projetos_2027_2026_12_01_antes_caminho` (revision 12916 → 12917).
Nenhum arquivo de código foi alterado. Ordem: Autoridade · Prioridade ·
Dificuldade · 100% na nossa mão? · Tempo · Custo.

- Agenda Nacionais: Membro · Média · Baixa · Sim · "umas 2 semanas de trabalho" · R$ 0.
- Ladies Weekend 2027: Mídia (saiu Comunidade) · Alta · Média · Não · "cerca
  de 10 meses pra ficar pronto" · R$ 30.000 (Karina: "média 30 mil").
- Ladies Nations Cup/Continental: Comunidade (saiu Mídia) · Alta · Alta · Não
  · "10 meses" · R$ 30.000.
- Nations Cup (além do Asia): Comunidade (saiu Mídia) · Média · Alta · Não ·
  "uns 8 meses" · R$ 12.000.
- Ranking: Comunidade (saiu Membro) · Média · Média · Sim · "2 meses" · R$ 0.
- Online: Comunidade · Média · Média · Sim · "6 meses · custo de 0 a 15 mil" ·
  R$ 15.000 (teto da faixa; a faixa ficou escrita no Tempo).
- Responsáveis sem mudança (Ranking e Online seguem sem ninguém). Cada campo
  gravado entrou no Histórico da linha (autor "Claude (a pedido da Karina)").

---
## 2026-12-01 (16ª entrada) — 2027: colunas preenchidas em Estrutura Institucional (só banco da Dash)

Pedido e respostas da Karina, um projeto por vez. Backup antes: tabela
`bkp_projetos_2027_2026_12_01_antes_estrutura` (revision 12911 → 12912).
Nenhum arquivo de código foi alterado.

- 43/50 Federações Nacionais: Membro · Alta · Média · Sim · "Federações que
  já existem: cerca de 3 meses" · custo em branco ("não tem").
- Comunicação parruda com membros: Membro · Média · Baixa · Sim · "3 semanas
  mais ou menos" · R$ 0.
- Redução de gastos: sem Autoridade · Baixa · Baixa · Sim · "1 dia" · R$ 0.
- Patrocínio Mundial: Stakeholders · Alta · Alta · Não · "Indeterminado" ·
  custo em branco (indefinido).
- Patrocínio Comitê/LW: Stakeholders · Média · Média · Sim · "Indefinido" · R$ 0.
- Ordem: Autoridade · Prioridade · Dificuldade · 100% na nossa mão? · Tempo ·
  Custo. Responsáveis confirmados sem mudança (Redução de gastos segue sem
  ninguém). Cada campo gravado entrou no Histórico da linha (autor "Claude (a
  pedido da Karina)").

---
## 2026-12-01 (15ª entrada) — Projetos: Ladies Weekend 2027 e Newsletter de final de ano; relatório do comitê atualizado

Pedido e OK da Isabela. Só dados (seção `projetos` no Supabase); nenhum arquivo de código mudou.

- **Novo projeto "Realizar Ladies Weekend 2027"** (`pj-lw27`, frente Comitê, prioridade e dificuldade altas), com dois blocos:
  - *Perguntas em aberto* (6, até 06/01/2027): data; simultâneo ou não; seguir com o continental; continental simultâneo; como encaixar o online; pacote padrão, ranking e título.
  - *Preparar a reunião de 06/01* (6): proposta de data e cenários (Karina), opções e números (Leonardo), organizadores (Lupe), online (Isabela), Ásia (Kathy), projetos do comitê.
- **Novo subprojeto "Newsletter de final de ano"** (`pj-nl27`) dentro de "Comunicação com Membros": coletar o que fizemos com as federações, escrever, revisar, aprovar, enviar e avisar todos (dez/2026).
- **Backup:** tabela `bkp_projetos_2026_12_01_antes_lw2027_newsletter`. Gravação com trava de linha; revisão 21419 → 21420; só acréscimos (itens existentes idênticos, ids únicos).
- **Relatório do comitê (aba Women's Committee):** conteúdo atualizado no banco (`wpf_wc_relatorio`): decisões pendentes (3), projetos (incl. USA National Program da Lupe e sugestões da Maureen), e-mails mais curtos. Backups `old:*` na mesma tabela.
- **Por quê:** preparar a reunião de 06/01 e registrar o newsletter pedido.

---
## 2026-12-01 (14ª entrada) — 2027: colunas de prioridade, nossa mão, tempo, dificuldade, custo e responsável

Pedido e OK da Karina. Só no bloco "2027" do `index.html` (a Projetos não mudou).

- **Passam a aparecer:** Responsável, Prioridade e Dificuldade (já existiam
  na 2027, mas nasciam ocultas). Escolha da Karina: usar as que existiam.
- **Colunas novas:** "100% na nossa mão?" (Sim verde · Parcial amarelo · Não
  vermelho; campo `nossaMao`), "Tempo que demora" (texto livre; campo
  `tempo`) e "Custo" (valor em R$; campo `custo`, guardado como número;
  aceita "5000", "5.000", "1.234,56" e mostra "R$ 1.234,56").
- As novas entram no Histórico, no arraste de cópia (célula e linha
  inteira) e no menu ⋯ de ocultar/mostrar.
- Colunas ocultas: chave nova `wpf_p27_ocultas_v4`. Quem tinha a v3 mantém
  o que escondeu, menos essas 6 colunas, que passam a aparecer.
- Testado num navegador sem tela, com linha de teste em nome da Karina Bupp e
  sem acesso ao banco. Falta conferir no login real.
- `CATALOGO_PERMISSOES`: sem permissão nova (são colunas da 2027, que já tem
  a permissão `p27`).

---
## 2026-12-01 (13ª entrada) — Nova aba "Women's Committee" na Dash: relatório das respostas do formulário

Pedido da Isabela. O relatório das respostas do formulário Guidelines and
Projects (decisões pendentes, projetos, o que foi combinado em 30/11, respostas
de cada pessoa e da equipe, com rascunhos de e-mail em inglês) virou uma aba da
Dash, com edições e comentários salvos para toda a equipe.

- Nova página `relatorio-comite.html` (mesmo login da Dash, mesma sessão
  `wpf_sb_auth`, aberta num iframe como o Observer). O texto do relatório fica
  no banco, não no arquivo, porque o repositório é público.
- Nova tabela `wpf_wc_relatorio` (chave, valor jsonb, autor, updated_at) com RLS:
  só quem tem acesso à Dash lê e grava (`wpf_tem_acesso()`); anônimo sem acesso.
  Guarda a linha `base` (relatório), `ed:<seção>:<n>` (edições de respostas e
  e-mails) e `cm:<id>` (comentários). Cada edição grava só a sua linha, então
  duas pessoas em campos diferentes não se sobrescrevem; no mesmo campo vale a
  última a salvar. Script em `sql/2026-12-01_relatorio_comite.sql`.
- `index.html`: 4 acréscimos, nenhuma linha existente alterada: botão
  "Women's Committee" no menu, `comite-view` com o iframe, entrada em
  `NAV_VIEWS` e carregamento da página ao clicar (mesmo padrão do Observer).
- Testado com o Supabase simulado: abre as 12 páginas, salva a edição, recarrega
  e mantém, comentário grava e volta. Login real ainda não conferido.
- Onde: `relatorio-comite.html` (novo), `index.html`, `sql/2026-12-01_relatorio_comite.sql`,
  Supabase `wpf_wc_relatorio`. Nenhum dado existente foi alterado.

---
## 2026-11-30 (12ª entrada) — Exportação dos Formulários (observer.html): projetos legíveis

Pedido da Isabela. O CSV da página de respostas (`observer.html`) trazia
"[object Object]" nas respostas de "Tell us about your project" do Comitê
Feminino. Os dados estavam completos no Supabase; o erro era do código.

- Causa: `textoDe` juntava listas com vírgula, e os projetos são uma lista de
  objetos (nome, why, how, needs).
- Correção: listas de objetos saem como "Projeto 1: nome | Why: … | How: … |
  Needs: …", o mesmo formato da guia Formulários da Dash. Vale para a tabela, o
  detalhe da resposta e o CSV. Listas simples e anexos seguem iguais.
- Testado com as respostas reais (Kathy, Lupe) e com os formatos antigos.
- Onde: `observer.html`. Nenhum dado nem a Dash (`index.html`) foi alterado.

---
## 2026-11-30 (11ª entrada) — Portugal: tarefas da Karina ajustadas de novo (só banco da Dash)

Pedido da Isabela (o prazo do Observer Member começa com o envio da carta, em
01/12), com backup `bkp_projetos_2026_11_30_antes_portugal_karina2`. Substitui
as datas da 10ª entrada. Nenhum arquivo de código foi alterado.

- Coletar informações pro site (Links, Fotos, Board): 15/12. Criar página no
  site: 18/12. Postar página no site: 22/12.
- Abrir a federação: 15/01/2027. Verificar documentos continua em 15/02/2027.

---
## 2026-11-30 (10ª entrada) — Portugal: tarefas da Karina com os novos prazos (só banco da Dash)

Pedido da Isabela, com backup `bkp_projetos_2026_11_30_antes_portugal_karina`.
Nenhum arquivo de código foi alterado. Mesma premissa da 9ª entrada (carta
enviada em 01/12/2026).

- Coletar informações pro site (Links, Fotos, Board): 03/12 → 18/01/2027.
- Criar página no site: 08/12 → 25/01/2027. Postar página no site: 09/12 → 28/01/2027.
- Abrir a federação: 23/11 → 29/01/2027 (mesmo prazo das Filipinas).
- Verificar documentos: 26/11 → 15/02/2027.
- Status, responsáveis e tarefas finalizadas ou canceladas não mudaram. Cada
  tarefa alterada recebeu uma entrada no Histórico.

---
## 2026-11-30 (9ª entrada) — Portugal: prazos com a Observer Member letter (só banco da Dash)

Pedido da Isabela, com backup `bkp_projetos_2026_11_30_antes_portugal_carta`.
Nenhum arquivo de código foi alterado.

- Premissa: carta enviada em 01/12/2026, então os 6 meses de Observer Member
  terminam em 01/06/2027.
- "Aprovar com Karina envio de Obs Member letter": 01/12. Nova: "Enviar a
  Observer Member letter" (02/12, Isabela).
- Novas cobranças da Isabela: 3ª 16/12, 4ª 18/01, 5ª 15/02, 6ª 15/03, 7ª 12/04;
  cobrança final + "Avisar que não dá pra manter a posição" em 17/05/2027.
- "Tirar o país do site" e "Reiniciar o processo de contato": 07/12 → 01/06/2027.
- Datas do pai (Coletar documentos, Portugal, Europa e 50 Federações Membros)
  cresceram até 01/06/2027. Tarefas canceladas e demais tarefas de Portugal
  ficaram como estavam.

---
## 2026-11-27 (14ª entrada) — 2027: chips de Autoridade no topo; selecionar várias linhas

Pedido e OK da Karina (19:30–19:45). Só no bloco "2027" do `index.html`.

- **Topo:** embaixo do logo ficam só os chips de **Autoridade** (Comunidade,
  Membro, Mídia, Stakeholders, em cinza), com x/total. Clicar filtra e
  clicar de novo tira. Saíram os chips de objetivo, a lateral (13ª entrada)
  e a **coluna Objetivo** (tirada de `COLUNAS`; o campo `objs` continua
  guardado, sem uso). Larguras padrão: Nome 480, Descrição 300, Autoridade
  320.
- **Selecionar várias linhas e colocar dentro de outra:** caixinha no começo
  da linha (aparece ao passar o mouse, ou sempre que há seleção). Com 1+
  marcadas, aparece uma barra "N selecionadas · Colocar dentro de ▾ ·
  Limpar". O destino é escolhido numa lista com busca; destinos inválidos
  (passaria de 6 níveis ou entraria nela mesma) ficam apagados. Se uma
  marcada está dentro de outra marcada, vai junto com a mãe. Usa o mesmo
  `moverLinha` do arrastar (Histórico igual), e um Ctrl/Cmd+Z desfaz o
  movimento inteiro.
- **Testes:** no Chromium headless, 2 linhas marcadas entraram na linha
  escolhida, o Ctrl+Z voltou tudo e não houve erro de JS.

---
## 2026-11-27 (13ª entrada) — 2027: objetivos sob o logo; Frentes viram "Autoridade" na lateral

Pedido e OK da Karina (19:23–19:35). Só no bloco "2027" do `index.html`.

- **Objetivos:** "Autoridade" saiu da lista; ficaram **Caminho do Mundial**
  (azul `#2f6fd0`) e **Gasto** (roxo `#7b4fe0`). Os chips agora ficam
  embaixo do logo. Marcações antigas de "autoridade" em `objs` são
  descartadas ao carregar.
- **"Frentes" passou a se chamar "Autoridade"** (coluna, lista do "+",
  Histórico). Comunidade, Membro, Mídia e Stakeholders ficam em tons de
  cinza, do escuro ao claro. O campo continua `frs`.
- **Lateral esquerda:** chips de Autoridade com x/total (contando dentro do
  objetivo filtrado). Clicar filtra e clicar de novo tira. Eles substituem
  o menu Frente, que foi escondido (`.p27-direita`). HTML novo:
  `.p27-meio` › `#p27-lateral` + `.p27-meio-tabela`. No celular a lateral
  vira uma linha.
- **Larguras padrão:** Nome 430, Descrição 210, Objetivo 190, Autoridade 240.

---
## 2026-11-27 (12ª entrada) — 2027: frentes em roxo; sem barra de rolagem do topo

Pedido e OK da Karina (19:14–19:20). Só no bloco "2027" do `index.html`.

- Chips das Frentes em tons de roxo, do escuro ao claro: Comunidade
  `#3b0f7a`, Membro `#6d28d9`, Mídia `#c4b5fd` e Stakeholders `#e9e2fd`. Nos
  dois claros, o texto é roxo-escuro (`TXT_FR`).
- A barra de rolagem extra acima da tabela (`#p27-rolagem-topo`) foi
  escondida. A rolagem normal da tabela continua.

---
## 2026-11-27 (11ª entrada) — 2027: coluna Descrição

Pedido e OK da Karina (19:05–19:15).

- **`index.html`, só no bloco "2027":** a coluna "Critério de conclusão" da
  2027 virou **"Descrição"** (mesmo campo `criterio`; placeholder e
  Histórico dizem "Descrição"). Ela aparece logo depois de Nome. Na
  Projetos continua "Critério de conclusão". As colunas ocultas usam a
  chave nova `wpf_p27_ocultas_v3` (Nome, Descrição, Objetivo e Frentes
  visíveis). As larguras padrão ficaram Nome 480, Descrição 280, Objetivo
  250 e Frentes 270.
- **Banco:** não mexi. A Karina já tinha tirado "(eles + a gente)" do nome
  da linha da TDA pela tela, com a Dash aberta. Gravar por fora
  arriscaria ser sobrescrito pela aba dela, então a descrição dessa linha
  fica pra ela digitar.

---
## 2026-11-27 (10ª entrada) — 2027: chips de objetivo, Objetivo/Frentes múltiplos, 10 projetos

Pedido e OK da Karina (18:46–19:05).

- **`index.html`, só no bloco "2027" (prefixo `p27-`). A Projetos não mudou.**
  - **Topo:** as barras deram lugar a 3 chips coloridos, **Autoridade**
    (azul), **Caminho do Mundial** (verde) e **Gasto** (laranja). Cada um
    mostra "projetos com o objetivo / total de projetos", respeitando o
    filtro de Frente. Clicar filtra e clicar de novo tira o filtro. O filtro
    de Prioridade saiu da tela.
  - **Objetivo e Frentes viraram múltipla escolha** (campos novos `objs` e
    `frs` da entrega; os antigos `objetivo`/`frente` ficam sem uso na 2027).
    Objetivos: autoridade, mundial, gasto. Frentes: comunidade, membro,
    midia, stakeholders. Só aparecem os chips escolhidos; o "+" (ou um
    clique num chip) abre uma lista com caixinhas. Só a entrega tem esses
    campos. As mudanças vão pro Histórico, e o arrastar-pra-copiar também
    vale pra eles.
  - **Colunas:** só Nome, Objetivo e Frentes aparecem (as outras ficam
    ocultas e voltam pelo botão ⋯). Chaves novas no navegador:
    `wpf_p27_colunas_v2` e `wpf_p27_ocultas_v2`. O filtro de Frente usa as 4
    frentes novas.
  - **Linhas mais finas:** chips menores, células com menos espaço e a
    coluna Nome mais larga (440).
- **Banco:** a seção `projetos_2027` foi criada com 10 entregas: Destacar/Divulgar
  Campeonatos Nacionais; Ladies Weekend 2027; Ladies Nations Cup; Nations
  Cup; Ranking; App WPF para jogador (Critério: controle de bankroll,
  acompanhamento de sessões, guias de regras/modalidades e conteúdo
  quente); Desenvolver o aspecto “networking” do membership; App
  WPF/Pokercine para gerenciar torneios e clubes; TDA: Site da TDA; TDA:
  Divulgação do App como ferramenta (eles + a gente). Objetivo e Frentes
  ficaram em branco; a Karina preenche.
- **Testes:** Dash inteira no Chromium headless, com as libs locais e a
  nuvem bloqueada: chips contam e filtram, a lista marca/desmarca vários,
  o filtro de Frente funciona, o Histórico registra, a Projetos não mudou.
  Nenhum erro de JS.

---
## 2026-11-27 (9ª entrada) — Guia nova "2027"; saem Planejamento e Plano de Ações

Pedido e OK da Karina (18:32).

- **Removidas as guias "Planejamento" (mindmap) e "Plano de Ações"** no
  `index.html`: botões do nav rail, telas, CSS, blocos JS PLANEJAMENTO e
  MINDMAP, pontes, seções `planejamento` e `mindmap` em `CLOUD_SECTIONS`,
  `secaoDaOrg`, `NAV_VIEWS`, nomes de tela da presença e itens do
  `CATALOGO_PERMISSOES`. A classe `body.pode-planejamento` virou
  `body.pode-2027`.
- **Banco:** as linhas `planejamento` e `mindmap` de `wpf_dashboard_data`
  foram apagadas (a Karina pediu "apagar de vez"). Antes, foi feito o backup
  temporário `bkp_planejamento_mindmap_2026_11_27_antes_apagar` (RLS ligado).
- **Guia nova "2027"** (`#nav-p27`, ícone de calendário com "27"): CÓPIA da
  Projetos com o prefixo `p27-` no lugar de `pj-` (CSS, HTML e JS; nada é
  compartilhado), que começa vazia. Dados na seção nova `projetos_2027`
  (ponte `projetos2027Bridge`, localStorage `wpf_p27*`). Só na WPF e só no
  login da Karina. Sem as barras Autoridade/Alcance/Governança do topo
  (`#p27-objetivos` escondido). Frente e Prioridade continuam. Também saíram
  da cópia: o link direto `?pj=`/`?dia=` e o painel do dia (são do WhatsApp)
  e o aviso ao CRM. O WhatsApp e o CRM continuam lendo só a Projetos.
- **Atenção:** mudança futura feita na Projetos **não** vale pra 2027
  automaticamente (e vice-versa).
- **Testes:** a Dash inteira foi testada no Chromium headless, com as libs
  locais e a nuvem bloqueada. No login da Karina, o menu mostra Projetos,
  2027 e as outras guias, sem Planejamento nem Plano de Ações. Uma entrega
  criada na 2027 entra na seção `projetos_2027` e não aparece na Projetos.
  O login da Isabela não vê a 2027. Nenhum erro de JS.

---
## 2026-11-27 (8ª entrada) — Social media automática: prazos a partir de 15/01/2027 (só banco da Dash)

Pedido da Isabela, com backup `bkp_projetos_2026_11_27_antes_social_media_auto`
(projetos 21365 → 21366). Nenhum arquivo de código foi alterado.

- Projeto "Social media automática" (`pj-v4-0114`, responsável Karina): as 21
  tarefas não finalizadas foram deslocadas em +67 dias (datas em fim de
  semana passaram para a segunda). A 1ª, "Mapear todos os erros do social
  media", agora começa em 15/01/2027. Ordem e intervalos mantidos.
- Etapas e projeto recalculados: o projeto passa a terminar em 02/04/2027 (antes
  25/01/2027); "Aplicar na WPF" fica em 16/03 a 02/04/2027. O objetivo "Chegar a
  16 mil seguidores" herdou o novo fim.
- Tarefas finalizadas e o trabalho da Karina ficaram intactos. Cada tarefa
  alterada recebeu uma entrada no Histórico.

---
## 2026-11-27 (7ª entrada) — Irlanda: Board e Fotos finalizadas (só banco da Dash)

Pedido da Isabela, com backup `bkp_projetos_2026_11_27_antes_ok_irlanda`
(projetos 21366 → 21367). Nenhum arquivo de código foi alterado.

- "Board" (`pj-cl-np-d763c1134a`) e "Fotos" (`pj-cl-np-65581ea6ed`)
  finalizadas em 27/11. As três tarefas de "Coletar informações pro site" da
  Irlanda estão fechadas.

---
## 2026-11-27 (6ª entrada) — Irlanda: dados do Irish Poker Open (só banco da Dash)

Pedido da Isabela, com backups `bkp_projetos_2026_11_27_antes_irlanda` e
`bkp_members2_2026_11_27_antes_irlanda` (projetos 21365 → 21366, members2
18 → 19). Nenhum arquivo de código foi alterado.

- **Projetos (Irlanda › Coletar informações pro site):** "Links"
  (`pj-cl-np-9f4e3cdd67`) finalizada, com site, redes e e-mail no histórico;
  "Board" (`pj-cl-np-d763c1134a`) e "Fotos" (`pj-cl-np-65581ea6ed`) em
  andamento. O Open não tem diretoria formal; as fotos não saíram do site
  (galeria oficial e autorização pendentes).
- **CRM (`members2`, Ireland):** empresa `emp_cl_ie01` (Irish Poker Open),
  contatos `ct_cl_ie01` (Paul O'Reilly) e `ct_cl_ie02` (JP McCann), interação
  `int_cl_ie01`. A empresa "Irish Poker Open" de Marrocos (`emp_cl_ma04`)
  ficou como estava.
- Rascunho no Gmail para o Roberto com esses dados.

---
## 2026-11-27 (5ª entrada) — Tarefas em atraso da Isabela: Equador, Panamá e FPL&CO (só banco da Dash)

Pedido da Isabela, com backups `bkp_projetos_2026_11_27_antes_final_equ_pan` e
`bkp_projetos_2026_11_27_antes_fplco` (revisões 21363 → 21365). Nenhum arquivo
de código foi alterado.

- **Equador e Panamá:** "Efetuar background check dos candidatos"
  (`pj-mwj910l9cu67`) e a cobrança final com o aviso (`-p57-s4-c3`/`-c4`,
  `-p60-s4-c3`/`-c4`) finalizados em 27/11 (a Isabela já enviou a cobrança).
- **FPL&CO FR (Grupos Fem):** "Realizar pesquisa background check"
  (`pj-mwt2pk71fznt`) finalizada em 27/11. Resultado no histórico: associação
  de 1901 registrada (W751278044), sem notícia negativa, sem aposta em dinheiro;
  pendências: comprovante da mudança de endereço e da declaração dos estatutos
  de 23/11/2025 e da diretoria, estatutos assinados, original em francês.
- **Portugal:** respostas do formulário "WPF Affiliation Submission" (id 12)
  conferidas e rascunho da carta de Observer Member criado no Gmail (sem
  destinatário e sem anexo). CRM de Portugal só tem o status "Abertura".

---
## 2026-11-27 (4ª entrada) — Tarefas em atraso da Isabela: Filipinas, Macau, Malásia, Singapura e Equador (só banco da Dash)

Pedido da Isabela (sessão FEDS50). Gravado depois do "pode aplicar" dela, com
backup antes (`bkp_projetos_2026_11_27_antes_prazos_fil_mac_sin_mal`) e
revisão conferida (21362 → 21363). Nenhum arquivo de código foi alterado. As
tarefas "Estatuto", "Registro" e "Confirmar sobre envio de documentação"
(Malásia, da Isabela) ficaram como estavam.

- **Filipinas (`pj-cl-f14-p45-s4`):** prazos refeitos pelos 6 meses do
  Observer Member (carta enviada em 02/09/2026; fim em 02/03/2027). Cobranças
  da Karina em 07/12, 04/01, 18/01 e 08/02 (novas `-c8`, `-c9`, `-c10`);
  cobrança final + aviso em 22/02; "Tirar o país do site" e "Reiniciar" em
  02/03/2027. Fim do projeto: 15/01/2027 → 02/03/2027.
- **Macau (`-p41-s4`):** sem resposta às 3 cobranças e só há WhatsApp. A
  "cobrança final" virou "Garantir resposta": 4ª tentativa em 30/11 (Isabela,
  nova `-c8`) e 5ª em 07/12 (Karina, no lugar do aviso), avisando que a vaga
  não dá pra manter. "Tirar o país do site" e "Reiniciar o processo de contato
  com outro lead": 07/12 → 14/12.
- **Malásia (`-p42-s4`):** registrada a resposta (aguardam o secretário e
  submetem os papéis na semana de 30/11). Nova cobrança em 08/12 no lugar da
  cobrança final; "Tirar o país do site" e "Reiniciar": 07/12 → 21/12.
- **Singapura (`-p46-s4`):** "Acompanhar processo de abertura" finalizada (a
  Karina conversou com ele; tenta parceria com a Singapore Mind Sports
  Federation e cuida dos papéis). A 3ª cobrança virou tarefa da Karina para
  perguntar sobre os papéis em 07/01/2027; cobrança final 21/01 e "Tirar o
  país do site"/"Reiniciar" 04/02/2027.
- **Equador (`pj-mwj910l9cu67`):** histórico com o resultado da pesquisa sobre
  Justin Crespo (sem notícia negativa em fontes abertas; atenção reputacional;
  registros judiciais não verificados). Tarefa continua aberta.
- Datas de pais recalculadas só para frente (região Ásia e grupo FEDS50: fim
  2027-03-02). **CRM (`members2`) não foi alterado** nesta rodada.

---
## 2026-11-27 (3ª entrada) — FEDS50: Finlândia e Lituânia (e-mails enviados; só banco da Dash)

Pedido da Isabela (sessão FEDS50). Cada gravação só depois do "sim" dela, com
backup antes. Nenhum arquivo de código foi alterado.

- **Finlândia (`pj-cl-f14-p12`) — e-mail enviado pela Isabela em 27/11
  (~16:07 BRT).** Candidato: **Suomen Pokerinpelaajat ry** (hallitus@
  pokeriyhdistys.fi; e-mail geral, sem contato pessoal público). Ranking:
  1) a associação, 2) Veikkaus/Casino Helsinki (cassino estatal; só pela
  exceção dos cassinos, que ainda precisa de 2ª fonte), 3) nenhum outro
  independente achado (monopólio do Veikkaus no poker até 30/06/2027, fonte
  única). Projetos: `-r1`/`-r5`/`-r6` finalizados em 27/11, `-s1` e o país em
  andamento. CRM (`members2`): empresa `emp_cl_fi01` e interação
  `int_cl_fi01` (pesquisa). Sem contato pessoal criado.
- **Lituânia (`pj-cl-f14-p21`) — e-mail enviado pela Isabela em 27/11
  (~16:29 BRT), como resposta na thread de julho.** Achado no Gmail: em
  07/07/2026 a Isabela convidou a LSPF a iniciar a filiação; em 08/07 o
  presidente Skirmantas Tomkevičius respondeu que voltaria na semana
  seguinte para marcar a reunião, sem retorno depois. Candidato: **LSPF**
  (reconhecida em 2010 como federação esportiva oficial, membro da IFP/IFMP,
  liga nacional de Match Poker na 2ª temporada em 2024). Contato:
  skirmantas.tomkevicius@gmail.com (o que respondeu em julho; o
  info@lspf.lt, do diretório oficial, ficou como e-mail da entidade). A
  exceção dos cassinos não se aplica (poker esportivo sem dinheiro é legal
  fora de cassino sob a LSPF). Projetos: `-r1`/`-r5`/`-r6` finalizados em
  27/11, `-s1` e o país em andamento. CRM: empresa `emp_cl_lt01`, contato
  `ct_cl_lt01`, interações `int_cl_lt01` (histórico de julho, do Gmail) e
  `int_cl_lt02` (pesquisa).
- **E-mails:** estrutura nova pedida pela Isabela (ela e a WPF primeiro,
  depois os dois fatos, depois a pergunta). Karina em cópia.
- **Backups (Supabase, RLS ligado):** `bkp_projetos_2026_11_27_antes_finlandia`,
  `bkp_members2_2026_11_27_antes_finlandia`,
  `bkp_projetos_2026_11_27_antes_lituania`,
  `bkp_members2_2026_11_27_antes_lituania`.
- **Envio gravado na Dash (mesma sessão, a pedido da Isabela):** `-r2`
  finalizado em 27/11 e datas reprogramadas a partir do envio real: `-r3`
  04/12, `-r4` 11/12, `-r7` 18/12 (`-s1` e o país até 18/12), com Histórico
  `h-cl-<fi|lt>-2711e-<id>`. CRM: interação "1ª tentativa" (27/11) e
  projeções "[Projeção]" de 04/12, 11/12 e 18/12 para cada país
  (`int_cl_fi02`–`05`, `int_cl_lt03`–`06`). Backups:
  `bkp_projetos_2026_11_27_antes_envio_fi_lt` e
  `bkp_members2_2026_11_27_antes_envio_fi_lt`.

---
## 2026-11-27 (2ª entrada) — FEDS50: Marrocos enviado e Vietnã (só banco da Dash)

Pedido da Isabela (sessão FEDS50). Cada gravação só depois do "sim" dela, com
backup antes. Nenhum arquivo do repositório de código foi alterado.

- **Marrocos — e-mail enviado pela Isabela em 27/11.** Projetos: `-r1`/`-r5`/
  `-r6`/`-r2` finalizados em 27/11; tentativas projetadas: 2ª em **04/12**, 3ª
  em **11/12**, próxima opção em **18/12** (substituem as datas antigas
  03/12, 10/12 e 17/12). CRM (`members2`): Interações reais no lugar das
  "[Projeção]" da 1ª tentativa.
- **Vietnã (`pj-cl-f14-p50`) — e-mail enviado pela Isabela em 27/11 (~09:56
  BRT).** Contato escolhido: **VSOP** (Nguyen Tien Thanh,
  thanhnt.vnu@gmail.com), porque a Associação Vietnamita de Bridge & Poker
  não tem e-mail, site nem rede social. Projetos: `-p50` e `-s1` em
  andamento até 18/12; `-r1`/`-r5`/`-r6`/`-r2` finalizados em 27/11; `-r3`
  04/12, `-r4` 11/12, `-r7` 18/12; Histórico `h-cl-vn-2711-<id>` em cada.
  CRM: empresas VSOP e Associação (telefone/endereço do cadastro tributário
  guardados como alternativa sem e-mail), contatos Nguyen Tien Thanh e
  Nguyen Hong, Interações de 27/11 (pesquisa e 1ª tentativa) e projeções
  04/12, 11/12, 18/12. Status do país continua "Lead".
- **Backups (Supabase, RLS ligado):** `bkp_projetos_2026_11_27_antes_marrocos`,
  `bkp_members2_2026_11_27_antes_marrocos`,
  `bkp_projetos_2026_11_27_antes_vietna` (rev. 21277),
  `bkp_members2_2026_11_27_antes_vietna` (rev. 13).
- **Pontos de atenção:** o e-mail do Thanh vem de listagem da IFMP de 2022 (não
  confirmado como atual); se voltar erro, reabrir a busca.
- **Ainda não feito:** Finlândia, Lituânia e as demais tarefas vencidas da
  Isabela.

---
## 2026-11-27 — Guia nova "Planejamento" (mindmap em árvore); antiga vira "Plano de Ações"

Pedido e OK da Karina (13:11–13:25).

- **`index.html` — guia nova `#nav-mindmap` ("Planejamento", ícone de
  árvore):** só login `karina` e só WPF (mesma regra do Planejamento:
  `body.pode-planejamento`, `secaoDaOrg`). Mindmap em árvore genealógica,
  escuro neon: logo da Dash com o texto em branco (recolorido na hora por
  canvas, sem arquivo novo) › Parte (degradê do logo, "PARTE N" automático)
  › ramos lado a lado (borda ciano→roxo) › filhos em lista com tronco, em
  qualquer nível. Editável: clicar no texto renomeia (Enter grava,
  Shift+Enter quebra linha — 2ª linha em diante aparece menor, como
  detalhe; Esc cancela), "+" cria filho, "×" apaga com 2 cliques (leva o
  que está dentro), "+ Parte" cria parte nova. Fonte Jost carregada só
  quando a guia abre. Conteúdo inicial: Parte 1 Autoridade › Comunidade do
  Poker (Aparecer mais na mídia, Interagir mais com a comunidade, Ser mais
  presente nas ações das feds), Membros, Mídia, Stakeholders (TDA,
  operadores não federados, etc).
- **Dados:** seção nova `mindmap` em `CLOUD_SECTIONS` (ponte
  `mindmapBridge`; `{ versao: 1, partes: [{id, texto, filhos}], atualizadoEm,
  atualizadoPor }`; localStorage `wpf_mindmap`). Pontos: CSS antes do bloco
  PLANEJAMENTO, botão no nav rail, `#mindmap-view`, `NAV_VIEWS`, push/apply
  da nuvem, nome da tela pra presença, bloco JS "MINDMAP" antes do
  `CATALOGO_PERMISSOES`.
- **Guia antiga renomeada:** tooltip e título "Plano de Ações" (era
  "Planejamento"/"Planejamento WPF"); nada mais mudou nela.
- **`CATALOGO_PERMISSOES`:** `mindmap` no grupo "Só da Karina (fixo)";
  rótulo de `planejamento` atualizado pra "Plano de Ações".
- **Testes:** sintaxe do script ok; página isolada com os mesmos CSS/JS no
  Chromium headless: renomear, criar filho, criar e apagar parte, gravação
  chamada, sem erro de JS. Não testado logado na Dash real.
- **Por quê:** a Karina quer o planejamento como mindmap visual com o logo
  da WPF no topo (rascunhos num canvas de Design antes; ela escolheu árvore
  genealógica, escuro neon, cantos levemente arredondados).

---
## 2026-11-23 (4ª, tarde) — Guia FEDS50: exceção de cassinos; Marrocos no CRM

Pedido e OK da Isabela (15h), com autorização da Karina para a exceção.

- **`worker/instrucoes/prospeccao-federacoes.md`:** exceção para países em
  que a lei só permite poker em cassino (Bloco B, critério 4, lista de
  bloqueios e seção nova "Exceção: países só com poker em cassino").
- **Supabase `members2` (Morocco):** 4 empresas (Tanger Poker Club, Casino de
  Tanger, Mazagan, Irish Poker Open), 3 contatos e 5 interações (ranking de
  parceiros + datas projetadas 26/11, 03/12, 10/12, 17/12). Status segue
  Lead; campo `torneios` preservado. Backup antes:
  `bkp_members2_2026_11_23_antes_marrocos` (RLS ativado).
- **Por quê:** Marrocos não tem federação nacional e o poker é concentrado em
  cassinos; o guia vetava cassino como candidato.

## 2026-11-23 (4ª) — Carinha entrega recado do sistema na rodada; FEDS50 enviado

Pedido e OK da Karina (12h53–12h56): mandar a senha FEDS50 pra ela e pra
Isabela pelo WhatsApp, com a senha como 1ª mensagem.

- **`worker/whatsapp-bridge.js`:** função nova `pjEntregarSistema`, chamada
  em `pjRodada` (rodadas dos :05/:35, janela aberta, dia útil, 8h–21h).
  Recado com chave `sistema|…` pendente sai sozinho, texto exato, na ordem
  em que foi gravado (`detectado_em`, depois `id`), marcado `via=rodada`.
  Antes só saía quando a pessoa escrevia pro Carinha. Exportada em
  `_teste`. Teste com fetch simulado: só `sistema|` sai, na ordem, e é
  marcado. Sem custo extra (não chama o Claude; dentro da janela de 24h).
  Deploy pelo GitHub Actions (ok, 15:57 UTC). Nenhum recado `sistema|`
  antigo estava pendente.
- **Supabase `wpf_agente_avisos`:** 4 linhas — pra Karina (5513997290197)
  e Isabela (5511986898886): `sistema|feds50|1|<tel>` = "FEDS50" e, 1 s
  depois, `sistema|feds50|2|<tel>` com a explicação (sem a palavra "WPF").
  **Entregues:** Karina 15:57 UTC e Isabela 15:59 UTC, na ordem certa
  (FEDS50 primeiro). As duas escreveram pro Carinha antes da rodada, então
  saíram pela conversa (`via=conversa`); a entrega pela rodada ainda não
  foi vista em produção (conferir no próximo recado do sistema).

---
## 2026-11-23 (3ª) — Guia FEDS50: próxima opção só sem avanço; países grandes

Pedido da Karina (12h52). Só o guia e o LEIA-PRIMEIRO (nada no banco).

- **`worker/instrucoes/prospeccao-federacoes.md`:**
  - "Contatar a próxima opção" é exceção: só quando não houve **avanço
    nenhum** em 3 semanas (avanço = resposta, pedido de info, indicação,
    reunião, documento). Houve avanço → na hora as tentativas que faltam e o
    `-r7` viram Cancelado (o Carinha só avisa tarefa aberta). Antes de agir
    no +21, conferir Gmail/CRM/Isabela. Indicação de outra pessoa da mesma
    entidade = mesma opção. "Não" do candidato = próxima opção na hora.
  - **Países grandes do poker** (reunião e liberação de envio com a
    Karina): United Kingdom, Estados Unidos, Alemanha, China. Dos quatro,
    só o UK está entre os 13 da prospecção hoje.
- **`claude/LEIA-PRIMEIRO.md`:** item atualizado.

---
## 2026-11-23 (2ª) — Prospecção: processo novo nos 13 países, cadência de 3 tentativas, senha `FEDS50`

Pedido da Karina (12h38–12h44); aprovado na mesma conversa.

- **Supabase, seção `projetos`, entrega `pj-cl-f14`, só nos 13 países**
  (p66 Morocco, p50 Vietnam, p12 Finland, p21 Lithuania, p23 Netherlands,
  p29 Serbia, p30 Slovakia, p31 Slovenia, p73 New Zealand, p02 Austria, p07
  Croatia, p10 Denmark, p35 United Kingdom). Revisão 21268 → 21269.
  Backup `bkp_projetos_2026-11-23_antes_prospeccao`; script
  `sql/2026-11-23_prospeccao_13_paises.sql` (com a volta).
  - `-s1` Buscar e contatar candidato (Isabela): Pesquisar candidato ·
    **Coletar os contatos** (`-r5`, novo) · **Escrever e revisar o e-mail**
    (`-r6`, novo) · Contatar candidato → **Fazer a 1ª tentativa** (`-r2`) ·
    Receber a resposta → **Fazer a 2ª tentativa** (`-r3`, +7) · Recontatar
    candidato → **Fazer a 3ª tentativa** (`-r4`, +14) · **Contatar a
    próxima opção** (`-r7`, novo, +21 — o Carinha avisa quando começa).
  - `-s2` Apresentar a WPF (Isabela) › Responder as dúvidas · Confirmar que
    o candidato topa seguir · Coletar o WhatsApp do contato · Marcar reunião
    (`-a1..a4`, novos).
  - **Fazer reunião** (`-s9`, novo, depois do s2): Karina no UK (país grande),
    Isabela nos outros 12.
  - `-s4` Coletar documentos e todas as filhas → Karina (antes parte era da
    Isabela).
  - **Dar as boas-vindas** (`-s10`, novo, depois de Verificar documentos;
    Karina) › Mandar o e-mail de boas-vindas · Fazer o contato no WhatsApp.
  - `-s6` Coletar informações pro site → Isabela, 5 passos: Coletar os dados
    da federação (novo) · Links → Coletar os links de mídia · Board →
    Coletar a diretoria · Fotos → Coletar as fotos · Coletar a bio curta
    (novo).
  - **Austria, Croatia, Denmark reiniciados:** Pesquisar/Contatar voltaram
    de Finalizado pra Não iniciado, sem "Finalizado em" (contato de 26–27/10
    desconsiderado, pedido da Karina).
  - **Datas** (2 por dia útil, 27/11 livre — é do Roberto): pesquisa+contatos
    +e-mail / 1ª tentativa: Morocco e Vietnam 25/11→26/11; Finland e
    Lithuania 26/11→30/11; Netherlands e Serbia 30/11→01/12; Slovakia e
    Slovenia 01/12→02/12; New Zealand e Austria 02/12→03/12; Croatia e
    Denmark 03/12→04/12 (próxima opção 25/12 → 28/12); UK pesquisa 04/12,
    tentativas sem data até a Karina liberar.
  - País e `-s1` = Não iniciado, Início = pesquisa, Fim = próxima opção.
    Tudo no Histórico (autor "Claude (a pedido da Karina)").
  - Conferido: 13 × (r7, s9, s10); s4 dos 13 só Karina; nenhuma data nova em
    fim de semana nem em 27–28/11. Outros 57 países e outras entregas
    intactos.
- **Guia `worker/instrucoes/prospeccao-federacoes.md`:** senha `BANDEIRA 50`
  → **`FEDS50`**; cadência de 3 tentativas semanais + troca de opção no
  +21; tabela "Quem faz o quê"; ids novos e tabela de gravação refeita;
  reunião da Karina em país grande (UK).
- **`claude/LEIA-PRIMEIRO.md`:** item da prospecção atualizado (senha nova).
- **Por quê:** a Karina quis o contato inicial inteiro com a Isabela, com
  insistência de 3 semanas por contato, e ela (Karina) só a partir da
  reunião de país grande, documentação e boas-vindas.

---
## 2026-11-23 — Guia de prospecção de federações (senha `BANDEIRA 50`, trocada por `FEDS50` na 2ª entrada)

Pedido da Karina (12h17–12h26) e OK dela (12h30).

- **Novo `worker/instrucoes/prospeccao-federacoes.md`:** guia pro Claude da
  Isabela buscar e contatar candidatos nos países da "50 Federações
  Membros" (`pj-cl-f14`) cujo "Buscar e contatar candidato" não está
  Finalizado. Em 23/11 são 13: Morocco, Vietnam, Finland, Lithuania,
  Netherlands, Serbia, Slovakia, Slovenia, New Zealand (não começados);
  Austria, Croatia, Denmark (contatados em 26–27/10, sem resposta); United
  Kingdom (bloqueado: pesquisa sim, envio só com a Karina liberando).
  Conteúdo: pesquisa em 3 blocos com fonte; ranking com 6 critérios e o
  melhor candidato; contatos com fonte; regras do e-mail (específico, sem
  promessa, sem mentira, ~150 palavras, Karina sempre em cópia); checklist
  de revisão que barra escolha ou mensagem ruim e diz qual regra quebrou;
  quando marcar reunião com a Karina; o que gravar na Projetos e no CRM
  (`members2`: `__empresas`, `__contatos`, `interacoes`) em cada momento.
  A Isabela decide se o Claude dela envia ou só faz rascunho.
- **Autorização da Karina:** dentro do guia, o "sim" da Isabela aprova só
  esses passos e esses países; responsável continua Karina Bupp.
- **`claude/LEIA-PRIMEIRO.md`:** item novo com a senha e o resumo.
- **Dados:** nada mudou no banco nesta sessão (só leitura).
- **Por quê:** passar a prospecção pra Isabela com o padrão da Karina e sem
  e-mail genérico.

---
## 2026-11-19 — Planejamento v2: "Planejamento WPF" em tabela de ações

Pedido da Karina (18/11, 15h42–15h51) e OK dela (19/11, 10h49).

- **`index.html` — guia Planejamento refeita** (blocos CSS, HTML e JS
  "PLANEJAMENTO" trocados inteiros; nada fora deles mudou além do rótulo da
  permissão `planejamento` no `CATALOGO_PERMISSOES`):
  - Título **Planejamento WPF**.
  - **Objetivo:** "Aumentar a autoridade da marca", com "Pra quem está
    fora" e "Pra quem está dentro".
  - **Pilar Alcance:** "Garantir visibilidade." · **Pilar Governança:**
    "Viabilizar a realização das coisas: sistema, processo."
  - As frases que a Karina editou em 18/11 ficaram como lema de cada bloco
    ("É o resultado que queremos." / "Faz as pessoas certas verem isso." /
    "Garante a estrutura/sistema necessário.").
  - **Tabela de ações:** Ação que faremos · Área (lista: Federações,
    Comitê, TDA, Institucional, Marketing) · Resultado esperado · O que
    fazer de Alcance · O que fazer de Governança. 7 linhas: Eventos
    nacionais das federações; Nations Cups (Ásia e América Latina ou
    Américas); Fechar 50 federações membros; Ladies Weekend; Nations Ladies
    Cup; Visibilidade dos grupos femininos; TDA (?).
  - Saíram, a pedido dela: os cartões de pilares, o bloco "Em avaliação" e
    o Patrocínio.
  - Editar: clicar na célula (grava ao sair); Área grava ao escolher; ↑ ↓
    move a linha; × apaga com 2 cliques; "+ Ação".
- **Dados:** mesma seção `planejamento`, agora `versao: 2` (`objetivo`,
  `pilares` {alcance, governanca}, `frases`, `acoes`). O formato de 18/11 é
  trocado pelo novo na 1ª abertura, mantendo as frases dela.
- Continua só login `karina`, só WPF.
- **Testes (headless, só como Karina):** troca v1 → v2 mantendo as frases,
  editar célula/objetivo, mudar Área, mover, apagar, nova linha, reload
  (via http), coleta pra nuvem, celular 390px (tabela rola de lado); login
  `isabela` não vê nem grava; sem erro de JavaScript.
- **Por quê:** a Karina estruturou o planejamento como objetivo único
  (autoridade) com Alcance e Governança como ferramentas, e quis as ações
  numa tabela.

---
## 2026-11-18 — Guia Planejamento (storyline Autoridade › Alcance › Governança)

Pedido e aprovação da Karina (13h23–13h41): storyline que começa pela
Autoridade; as 3 frases no topo; só ela vê; só na WPF; Portal do Membro
descartado (ela prefere "um site bem equipado").

- **`index.html` — guia nova `#nav-planejamento` / `#planejamento-view`**
  (bloco JS "PLANEJAMENTO", antes do `CATALOGO_PERMISSOES`; CSS
  "PLANEJAMENTO" antes do Social Calendar):
  - Topo: as 3 frases (Autoridade roxo, Alcance laranja, Governança azul),
    editáveis: "A autoridade é o resultado que queremos. O alcance faz as
    pessoas certas verem isso. A governança garante que o que está por trás
    é real e sólido."
  - **Pilares de Autoridade** (cartões): Ladies Weekend, Nations Cups,
    Nations Ladies Cup, Mundial (?), Calendário global de torneios no site,
    TDA, Valor percebido pelo membro (Governança = site bem equipado). Cada
    cartão: nome, meta (vazia), "Precisa de Alcance", "Precisa de
    Governança".
  - **Em avaliação** (sugestões do Claude): Chancela WPF, Ranking WPF,
    Summit/assembleia, Relatório anual e Awards, Formação com a TDA,
    Integridade e jogo responsável.
  - Tudo editável na tela (grava ao sair do campo); ← → move; ↑/↓ troca de
    grupo; × apaga com 2 cliques; "+ Pilar"/"+ Sugestão".
- **Quem vê:** só o login `karina` (`body.pode-planejamento`, ligado em
  `iniciarSettings`) e só na WPF (CSS `html:not(.org-wpf)`).
- **Dados:** seção nova `planejamento` em `wpf_dashboard_data` (entrou em
  `CLOUD_SECTIONS`; `secaoDaOrg` = só WPF + só Karina; a ponte
  `planejamentoBridge` não lê nem grava pra outro login). Nasce com o
  conteúdo padrão na 1ª vez que a Karina abrir a guia.
- **Permissão** no `CATALOGO_PERMISSOES`: `planejamento`, no grupo "Só da
  Karina (fixo)".
- Linhas existentes alteradas: só acréscimos dentro de `CLOUD_SECTIONS`,
  `preencherSecoesPorOrg`, `applyAllData`, `secaoDaOrg`, `NAV_VIEWS`, clique
  das guias, rótulo da presença, `iniciarSettings` e o grupo fixo do
  catálogo.
- **Testes (headless, só como Karina, banco real não usado):** desenho das
  frases e dos 13 cartões, editar meta, mover, promover, apagar (2
  cliques), criar pilar, gravação local + coleta pra nuvem, reload, celular
  (390px); login `isabela` não vê o ícone e não grava a seção; CBTH não
  mostra a guia. Sem erro de JavaScript.
- **Por quê:** ter na Dash o planejamento da WPF contado como história —
  autoridade como resultado, alcance e governança como base.

---
## 2026-11-17 — Formulário Women in Poker: seção do comitê sai, Looking ahead enxuto

Pedido da Karina (10h48). Só banco (`wpf_forms`, `wip-2027-women-in-poker`):
saiu a seção "The Women's Committee" (2 perguntas); em Looking ahead saiu "If
you could change one thing in women's poker in 2027…" e a de iniciativas
virou "What kind of events, content or initiatives would you like to see for
women in poker in 2027?". Fica com 12 perguntas, todas obrigatórias. SQL no
`sql/2026-11-16_form_women_in_poker.sql`.

11h26: no texto do topo (`women-in-poker.html`), "about 7 minutes" virou
"about 5 minutes", porque o form ficou mais curto (Karina).

---
## 2026-11-16 — Formulário "Women in Poker 2027" (mulheres no poker, fora do comitê)

Pedido e aprovações da Karina (16h09–16h32): perguntas, link, só inglês, sem
prazo, obrigatórias, foto 043 e título com cores invertidas.

- **Banco (`wpf_forms`, id `wip-2027-women-in-poker`, `published`, 20
  perguntas na 1ª versão):** About you (nome opcional, país obrigatório, ligação com o
  poker); Your experience (nota 1–10 + "Why?", o que ama, dificuldades,
  por que começou/continua); Women's poker today (visibilidade, poucas
  mulheres nas mesas, o que faria começar/ficar, o que afasta); **Ladies
  Weekend** (o que gosta, o que melhorar, o que quer ver no próximo, o que
  faria ir/voltar, onde em 2027); Looking ahead. Obrigatórias: país, nota,
  "Why?", dificuldades e visibilidade. SQL em
  `sql/2026-11-16_form_women_in_poker.sql`.
- **17h00 — seção "The Women's Committee"** (entre Ladies Weekend e Looking
  ahead), aprovada pela Karina: "What would you like to see the WPF Women's
  Committee do for women in poker?" e "What should be the committee's top
  priority in 2027?" (abertas, opcionais). Total: 22 perguntas. Só banco;
  conferido no ar.
- **17h05 — todas as 22 perguntas obrigatórias** (pedido da Karina),
  inclusive nome e as do Ladies Weekend e do comitê. Só banco; conferido no
  ar (envio vazio bloqueia nas 22).
- **17h33 — ajustes da Karina:** saíram Country, "What do you love most about
  poker?", "What made you start playing…?", "What would make you go to a
  Ladies Weekend…?" e "Where would you love to see a Ladies Weekend in
  2027?". Opções de "How are you connected to poker?" = Player, Dealer,
  Operator, Media, Other. Fica com 17 perguntas, todas obrigatórias. Só
  banco. (A resposta de teste id 17 guarda os campos antigos.)
- **18h00 — saíram** "Why do you think there are still so few women at the
  tables?" e "Is there anything the poker world does today that pushes women
  away?" (Karina). Fica com 15 perguntas, todas obrigatórias. Só banco.
- **`women-in-poker.html` (novo):** cópia do `womens-committee.html` com
  outro `FORM_ID`, título "Women in Poker" (roxo) / "Your voice for 2027"
  (branco), texto de abertura sobre o planejamento de 2027, sem prazo, novo
  agradecimento. A foto fica mais à direita (`.hero::before` left 44%).
  Link: https://karinabupp.github.io/wpf/women-in-poker.html
- **`women-in-poker-hero.jpg` (novo):** Main Event, dia final, Ladies
  Weekend Brasil 2026 (foto 043 de Rafael Terra, salão com as mãos
  levantadas), em tom roxo mais escuro.
- **`index.html`:** o form entrou em `FSH_FORMS` (guia Forms). Só essa linha.
- **Teste no ar (16h37, só Karina):** sem as obrigatórias → bloqueia; com
  elas → grava (`wpf_form_responses` id 17, "Karina Bupp [TESTE]"). A
  resposta de teste ficou no banco. Nada foi enviado a ninguém.

---
## 2026-11-11 — Formulário do Comitê Feminino: título "New projects for the committee"

Pedido da Karina (10h21). Banco (`wpf_forms`, `wc-2027-guidelines-projects`):
a seção "New projects" virou "New projects for the committee" (as 3
perguntas da seção). Sem mudança de código; SQL no
`sql/2026-11-10_form_comite_feminino.sql`.

---
## 2026-11-10 (6ª) — Formulário do Comitê Feminino: ajustes no celular

Pedido da Karina (16h52), depois de checar a versão de celular.

- **`womens-committee.html`:** (1) a última palavra da pergunta fica presa
  ao "*" (`.fq-nowrap`), o asterisco não cai mais sozinho na linha de
  baixo; (2) no celular (≤640px), sombra mais forte sobre a foto do topo e
  texto do subtítulo mais claro, pra ler melhor.
- **Teste (headless, 390px, só Karina, sem gravar):** sem rolagem
  horizontal; validação de obrigatórias continua igual.

---
## 2026-11-10 (5ª) — Formulário do Comitê Feminino: tudo obrigatório

Pedido da Karina (16h34).

- **Banco:** as 26 perguntas viraram obrigatórias; "Who are you?" com os
  nomes em ordem alfabética (Carol Bueno, Karina Bupp, Kathy Yeung, Luana
  Borges, Lupe Soto, Maureen Bloechlinger, Regina Cassab). SQL no
  `sql/2026-11-10_form_comite_feminino.sql`.
- **`womens-committee.html`:** com "Yes" nos projetos, cada bloco aberto
  precisa de todos os campos (nome, por quê, como, o que precisa); senão
  aparece o aviso e dá pra remover o bloco extra. Sem tudo respondido, o
  envio é bloqueado.
- **Teste (headless, só em nome da Karina, sem gravar no banco):** sem
  Yes/No → bloqueia; projeto incompleto → bloqueia; tudo completo → envia.
- A resposta de teste da Karina (id 13) fica no banco (Karina). Nada foi
  enviado a ninguém.

---
## 2026-11-10 (4ª) — Guia Forms no visual da Projetos + regra de testes

Aprovado pela Karina (16h31).

- **`index.html` (guia Forms, `#fsh-view`):** visual igual à planilha da
  Projetos: logo no topo (clone do `#logo`), filtro "FORM" com o estilo de
  "FRENTE" (classes `pj-topo`/`pj-frente`), busca, ↻ e Exportar CSV; linha
  cinza com contagem e "Abrir o formulário ↗"; tabela com cabeçalho cinza
  sem caixa alta e ícones (◈ ◷ ◉ ≡ ▤), linhas de 39px sem bordas verticais,
  barra rosa da frente Comitê (#c24a87), tag rosa com o nome curto do form,
  respostas de escolha como pílula, texto em uma linha com "…" (completo no
  hover), "—" quando vazio, projetos resumidos. Painel da resposta no mesmo
  estilo. Só a guia Forms mudou (CSS/markup/JS do bloco FORMS).
- **Teste ponta a ponta (16h22):** formulário no ar preenchido em nome de
  Karina Bupp ([TESTE]) → gravou em `wpf_form_responses` (id 13) → aparece
  na guia Forms da Dash. A resposta de teste continua no banco.
- **Regra nova (Karina):** testes só em nome da Karina (LEIA-PRIMEIRO).

---
## 2026-11-10 (3ª) — Formulário do Comitê Feminino: foto nova e Board positions final

Aprovado pela Karina (16h09–16h14).

- **Foto do topo (`womens-committee-hero.jpg`):** troféus "Campeã / Super
  High Roller" do Ladies Weekend Brasil 2026 (Drive › Brazil › 2. During
  event › DIA 01 › Foto › Marcas, foto de Rafael Terra), em tom roxo
  (duotone preto → roxo WPF). Foto à direita, com fade atrás do título
  (`womens-committee.html`, `.hero::before`).
  Para trazer as fotos do Drive, o Claude abriu a pasta no navegador do app
  e subiu candidatas no branch temporário `tmp-fotos-form`, apagado no fim.
- **Banco (`wc-2027-guidelines-projects`, 26 perguntas):** Board positions só
  com as posições abertas (Global Affairs, Marketing, Head NA, Head Africa),
  sem citar ocupantes, + **Ambassadors** ("people with high influence in
  their regional, continental or global markets"; "Do you have suggestions
  for ambassadors? Who, and why?"). Saíram as 7 posições ocupadas. Update em
  `sql/2026-11-10_form_comite_feminino.sql`. 16h20: "regional" saiu da
  descrição de Ambassadors (fica "continental or global markets").
- **Registro (Karina):** President = nome de renome que traz influência,
  reputação e parcerias; VP = coordena tudo (trabalho, reuniões, relação com
  os membros da WPF); Global Affairs = traz parcerias.

---
## 2026-11-10 (2ª) — Formulário do Comitê Feminino: visual novo e perguntas ajustadas

Pedido e aprovação da Karina (15h49–15h55).

- **`womens-committee.html`:** cards de conteúdo brancos sobre o fundo
  escuro; foto do topo trocada por uma mais limpa (slide de encerramento do
  deck, `womens-committee-hero.jpg` substituída) e mais visível; saíram a
  pílula "02 Women's Committee 2027" e os textos "THEME 1/2/3" de cima dos
  títulos; campos de escrita começam baixos (~2 linhas) e crescem ao
  arrastar. Campo novo `holder` nas perguntas (nome de quem ocupa a posição).
- **Banco (`wpf_forms`, `wc-2027-guidelines-projects`, 32 perguntas):**
  "About you" virou **Identification** = só "Who are you?" (dropdown com os
  7 nomes do board: Luana Borges, Karina Bupp, Lupe Soto, Carol Bueno,
  Regina Cassab, Maureen Bloechlinger, Kathy Yeung; sem "Other"; saíram
  Email, Country e Role). **Board positions** com as 11 posições: abertas
  (Global Affairs, Marketing, Head NA, Head Africa) perguntam "someone in
  mind?"; ocupadas mostram quem ocupa e perguntam "Any suggestion or
  feedback for this position?". Global Affairs = traz parcerias; VP =
  garante a relação com a WPF (Karina). Ladies Weekend: saíram "remove" e
  "innovate"; "New ideas" virou pergunta. Update em
  `sql/2026-11-10_form_comite_feminino.sql`. Nenhuma resposta existia antes
  da troca.
- **Testes:** headless com dados de teste (envio, obrigatório, projetos).

---
## 2026-11-10 — Formulário do Comitê Feminino + guia Forms (planilha de respostas)

Pedido da Karina (apresentação "Women's Committee Meeting", 11/11). Tudo
aprovado por ela antes: nome do link, perguntas (lista final dela), guia nova
pra todo mundo, só na WPF, cadastro no banco pelo conector e publicação.

- **Banco (Supabase, pelo conector):** formulário `wc-2027-guidelines-projects`
  em `wpf_forms` (status `published`), 30 perguntas. Respostas vão pra
  `wpf_form_responses` (sem mudança de tabela nem de RLS). Script:
  `sql/2026-11-10_form_comite_feminino.sql` (insert + update da versão final).
  Campos novos nas perguntas (só a página nova e a guia Forms leem):
  `section` (blocos), `short` (campo de uma linha), `description`/`prompt`
  (posições do board), `show_if` (aparece só se outra resposta bater) e o
  tipo `projects` (blocos de projeto com nome/por quê/como/o que precisa;
  botão "+ Project", até 5, sem aviso do limite).
- **`womens-committee.html` (novo) + `womens-committee-hero.jpg` (novo):**
  página pública no estilo do deck (roxo/ciano, logo e foto da capa). Lê as
  perguntas do banco: mudar pergunta = mudar o banco, sem mexer no código.
  Nome e e-mail obrigatórios. Form fechado = trocar status pra `draft`.
  Link: https://karinabupp.github.io/wpf/womens-committee.html
- **`index.html` — guia Forms nova (`#nav-fsh`, `#fsh-view`, bloco JS
  "FORMS — planilha de respostas"):** planilha com uma linha por resposta; 1ª
  coluna sempre **Form**, depois "Enviado em" e uma coluna por pergunta.
  Filtro por form, busca, atualizar, exportar CSV, link público, detalhe da
  resposta ao clicar (por bloco; projetos separados). Só na WPF (CSS
  `html:not(.org-wpf)`). Quais forms entram: `FSH_FORMS` (id → página).
  A Forms antiga (construtor, escondida desde 22/09) não foi tocada.
  Permissão nova no `CATALOGO_PERMISSOES`: `fshVer` (grupo "Forms
  (respostas)"), ligada em `NAV_TAB_PERMISSIONS`. Linhas existentes
  alteradas: só 2 (vírgula na lista `NAV_TAB_PERMISSIONS` e "fsh-view" no
  mapa de títulos da presença); o resto é acréscimo.
- **Testes:** navegador headless com dados de teste (o banco real não foi
  usado nos testes): envio, obrigatórios, e-mail inválido, Yes/No abrindo os
  projetos, projeto vazio descartado; na planilha, linhas, busca, detalhe,
  Esc, CSV e texto com HTML escapado. Sintaxe do script principal OK.
- **Por quê:** coletar as respostas do comitê até 15/11 para a reunião de
  Guidelines and Projects (18/11), e ter um lugar único na Dash para as
  respostas de todos os formulários daqui pra frente.

---
## 2026-11-09 (3ª) — Carinha: avisos de e-mail (pedido do Leonardo)

Pergunta da Karina (17h35) sobre a última mensagem do Leonardo. Encontrado:
o Leonardo pediu 3 vezes (13h31, 14h06, 16h07) pra parar os avisos de e-mail;
o Carinha respondeu "não vem mais" sem ter ferramenta pra isso, e às 17h06
mandou mais 2 (um convite de reunião de 06/11 e a Mongólia, já avisada às
13h05). Aprovado pela Karina às 17h42: tudo, menos mandar mensagem ao Leonardo.

- **Contenção (Supabase, 17h4x):** os 3 avisos de e-mail que estavam na fila
  do Leonardo (Mongólia, convite atualizado do PPT, Contact WPF Site) foram
  marcados `via = 'descartado_pedido'` (não apagados).
- **Banco:** `wpf_agente_pessoas.recebe_email` (padrão `true`; Leonardo =
  `false`) e `wpf_agente_avisos.valido_ate`. Script:
  `sql/2026-11-09_recebe_email.sql`.
- **Worker (`worker/whatsapp-bridge.js`):**
  1. `recebe_email = false`: o e-mail continua sendo lido e guardado
     (`wpf_agente_emails`), mas não vira aviso (`processarEmails`).
  2. Ferramenta `ajustar_avisos_email` (com Sim/Não): a própria pessoa liga ou
     desliga os avisos de e-mail dela; ao desligar, a fila de e-mail dela é
     descartada. Ferramenta `passar_pra_karina`: o que o Carinha não consegue
     mudar vira aviso `sistema|pedido|…` pra Karina (chega quando ela falar
     com o Carinha). Regra nova nas instruções (`instrucoes` e
     `instrucoesPj`): nunca dizer que mudou algo sem ter usado ferramenta.
  3. Validade: aviso de e-mail com mais de 2 dias úteis na fila sai como
     `via = 'vencido'` (`pendentesDe` e `sincronizarAvisos`); convite de
     reunião cuja data já passou não vira aviso e, se estiver na fila, vence
     no fim do dia do evento (`fimDoConvite`, `valido_ate`).
  4. Um e-mail = um aviso: conversa que já virou aviso pra pessoa não volta
     como "parada sem resposta" (nem no mesmo lote).
- **Não mexeu:** Roberto, Isabela e Karina continuam com `recebe_email =
  true`. Tarefas do Leonardo continuam. Nenhuma mensagem foi mandada a ele.
- **Testes:** 24 verificações com Supabase e Claude simulados (convites em
  inglês/português, validade, recebe_email, conversa repetida, confirmação,
  pedido pra Karina).
- **Por quê:** o Leonardo já vê os e-mails no Gmail e não quer aviso; o
  Carinha prometia o que não fazia e mandava aviso velho e repetido.

## 2026-11-09 (2ª) — Projetos: cobrança final da Isabela vai pra 23/11 nos 7 países

Pedido da Karina (09/11, 9h44: "Muda o do Ecuador TB, joga mais pra frente";
9h45: "Faz pra todas em 23/11").

- **Correção do resumo anterior:** as 7 tarefas de 12/11 da Isabela não eram
  todas do Ecuador; era a mesma tarefa em 7 países.
- **O que mudou (Supabase, `projetos`, revision 19244 → 19245):** "Coletar
  documentos › Fazer a cobrança final › Avisar que não dá pra manter a
  posição por muito mais tempo" saiu de 12/11 pra **seg 23/11** (início e
  fim) em Ecuador, Portugal, Macao, Malaysia, Philippines, Singapore e
  Panama. As mães foram recalculadas e tudo ficou no Histórico. Assim a
  cobrança final dela fica depois da 5ª cobrança da Karina (16/11).
- **Não mexeu:** Portugal › Fazer a 4ª cobrança (Isabela, vencida em 29/10)
  continua como estava.
- **Onde:** backup `bkp_projetos_2026-11-09_antes_cobranca_final`; script
  `sql/2026-11-09_cobranca_final_23-11.sql`.
- **Por quê:** manter a ordem das cobranças depois do adiamento das tarefas
  da Karina (entrada abaixo).

## 2026-11-09 — Projetos: nada desta semana pra Karina em 50 Federações e 10 Grupos Fem

Pedido da Karina (09/11, 9h32): tudo o que começa ou está vencido esta semana
em "50 Federações Membros" e "10 Grupos Fem Membros" passa a começar a partir
da semana que vem. Aprovado às 9h37: "1 não inclui" (só as tarefas dela; as da
Isabela ficam como estão) e "2 B" (manter a sequência).

- **O que mudou (Supabase, seção `projetos`, revision 19243 → 19244):**
  - **Critério:** tarefas abertas de ponta da Karina com início ou fim até
    15/11. Eram 79 na 50 Federações e 19 na 10 Grupos Fem.
  - **Regra B, por grupo:** o grupo é o @País na 50 Federações, as linhas do
    Pesquisador de Ações, e "Pesquisar os principais grupos femininos por
    região" na Grupos Fem. Em cada grupo, todas as tarefas abertas dela
    andam o mesmo número de **dias úteis**, de forma que a primeira caia em
    **seg 16/11**. As de depois do mesmo grupo andam junto, pra não perder a
    ordem. Fim de semana conta como a segunda seguinte.
  - **Exemplos:** Denmark: Receber resposta fica de 16 a 23/11 e Recontatar
    vai pra 24/11. Ecuador: prazo de 12/11 → 23/11. Grupos Fem: pesquisa por
    região de 16/11 a 01/12.
  - **Resultado:** 131 tarefas com datas novas na 50 Federações (19 países e
    8 linhas do Pesquisador de Ações) e 25 na Grupos Fem. Início e fim das
    mães recalculados (59), cada mudança no Histórico com autor "Claude (a
    pedido da Karina)". Zero tarefa dela ainda nesta semana nessas duas
    entregas; nenhuma com início depois do fim.
  - **Não mexeu:** as 8 da Isabela (Portugal, 4ª cobrança vencida em 29/10;
    Ecuador, cobrança final 12/11), tarefas finalizadas e canceladas, e
    tarefas sem data.
- **Onde:** Supabase `wpf_dashboard_data`, seção `projetos`. Backup em
  `bkp_projetos_2026-11-09_antes_adiar_semana`. Script em
  `sql/2026-11-09_adiar_semana_karina.sql`.
- **Por quê:** a Karina não quer nada destas duas entregas na semana de 09/11.

## 2026-11-04 — Observer abre dentro da Dash (sem nova aba)

Pedido da usuária (04/11); autorizado por ela. Arquivos entregues para upload
manual (a sessão não tinha acesso de escrita ao GitHub).

- **O que mudou:** o botão **Observer** do menu principal continua no mesmo
  lugar, mas agora troca a tela da Dash para a nova `observer-view`, que
  mostra `observer.html` num iframe (mesma origem). Não abre mais aba nova.
  O iframe só carrega na primeira vez que o botão é clicado.
- **Login:** nenhum extra. A página usa a mesma sessão da Dash (`wpf_sb_auth`);
  se a sessão tiver expirado, aparece o login da própria página.
- **Também:** `observer-view` entrou no rótulo de presença ("Observer").
- **Onde:** `index.html` (nova `<div id="observer-view">` antes de
  `config-view`; `NAV_VIEWS`; handler antigo `window.open` removido).
  `observer.html` não mudou e continua acessível direto.
- **Por quê:** usar o Observer sem sair da Dash.
- **Não testado no navegador** (sessão sem acesso à Dash publicada): conferir
  após o upload.

## 2026-10-31 — Carinha: nada no fim de semana (trava geral)

Pedido da Karina (31/10, 9h26): o Carinha mandou mensagem no WhatsApp num
sábado; "não pode mais mandar mensagem de fim de semana". Aprovado às 10h27
(itens 1 a 5; se ela escrever, ele responde).

- **O que mudou:** trava única no começo do `scheduled` — sábado e domingo
  (horário de SP) nenhuma rodada automática roda: nem a das 9h25, nem as dos
  :05/:35, nem a do Google, nem a do Read AI. Resultado: zero mensagem por
  iniciativa do Carinha (tarefa de fds, e-mail, Slack, template) e nada
  criado/mexido na agenda do Google no fds.
- **Continua:** se a pessoa escrever no fds, o webhook responde normalmente.
- **Pergunta "é proposital?"** (prazo/início no fds): já sai nos dias úteis
  antes (`pjItensPlano` junta `pjItensFds` em dia útil); agora só não sai
  mais no próprio sábado/domingo. Sem mudança de código nessa parte.
- **Segunda:** e-mails (Gmail pelo `gmail_ultimo`) e reuniões do Read AI
  (`readai_desde`) do fds são lidos na primeira rodada da segunda.
- **Substitui** a decisão de 26/10 (no fds podia mandar tarefa que começa ou
  termina no sábado/domingo). As regras de agenda de 26/10 e 27/10 para
  eventos com data no fds continuam (só confirmados entram).
- **Onde:** `worker/whatsapp-bridge.js` (`scheduled`, ~linha 4688).
- **Por quê:** regra da Karina — nada de mensagem no fim de semana.
## 2026-10-29 (3ª) — Página Observer (formulários + respostas, só leitura) e botão no menu

Pedido de Isabela.

observer.html (arquivo novo): página separada, somente leitura, que mostra os formulários de Observer (por padrão o WPF Affiliation Submission, form-1785361051984-tu9za, e qualquer formulário cujo título tenha "observer" ou "affiliation"; "Mostrar todos" lista os demais) e as respostas de cada um: tabela com busca, detalhe da resposta ao clicar na linha e exportar CSV.
Login: o mesmo da Dash (Supabase Auth, mesma chave de sessão wpf_sb_auth). Quem já entrou na Dash abre a página sem digitar nada; sem sessão, aparece e-mail/senha. O acesso é conferido por wpf_meu_acesso. Não grava nem apaga nada (excluir resposta e editar formulário continuam só na Dash).
Dados: tabelas wpf_forms e wpf_form_responses (sem mudança de banco).
Respostas vêm de formulário público, então tudo é escapado na tela e só anexo data: vira link.
index.html (15 linhas novas, nada removido): botão Observer (ícone de olho) no menu lateral, depois do Forms, que abre observer.html em outra aba. Fica fora do NAV_VIEWS: não troca de tela.
Por quê: ver os formulários de Observer e as respostas sem mexer na aba Forms (que saiu do menu em 22/09).
Verificação: teste com dados simulados (lista, tabela, detalhe, busca, CSV, login ausente, e tentativas de HTML/javascript: nas respostas). Não testado com o Supabase real: conferir o 1º acesso depois de publicar.
## 2026-10-29 (2ª) — Prazos de story/post antes do evento + Canário removida

Aprovações da Karina (13h12): "pra quem for ter post, é isso mesmo" (tabela
de prazos) e "da dash? sim" (apagar a Canário).

- **`index.html`, Social Calendar › "Transformar em tarefas":**
  - Prazo de cada passo, contado do **1º dia** do evento (`SC_FORMATOS.antes`):
    - Post: Levantar as informações 10 dias antes, Criar 7, Aprovar 5,
      Postar 3.
    - Story: Compartilhar 1 dia antes.
    - Matéria: continua no último dia do evento.
  - Sábado/domingo volta pra sexta; prazo que já passou fica pra hoje.
  - A lista de passos e a prévia mostram "até dd/mm" em cada um.
  - Teste: evento 06–08/11 com "hoje" 28/10 → story 05/11; post 28/10,
    30/10, 30/10 (domingo → sexta), 03/11.
- **Canário Growth Lab removida da Dash** (`index.html`,
  `worker/whatsapp-bridge.js`):
  - Saíram: a empresa e os logos (`ORGS.canario`, `CANARIO_LOGO_SRC`,
    `CANARIO_ICON_SRC`), `ORGS_SO_KARINA` e a trava de login, o CSS
    `html.org-canario`, as seções `projetos__canario` e
    `tasksPilotoCadastro__canario` do sync, `org=canario` nos links, a
    coluna Canário em Configurações (`CFG_EMPRESAS`) e no Carinha
    (`EMPRESAS_SETTINGS`).
  - Navegador salvo na Canário abre na WPF.
  - No banco não havia nenhuma seção da Canário: nada a apagar lá.
  - Docs: nota da Canário no LEIA-PRIMEIRO trocada; 2 itens dela saíram do
    Prox Passos.
- **Testes:** 64 verificações do Social Calendar + CBTH + Canário (abre na
  WPF, menu e Configurações com 2 empresas, sem seção da Canário), sem erro
  de JavaScript.

## 2026-10-29 — Social Calendar só com os torneios principais

Pedido da Karina (28/10, 16h37): "puxa só os principais torneios de cada
um, os maiores deles, se não lugares como o Pokahnights vai ter divulgação
todo dia". Aprovado em 29/10: lista proposta, marcar como Descartado (não
apagar), circuitos grandes com 2 ou 3 por ano.

- **Supabase, `socialCalendar.eventos`** (backup
  `bkp_socialcalendar_2026_10_29_antes_descartar`): **13 eventos marcados
  como Descartado.**
  - Bélgica: Pokahnights Halloween, Pokahnights Tag Team, Big Bounty.
  - Austrália: APT Gold Coast, Adelaide II, Sydney II, Melbourne IV.
  - Barbados: Freezeout.
  - França: as 4 etapas classificatórias da CFEPA.
  - Ucrânia: satélites online.
  - Ficaram 18 como Novo, incluindo os 4 da Belarus que o agente trouxe na
    rodada de 29/10 (BPT57, BPT58, XIX Championship, BPT60). A Karina
    decidiu **manter os 4** ("não descarta"), mesmo passando do limite de
    2 ou 3 por ano.
  - Descartado em vez de apagar: o agente vê que já existe e não recria.
- **`worker/instrucoes/agente-eventos.md`:** regra "Só os principais".
  - Por membro, só o campeonato ou festival principal.
  - Circuito grande: no máximo 2 ou 3 por ano, os maiores.
  - Nunca: semanal/diário, satélite, classificatória, temático, side event.
  - Descartado nunca é recriado.

## 2026-10-28 (8ª) — Calendário com eventos confirmados + "checar se está ativo" + Matéria/Story/Post com responsável

Pedidos da Karina à tarde: "a dash está em branco? … tem que ter os meses e
as datas de eventos que já foram confirmados", "1. apaga 2. sim 3. … onde
tem fed e não tem evento, tem que ter tarefa de checar se eles estão
ativos", e o fluxo "virar matéria → story compartilhado ou post → quem
fica com cada passo" (+ "levantar informações para o post").

- **Supabase (dados), com backups antes de cada mudança**
  (`bkp_projetos_2026-10-28_antes_apagar_sem_eventos`,
  `bkp_projetos_2026-10-28_antes_membros_sem_eventos`):
  - **Apagado ("1. apaga"):** as 29 tarefas que a 1ª rodada do agente
    criou (membros cujo site nem abriu) e os 2 eventos da Estônia sem data
    confirmada.
  - **`socialCalendar.eventos`: 27 eventos, 12 países**, só com data
    confirmada pelo organizador, de hoje até o fim de 2027:
    - Australia (APT ×6), Belgium ×4, France ×5, Norway (Poker-NM),
      Ukraine ×2, Barbados ×2 e os que já estavam;
    - **BPT56** (Belarus, 06–16/11, Minsk) e **RVS Cup 2026** (Philippines,
      06–16/11, Metro Card Club, ₱10M GTD Main), conferidos no navegador.
    - Associação, Rep, site e redes copiados do membro.
  - **Projetos › Social Calendar › nova etapa "Membros sem eventos"**
    (`pj-sc-sem-eventos`, logo depois de Fontes dos membros): **22 tarefas**
    @Armenia, @Basque Country, @Bulgaria, @Colombia, @Czechia,
    @Dominican Republic, @Estonia, @Hong Kong, @Iceland, @Israel, @Mexico,
    @Mongolia, @Nigeria, @Peru, @South Africa, @South Korea, @Spain,
    @Sweden, @Taiwan, @Thailand, @Uruguay, @Zambia.
    - Só onde tem federação e não tem evento.
    - Subtarefas: Checar se a federação está ativa › Contatar o Rep › Pedir
      o calendário de eventos › Cadastrar os eventos no Social Calendar.
    - Autor "Claude" + "Criou a tarefa": o Carinha pergunta responsável e
      prazo pra Karina no WhatsApp.
- **`worker/instrucoes/agente-eventos.md`:**
  - Janela: evento com data confirmada, de hoje até o fim do ano seguinte.
  - "Membros sem eventos" = checar se está ativo, só onde tem federação.
  - **Site que não abriu ≠ sem eventos:** não cria tarefa, anota "não
    verificado" no diário.
  - Nota da correção (15h32) no topo.
- **`index.html`, Social Calendar › "Transformar em tarefas":**
  - Escolhe o formato: **Matéria** (marcada), **Story compartilhado**,
    **Post** (um, dois ou os três).
  - Cada passo tem um **responsável** (lista de usuários da Dash, ou "Sem
    responsável").
    - Matéria: Levantar as informações do evento › Escrever › Aprovar ›
      Publicar a matéria.
    - Story: Compartilhar o story.
    - Post: Levantar as informações para o post › Criar › Aprovar › Postar
      o post.
  - A prévia mostra a árvore com o responsável de cada passo. Sem formato
    escolhido, o botão não cria.
  - **Correção:** o prazo (último dia do evento) e o responsável vão em
    **cada subtarefa**. Antes ficavam na tarefa mãe e se perdiam, porque
    ela é calculada pelas de dentro.
  - `SC_FORMATOS`, `criarMateriaSocial({…, passos:[{nome, responsavel}]})`,
    `previaTarefas`.
  - **Testes:** 64 verificações no navegador sem tela (formatos, 9
    subtarefas na ordem, prazo em todas, responsável só onde escolhido,
    botão travado sem formato) + CBTH intacta.

## 2026-10-28 (7ª) — Agente de Eventos + Carinha pergunta dono/prazo + tag "Cita WPF" + Filipinas e Malásia

Pedidos da Karina às 14h20 e 14h28. Aprovações: Carinha perguntar no
WhatsApp ("1 pode"); agente como tarefa agendada ("1 aprovo"); eventos
gravados direto como Novo ("2 direto"); Filipinas e Malásia entram.

- **Supabase (dados):**
  - `socialCalendar.membros` passou de 43 para **45**.
    - **Philippines:** Metro Card Club, membro observador; site,
      Instagram @themetrocardclub, Facebook, RVS Cup.
    - **Malaysia:** Malaysia Poker Federation, Rep Simon Lim; sem site e
      sem redes achados.
  - **Projetos:** nova tarefa **@Malaysia** (`pj-sc-f-malaysia`) em Fontes
    dos membros. Agora são **11 tarefas**.
- **`worker/whatsapp-bridge.js` (Carinha), "sempre pergunta pra mim no
  wpp":**
  - `pjSemDono` acha tarefa criada por agente/Claude (1º Histórico com autor
    Claude/Agente e "Criou a tarefa…"), aberta e sem ninguém nela nem
    dentro, agrupada pela linha de cima.
  - Novo candidato `sem_dono` no `pjDespachar`: só admin, dia útil, um
    grupo por vez, respeita trava e janela.
  - **Fluxo:**
    1. "Entraram N tarefas novas sem responsável e sem prazo em …: A, B e
       C. Quem fica com elas?" Botões: as pessoas do agente e
       "Pergunte depois" (`PJ_OP_PERGUNTE_DEPOIS`, porque "Depois" já é
       das tarefas).
    2. "Até quando?" (Em 1 semana / Em 2 semanas / Fim do mês / data
       digitada; fim de semana volta pra sexta, `pjDataPrazoDono`).
    3. Resumo + Sim/Não.
  - `pjDefinirDono` grava a pessoa na tarefa e em tudo dentro, o Fim na
    última ponta e o Histórico.
  - Sem resposta: pergunta de novo em 2 dias (`estado.semDono`).
  - Pendências novas: `pj_dono_espera` → `pj_dono_prazo` → `pj_dono`.
  - Regra em `worker/instrucoes/lembretes.md`.
  - **Testes:** 15 cenários com WhatsApp/banco simulados.
    - Acha só a de agente, aberta e sem dono.
    - Datas (Fim do mês num sábado → sexta).
    - Grava pessoa, Fim e Histórico sem mexer em quem já tinha dono.
    - Fluxo pessoa → prazo → Sim → Feito; "Pergunte depois"; outro
      assunto segue a conversa.
- **`index.html`, Social Calendar:**
  - **Tag "Cita WPF"** (`citaWpf`): etiqueta roxa "Cita WPF" nos cards da
    semana e "WPF" antes do nome no mês e na lista do dia.
  - Coluna na Planilha (checkbox) e caixa na janela do evento.
  - Campos novos `origem` e `fonte` (de onde veio; coluna Fonte na
    Planilha).
  - **Testes:** 57 verificações, sem erro de JavaScript (4 novas da tag).
- **Agente de Eventos:**
  - **Instrução:** `worker/instrucoes/agente-eventos.md`.
    - Missão e fontes; janela de 120 dias.
    - Regras por membro (BSOP, TPA, Battle of Malta).
    - Quem cita a WPF entra mesmo sem ser membro.
    - Não duplica.
    - Tarefas "Fontes dos membros" e "Membros sem eventos" (sem evento em
      60 dias) só quando não existe aberta.
    - Autor "Agente", pra o Carinha perguntar dono/prazo.
    - Resumo no WhatsApp como recado.
    - Diário em `wpf_agente_config.agente_eventos_log`.
    - SQL atômico; máx. ~60 buscas.
  - **Tarefa agendada "Agente de Eventos"** (`trig_012pH6ydvuVAmX4mYAKAn3wJ`):
    segunda e quinta às 7h42 (São Paulo), na nuvem, modo automático, com
    push. Primeira rodada: 29/10.

---

## 2026-10-28 (6ª) — Social Calendar: visão Membros + 43 membros + 10 tarefas na Projetos

Pedido da Karina às 13h26: preencher, país por país, quem é a
associação/instituição de cada membro federado, com site e redes. Isso é a
base pro robô (agente) buscar os últimos eventos nesses links e nas
principais mídias de poker. Ela conectou o **Pipedrive** às 13h32. A
pesquisa foi feita com ela confirmando lote por lote (13h36–14h02).

- **Fontes usadas:**
  - Pipedrive: organizações, deals do pipeline WPF e pessoas;
  - CRM da Dash: quadro Federações, status "Membro";
  - **páginas de membro no site da WPF** (worldpokerfederation.org/member-nations, regra da Karina: "sempre olha no site da WPF");
  - sites das próprias federações e web.
- **Decisões da Karina:**
  - Argentina: o CAP é o circuito da federação (Luis Losada).
  - Brasil: CBTH não tem Facebook; os eventos são os do **BSOP**.
  - Itália: o mesmo pessoal do **Battle of Malta**.
  - Tailândia: principalmente os eventos da TPA; torneio de outro
    organizador só se a TPA reconhecer como oficial.
  - Bulgária: **Smart Poker Tour**, Rep Simeon.
  - **Israel e Armênia entram** (no CRM não estão como Membro).
  - Dos 11 sem página no site da WPF, só a Bulgária agora. Os outros 10
    viram tarefa.
- **`index.html`, bloco "SOCIAL CALENDAR":**
  - 4ª visão **Membros** (Mês | Semana | Planilha | Membros). Uma linha por
    membro: os guardados + quem é "Membro" no quadro Federações do CRM
    (`membros2Bridge.paisesMembro`, novo).
  - Colunas: Associação · Circuito/evento oficial · Website · Instagram ·
    Facebook · Rep · Observações · Situação. Situação: ✅ Completo
    (associação + algum link + Rep) ou ⚠️ Falta info, com "Tarefa ↗" pra
    linha da Projetos.
  - Edição na célula; busca.
  - **Preenchimento automático:** ao escolher o membro num evento
    (planilha ou janela), associação, site, redes e Rep vêm da lista de
    Membros (só nos campos vazios).
  - Seção `socialCalendar` agora é `{ eventos, membros }`.
- **Supabase (dados):**
  - **`socialCalendar`** criada com **43 membros**: 33 com dados (31
    federados + Israel + Armênia) e 10 vazios, cada um com `tarefaInfoId`.
  - **`projetos`** (backup antes: `bkp_projetos_2026-10-28_antes_social_calendar`):
    nova entrega no fim **Social Calendar** (`pj-sc`, frente Marketing) ›
    etapa **Fontes dos membros** (`pj-sc-fontes`) › 10 tarefas @Canada,
    @Cyprus, @Germany, @India, @Kazakhstan, @Pakistan, @Poland, @Puerto
    Rico, @Romania e @Uganda (`pj-sc-f-<país>`, tag do país).
  - Cada tarefa tem 4 subtarefas: Encontrar a associação ou circuito ›
    Encontrar o site e as redes › Encontrar o Rep › Preencher na Dash
    (Social Calendar › Membros).
  - Tudo "Não iniciado", sem responsável e sem prazo (a Karina quer que o
    Carinha pergunte a ela no WhatsApp — ver Prox Passos).
  - A Dash publicou o código **antes** dos dados, pra nenhuma versão antiga
    apagar a lista.
- **Achado no site da WPF:** a página da **França** mostra o Facebook da
  **Estônia** (grupo 408399293777767). O certo da FFPA é
  facebook.com/FFPAsso.
- **Testes (Chromium headless, dados simulados):** os 47 anteriores + 6
  novos, sem erro de JavaScript:
  - lista = guardados + "Membro" do CRM (Lead fica fora);
  - situação completo/falta;
  - editar célula cria a linha;
  - busca;
  - evento do membro preenche associação, site e Rep sozinho;
  - membros gravados junto com os eventos.

---

## 2026-10-28 (5ª) — Social Calendar: logo da WPF + visão Planilha

Pedido da Karina às 12h40 (print do título): tirar o título e pôr o logo da
WPF; criar dentro da guia uma visão em planilha, "a planilha de eventos" (os
torneios), com nome, descrição, datas, garantido, relevant info, membro/país,
associação, redes, website e rep. Aprovado às 12h46: Garantido = valor
garantido do prêmio (GTD); uma coluna por rede, por enquanto Instagram e
Facebook.

- **`index.html`, bloco "SOCIAL CALENDAR":**
  - **Topo:** sai "Social Calendar" e o subtítulo; entra o logo da WPF
    (`.sc-logo`, clona o `#logo`, igual à Projetos).
  - **Visão Planilha:** botão Mês | Semana | **Planilha**. Os mesmos eventos
    do calendário (mudou num, muda no outro).
    - Uma linha por torneio, edição direto na célula: grava ao sair da
      célula; Enter confirma.
    - Busca por evento, país, associação, rep, descrição etc. Filtro de
      status. Ordem por data de início.
    - "+ Novo evento" cria a linha e já foca o nome.
    - Nome do evento fica fixo à esquerda ao rolar pro lado.
    - Colunas: Nome do evento · Membro / País (sugestões do CRM) · Início ·
      Fim · Garantido (GTD) · Descrição · Relevant info · Local · Associação ·
      Rep · Website · Instagram · Facebook · Link do evento · Status.
    - Status Vira matéria → "Transformar em tarefas" (mesma prévia); evento
      já convertido → "Na Projetos ↗"; "Abrir" mostra a janela do evento.
    - Links: ganham https:// e ficam clicáveis (↗).
    - Travas: nome não fica vazio; início obrigatório; fim não antes do
      início.
  - **Campos novos no evento:** `descricao`, `garantido`, `associacao`,
    `rep`, `website`, `instagram`, `facebook`. A janela do evento também
    ganhou esses campos. "Observações" virou **Relevant info** (mesmo campo
    `obs`) e "Link" virou **Link do evento**.
  - **Nuvem:** o calendário não redesenha com alguém digitando na planilha.
- **Não feito (sem resposta):** preencher sozinho associação, rep, website e
  redes a partir do último evento do mesmo membro. Está no Prox Passos.
- **Testes (Chromium headless, dados simulados):** os 37 anteriores + 11
  novos, sem erro de JavaScript:
  - logo no lugar do título; planilha com o evento do calendário; colunas
    na ordem;
  - célula grava (GTD; link com https e ↗); nova linha foca o nome; nome
    não fica vazio;
  - busca; status mostra "Transformar em tarefas"; convertido mostra "Na
    Projetos ↗";
  - janela com os campos novos; evento criado na planilha aparece no
    calendário; celular sem rolagem lateral.

---

## 2026-10-28 (4ª) — Nova guia Social Calendar (só WPF)

Pedido da Karina às 12h11: guia nova "Social Calendar", só na WPF, com um
calendário Mês/Semana dos eventos dos membros; o que for aprovado vira matéria
e vai pra tarefas na Projetos. Plano aprovado às 12h21 (estrutura das tarefas
e campos do evento). O pedido "apaga Canário" ficou **sem mexer**: perguntei
se é tirar a empresa Canário da Dash e ainda não houve resposta (Prox Passos).

- **`index.html`:**
  - **Menu:** ícone de calendário `#nav-social`, depois do CRM. Vista
    `#social-view` em `NAV_VIEWS`. Escondido fora da WPF
    (`html:not(.org-wpf)`). Na CBTH o módulo nem liga.
  - **Bloco "SOCIAL CALENDAR"** (antes do `CATALOGO_PERMISSOES`):
    - Calendário com visão **Mês** (grade seg–dom, até 3 eventos por dia,
      "+N mais") e **Semana** (7 colunas com cartões).
    - Navegação ‹ Hoje ›; filtro por status com contagem; resumo do período.
    - **Evento:** nome, membro (sugestões do CRM: primeiro os países com
      status em algum quadro, `membros2Bridge.paisesNoCrm`, depois todos),
      início, fim, local, link e observações.
    - **Status:** Novo (azul), Vira matéria (verde) e Descartado (cinza,
      riscado).
    - Clicar num dia cria um evento naquele dia. Excluir pede 2 cliques. Esc
      fecha a janela.
  - **Transformar em tarefas** (só com status "Vira matéria"):
    - Mostra a prévia da árvore, marcando o que é novo e o que já existe.
    - Cria só com "Criar na Projetos": Entrega **Social Calendar** (frente
      Marketing, no fim da lista) › Etapa **mês do evento** (ex.: "Novembro
      2026", em ordem) › Tarefa **nome do evento** (Fim = último dia do
      evento, tag do país do membro) › 4 subtarefas.
    - Subtarefas: Levantar as informações do evento › Escrever a matéria ›
      Aprovar a matéria › Publicar a matéria.
    - Tudo "Não iniciado", sem responsável, com a origem no Histórico de cada
      linha.
    - O evento guarda `tarefaId`: depois mostra "Abrir na Projetos" e não
      duplica.
    - **Ajuste à regra de nome limpo (13/10):** a proposta era "Matéria: Nome
      do evento", mas a regra proíbe "Nome: detalhe". Ficou o nome do evento
      dentro da etapa do mês.
  - **Projetos:** novas `infoSocial`, `criarMateriaSocial` e `existeLinha`
    na `projetosBridge`.
  - **Sincronização:** seção nova **`socialCalendar`** (`{ eventos: [...] }`)
    em `CLOUD_SECTIONS`, `secaoDaOrg` (só WPF), `preencherSecoesPorOrg` e
    `applyAllData`. Ponte `socialBridge` (nunca manda vazio por cima da
    nuvem).
  - **Permissões (regra de 25/09):** grupo "Social Calendar" no
    `CATALOGO_PERMISSOES`: `socialCalendar` (ver a aba),
    `socialCalendarEditar` (cadastrar, editar e excluir) e
    `socialCalendarTarefas` (transformar em tarefas). `nav-social` entra em
    `NAV_TAB_PERMISSIONS`.
- **Testes (Chromium headless, login e banco simulados):**
  - **WPF, 37 verificações, sem erro de JavaScript:**
    - abre no mês atual com hoje destacado; navega; clique no dia cria;
    - sem nome não salva; evento de 3 dias aparece nos 3 dias;
    - grava a seção no banco simulado; descartado riscado e filtro;
    - semana; prévia; cria entrega/etapa/tarefa/subtarefas certas, com tag,
      Fim e Histórico; não duplica; 2º evento reaproveita entrega e etapa;
    - "Abrir na Projetos"; excluir em 2 cliques; Esc fecha;
    - celular sem rolagem lateral.
  - **CBTH:** ícone some, módulo não liga, seção não é lida nem gravada.

---

## 2026-10-28 (3ª) — Dash voltou a salvar (gravação travada desde 27/10)

Pedido da Karina às 11h45: "a dash não está salvando informações novas…
testei em projetos". Ela aprovou às 11h57.

- **Diagnóstico (logs do Supabase):**
  - Desde 27/10 por volta das 12h16, as 74 gravações feitas pelo navegador
    deram erro 500 (`57014 canceling statement due to statement timeout`).
  - Só o Carinha gravou nesse período (PATCH só da seção `projetos`).
  - **Causa:** cada gravação subia junto o `historicoGeral`, as 10 cópias da
    Dash inteira. Ele estava com 12,7 MB de texto, e só ler isso leva ~2,8 s
    no banco. O limite do papel `authenticated` é de 8 s.
  - Como dados e cópia iam no mesmo envio, a cópia travava as edições.
  - O que pesa nas cópias é o Histórico de cada linha da Projetos: 2,1 MB
    dos 3,2 MB da seção `projetos`.
- **`index.html` (bloco "SINCRONIZACAO COM A NUVEM" / "Histórico geral"):**
  - **Envio separado:** nova `gravarLinhasNaNuvem`.
    - As seções de dados sobem primeiro, num envio só delas.
    - O `historicoGeral` sobe depois, em outro envio. Se ele falhar, só
      avisa no console: as edições já estão salvas, aparece "Sincronizado",
      e ele tenta de novo na próxima gravação.
  - **Cópia leve na nuvem:** `historicoGeralParaNuvem`.
    - No máximo 5 versões (`HISTORICO_GERAL_NUVEM_MAX`) e sem o
      `historico` das linhas da Projetos (`versaoLeve`).
    - Fica em torno de 5–6 MB em vez de 12,7 MB.
    - O navegador continua guardando as 10 versões completas.
  - **Restaurar versão:** `manterHistoricoDasLinhas`. Cada linha que volta
    sem Histórico fica com o Histórico que tem hoje; nada é inventado pra
    linha que não existe mais.
- **Edições feitas desde 27/10:** estavam guardadas como pendentes em cada
  navegador. Sobem sozinhas (com a junta de sempre) quando a pessoa abrir ou
  recarregar a Dash.
- **Testes:**
  - Os scripts da Dash passaram na checagem de sintaxe.
  - 11 verificações das funções novas passaram: 5 versões, sem Histórico de
    linha, sublinhas mantidas, restaurar mantém o Histórico de hoje, versão
    original intacta, navegador com as 10 completas.

---

## 2026-10-28 (2ª) — Agenda: título curto com o contexto primeiro

Pedido da Karina às 11h38 ("agora", item c do Prox Passos de 22/10). Ela
aprovou às 11h40, com uma condição: "não precisa mexer em tarefas anteriores
a hoje".

- **Causa:** o que diferencia uma tarefa da outra (país, evento) ficava no
  fim do título, e o Google corta o fim. "Contatar o candidato selecionado
  da Holanda" e "…da Lituânia" apareciam iguais.
- **`worker/whatsapp-bridge.js`:**
  - **Nova `pjTitulosCurtos`:** chamada ao Haiku que escreve "<o que
    diferencia> · <ação curta>", até 45 caracteres (ex.: "Holanda · Contatar
    o candidato"). Fica guardado em `estado.textos[id].titulo`, e `tsig`
    guarda o "oque" de quando foi gerado: se ele mudar, gera de novo. Não
    mexe no "oque" nem no revisado, então o WhatsApp não muda.
  - **`pjTituloAgenda`:**
    - Dia de hoje em diante: usa o título curto ("CBTH · " no começo, quando
      for da CBTH).
    - Dia anterior a hoje: mantém o título que já está no Google, só sem a
      🔴/🟡.
    - Sem título curto (IA falhou): volta ao texto antigo.
  - **`pjAgendaSync`:** só pede título curto pras tarefas de hoje em diante.
- **`worker/instrucoes/lembretes.md`:** regra do título.
- **Testes:**
  - **Google/IA simulados:** a futura ganha o título curto; a atrasada mantém
    o título (só perde a bolinha); a atrasada nova usa o texto antigo, sem
    chamar a IA. Na rodada seguinte a IA não é chamada de novo. No dia
    seguinte, a de ontem não muda de título.
  - **Haiku real, com 6 tarefas reais:** "Lituânia · Contatar o
    selecionado", "Dinamarca · Pesquisar candidato", "LW 2026 · Aprovar post
    de depoimentos", "LW 2026 · Consolidar relatório final".

---

## 2026-10-28 — Agenda: tarefa só no dia do Fim, sem 🟡/🔴

Pedido da Karina às 9h52, com print do dia 28/10 lotado de 🔴 e 🟡: "quero
APENAS crie task na agenda no último dia de entrega da task. SÓ." Ela
aprovou às 11h35: tirar as bolinhas e, se o Fim cair em sábado/domingo sem
confirmação, ir pra segunda depois.

- **Causa:** a 🟡 entrava 3 dias antes do Fim, no dia em que era criada, e
  a 🔴 atrasada era puxada pra hoje todo dia.
- **`worker/whatsapp-bridge.js`, `pjAgendaSync` / `pjParaAgenda` /
  `pjTituloAgenda` / nova `pjDiaAgenda`:**
  - A tarefa entra na agenda **só no dia do Fim** e fica nesse dia
    (atrasada não muda de dia).
  - Título sem 🟡/🔴 (só o texto, com "· CBTH" quando for da CBTH).
  - Fim no sábado/domingo sem "Sim, proposital" (e fora do Ladies Weekend)
    → segunda depois. Confirmado ou LW → fica no fds.
  - **Limpeza automática na próxima rodada (:05/:35):** o que já estava na
    agenda vai pro dia certo. As 🔴 voltam pro dia do Fim; as 🟡 adiantadas
    vão pro Fim, e as bolinhas saem do título. Nada é apagado.
  - Prazo afastado na Dash: a tarefa já na agenda muda de dia junto (antes
    saía da agenda).
  - Continua igual: concluir na agenda = Finalizado na Dash; finalizada na
    Dash = concluída; cancelada/outra pessoa = sai; apagada pela pessoa não
    volta, a não ser que o Fim mude.
  - Texto do comando `agenda normal` atualizado.
- **Não mexido:** "Comitê Feminino" e "Federações" na agenda da Karina não
  foram criados pelo Carinha. Nada muda no WhatsApp.
- **`worker/instrucoes/lembretes.md`:** seção Agenda reescrita.
- **Testes:** 4 cenários com Google simulado, todos passaram.
  - **Qua 28/10:** a que vence hoje entra, a futura não entra, a 🔴 volta
    pro Fim, a 🟡 adiantada vai pro Fim, a de domingo sem confirmação vai
    pra segunda, a finalizada é concluída e a apagada não volta.
  - **Sáb 31/10:** LW entra no sábado; fds sem confirmação espera.
  - **Seg 02/11:** fds sem confirmação entra na segunda; a confirmada fica
    no domingo.
  - **Qui 29/10:** nada vence, a agenda não mexe.

---

## 2026-10-26 (2ª) — Agenda sem fim de semana + "é proposital?" também pro Início

Pedido da Karina às 9h48, com print: 7 tarefas na agenda dela no domingo
25/10. Ela já tinha reclamado no sábado (24/10), mas a correção não tinha
sido feita. As regras saíram às 9h49 e 9h51 ("pode fazer e não bombardeia
ninguém de mensagem agora").

- **Causa:** a sincronização da agenda (`pjAgendaSync`) roda todo dia. Ela
  cria a 🟡 no dia em que roda e puxa a 🔴 pra "hoje", inclusive no sábado e
  no domingo. A 🟡 ficava onde foi criada.
- **`worker/whatsapp-bridge.js`, `pjAgendaSync`:**
  - **Fim de semana:** só vai pro sábado/domingo a tarefa que começa ou vence
    naquele dia **e já foi confirmada no WhatsApp** ("Sim, proposital"), ou é
    do Ladies Weekend.
  - **No fim de semana:** a agenda não cria nem move o resto. A 🟡 entra na
    segunda e a 🔴 espera a segunda. Concluir na agenda continua finalizando
    na Dash.
  - **Limpeza:** o que estiver num sábado/domingo sem essa confirmação vem
    pra hoje no primeiro dia útil (as 7 do dia 25/10 vão pra hoje, na
    próxima rodada da agenda).
- **Pergunta "é proposital?":**
  - Agora vale também pra tarefa que **começa** no sábado/domingo. Antes,
    era só pra que vence (`pjItensFds`, `pjFraseFds`).
  - A confirmação fica guardada pelas datas (`pjChaveFds`). As confirmações
    antigas (só Fim) continuam valendo.
  - Texto: "Começa sábado 31/10, num fim de semana. É proposital?".
  - **Fim de semana no WhatsApp:** continua igual. Manda a tarefa que começa
    ou vence naquele dia.
- **Sem mensagens agora:** a pergunta só entra no plano da manhã (9h25). Com
  os dados reais de hoje, nenhuma tarefa aberta tem Início ou Fim futuro em
  fim de semana, então ninguém recebe pergunta nova. A limpeza da agenda não
  manda WhatsApp.
- **`worker/instrucoes/lembretes.md`:** regras atualizadas.
- **Testes:** 9 cenários com Google simulado, todos passaram.
  - **Domingo:** só a fds confirmada é criada; a atrasada não vai pro
    domingo; a amarela e a fds sem confirmar esperam.
  - **Segunda:** a do domingo vem pra hoje e a amarela entra.
  - **Sábado:** a confirmada fica no sábado e a amarela comum não entra.
  - **Pergunta:** vale pra quem começa ou vence no fds; as confirmadas não
    voltam.
  - Os 10 do bom dia também passaram.

---

## 2026-10-26 — Carinha: sem bom dia das 9h25 (só quando há assunto)

Pedido da Karina às 9h27, com print: dois bons dias iguais hoje (8h05 e
9h25). A das 8h05 foi a regra de 23/10 (Slack pendente). A das 9h25 foi a
rotina da manhã, que mandava o template sempre que a janela estava fechada e
não conferia se o bom dia do dia já tinha saído. A Karina escolheu a opção B
às 9h28: tirar o das 9h25.

- **`worker/whatsapp-bridge.js`, `pjRodada`:**
  - **9h25:** com a janela fechada, não sai template. O dia continua sendo
    montado.
  - **Rodadas dos :05/:35:** com a janela fechada, o bom dia sai quando há
    algo pra entregar. Vale Slack (de quem recebe Slack), tarefa do dia na
    fila (`pjTemNaFila`) ou e-mail pendente (`email|`). É só em dia útil, das
    8h às 19h, no máximo um por dia (`estado.bomDiaEm`). Antes, isso valia
    só pro Slack.
  - **Fim de semana:** nada (antes o das 9h25 saía no sábado/domingo se
    houvesse tarefa do dia).
- **`worker/instrucoes/lembretes.md`:** regra da janela reescrita.
- **Testes:** 10 cenários com Supabase/Meta simulados, todos passaram.
  - 9h25 com tarefa: nada.
  - Sem assunto: nada.
  - Tarefa, e-mail ou Slack: 1 bom dia.
  - Bom dia já saiu hoje: nada.
  - Slack pra quem não recebe Slack: nada.
  - Depois das 19h: nada.
  - Sábado (9h25 e 10h05): nada.

---

## 2026-10-23 (3ª) — Carinha: Slack sem atraso

Pedido da Karina às 16h23: "as mensagens do Slack estão chegando no Carinha
com MUITO ATRASO… não pode". O diagnóstico está nos avisos
(`wpf_agente_avisos`). O Carinha percebia o Slack na hora, mas o envio
esperava por dois motivos:
- **Janela de 24h fechada** de 21/10 até as 9h56 de 23/10.
- **Slack era o último da fila** (depois das tarefas) e contava na trava de
  2 mensagens a cada 4h.

Resultado: os Slacks de 21/10 e 22/10 só saíram às 16h06 de 23/10. A Karina
aprovou a, b, c1 e d2 às 16h25.

- **`worker/whatsapp-bridge.js`, `pjDespachar`:**
  - **a)** O Slack sai na rodada seguinte a ter chegado (até 30 min), furando
    a fila e a trava (`tipo: "slack"`, urgente).
  - **b)** Tudo o que estiver pendente vai **numa mensagem só**, por canal e
    do mais antigo pro mais novo (`pjJuntarSlack`). Todas as chaves são
    marcadas como avisadas.
- **`pjRodada`, c1):** com a janela fechada e Slack pendente, o template de
  bom dia vai na hora (dia útil, 8h–19h). O limite é de um bom dia por dia
  (`estado.bomDiaEm`), e o das 9h25 também conta.
- **d2):** os Slacks antigos que ainda estavam pendentes (3 da Karina e 9 da
  Isabela, desde 16/10) foram marcados como avisados com `via = 'descartado_antigo'`,
  pra não chegarem atrasados.
- **Continua igual:** fim de semana e madrugada o Slack espera (segunda,
  ou 8h05).
- **`worker/instrucoes/lembretes.md`:** regras atualizadas.
- **Testes:** cenário 10 novo (fura a trava, junta 3 em 1, marca todas, não
  repete, bom dia na hora com janela fechada, um por dia, "Tô aqui!" traz o
  Slack, depois das 19h espera). Os cenários 1–9 também passaram.
  - **Atenção:** o `worker.mjs` do ambiente de teste era uma cópia de 21/10,
    então o "cenários passaram" do agrupado de hoje de manhã rodou na versão
    antiga. Hoje rodei de novo com a versão atual e tudo passou, inclusive o
    agrupado.

---

## 2026-10-23 (2ª) — Projetos: pôr uma linha dentro da outra (muda o nível)

Pedido da Karina às 10h36 ("colocar uma tarefa/etapa dentro da outra, o que
muda o nível"). Ela aprovou a proposta às 10h38 ("pode").

- **`index.html`, Projetos, alça ⠿:** ao soltar uma linha, o lugar decide o
  que acontece.
  - **No meio de outra linha:** entra **dentro** dela, como a última, e o
    nível muda sozinho. Ex.: tarefa solta numa tarefa vira subtarefa; entrega
    solta numa entrega vira etapa.
  - **Na borda de cima ou de baixo:** fica antes ou depois, **no nível
    daquela linha**. É assim que se tira uma linha de dentro.
  - **Antes de soltar:** fundo azul indica "dentro", linha azul indica antes
    ou depois, e fundo vermelho indica que não pode.
  - **Antes:** só dava pra mudar de lugar no mesmo nível, ou ir pra outra
    mãe do nível de cima.
- **Botão direito**, junto de "Duplicar": "→ Colocar dentro da de cima" (vira
  filha da linha do mesmo nível logo acima) e "← Tirar de dentro" (sobe um
  nível e fica logo depois da mãe).
- **Regras:**
  - O que está dentro vai junto.
  - Máximo de 6 níveis, com aviso "Não dá: passaria de 6 níveis". Também não
    deixa pôr uma linha dentro dela mesma.
  - A linha que recebe filhas passa a calcular status, prazos e responsável
    (`calcularMaes`), e o valor antigo fica no Histórico.
  - Entrega que desce perde a Frente (registrado no Histórico). Linha que
    vira entrega mostra o aviso "escolha a Frente dela".
  - Histórico nas três linhas envolvidas. Ex.: "Virou subtarefa de X (era
    tarefa de Y)".
  - **Ctrl/Cmd+Z** desfaz o último movimento. Ele divide o atalho com o
    arrastar valores, e vale o que foi feito por último.
- **Código:** `alvoDrop`, `moverLinha`, `destinoValido`, `fundura`, `contem`,
  `desfazerUltimoMovimento`, `colocarDentroDaDeCima`, `tirarDeDentro`,
  `avisoPj`; CSS `.pj-drop-nao` e `.pj-aviso-rapido`. Vale pra WPF, CBTH e
  Canário.
- **Testes:** `teste_nivel.cjs` passou na WPF e na CBTH. Cobre dentro, Ctrl+Z,
  os dois itens do botão direito, borda de cima, entrega pra dentro de
  entrega (perde a Frente), limite de 6 níveis, dentro dela mesma e gravação
  na nuvem.
- **Regressão:** etapa 2, Canário e responsável herdado passaram. O teste
  antigo do arrastar valores tem 2 falhas que também acontecem na versão
  anterior (dependem dos dados de teste).

---

## 2026-10-23 — Carinha: "Hoje vencem N tarefas" agrupado por contexto

Pedido da Karina às 9h59 (print da mensagem das 9h56): a lista vinha só com o
nome das tarefas e não dava pra saber de onde cada uma era. Ela aprovou o
formato às 10h00 ("está perfeito, manda bala").

- **`worker/whatsapp-bridge.js`, mensagem "Hoje vencem N tarefas suas":**
  as tarefas vêm agrupadas por onde estão na Projetos. Cada grupo tem um
  título "📌 *entrega › linha de cima*", sem os níveis do meio. Quando a linha
  de cima tem nome curto (até 15 letras, como "Promoção"), entra também a
  linha acima dela. Ex.: "Promover Nations Cups › Asia Nations Cup ›
  Promoção". Da CBTH: "(CBTH)" no título. O grupo da tarefa mais importante
  vem primeiro, e a numeração e os botões "Ver a Nª" seguem a ordem da
  mensagem (`c.escolha`). O " · linha de cima" do texto padrão sai do nome,
  porque o título já diz isso.
  - Funções novas: `pjGrupoContexto`, `pjOrdenarPorGrupo`, `pjTiraContexto`.
  - Mudou: `pjMsgVenceHoje` e o trecho `vence_varias` de `pjDespachar`.
- **Não mudou:** a mensagem de reuniões, a de e-mail, o resumão (5+ tarefas,
  que já agrupa por entrega) e as mensagens de uma tarefa só.
- **`worker/instrucoes/lembretes.md`:** regra atualizada.
- **Testes:** as 6 tarefas do print reproduzidas no novo formato, e os 9
  cenários do Carinha passaram.
- **Pendente, a pedido da Karina ("esquece por agora"):** a proposta de 22/10
  sobre as repetições na agenda do Google. Está no Prox Passos.

---

## 2026-10-21 (9ª) — Canário Growth Lab: 3ª empresa, só da Karina, só Projetos

Pedido da Karina às 15h26 (com o logo); "Canário não tem CRM, só Projetos…
pode fazer assim, mas sem os erros na imagem" às 15h29.

- **`index.html`, seletor de empresa:** `ORGS.canario` ("Canário Growth
  Lab"), logo (passarinho + "Canário" / "Growth Lab", sem o fundo creme) e
  ícone (só o passarinho) feitos da imagem que ela mandou, embutidos em
  `CANARIO_LOGO_SRC` / `CANARIO_ICON_SRC`. Aparece no menu só pro login
  `karina` (`ORGS_SO_KARINA`); se outro login abrir a Canário, a Dash volta
  pra WPF depois do login.
- **Só Projetos:** CRM escondido (`html.org-canario #nav-members2`) e o
  pacote do CRM não é gravado na Canário. Seções novas no sync:
  `projetos__canario`, `tasksPilotoCadastro__canario` (nascem quando ela
  criar a 1ª entrega). Links `?pj=`/`?dia=` aceitam `org=canario`.
- **Testes:** Karina na Canário (menu sem CRM, logo/ícone, Projetos vazia,
  entrega nova grava só em `projetos__canario`, menu com as 3 empresas);
  Isabela vê só WPF e CBTH; Isabela forçando a Canário volta pra WPF; sem erros.
- **Limite:** o "só da Karina" é na Dash. No banco, a regra de acesso
  (`wpf_tem_acesso`) é a mesma pra todas as seções — ver Prox Passos.

---

## 2026-10-21 (8ª) — Carinha lê a Projetos da WPF e da CBTH (etapa 3 de 3)

Proposta aprovada às 15h23 ("pode fazer assim"); publicado com o OK às 15h26.

- **`worker/whatsapp-bridge.js`:**
  - `pjCarregar` lê `projetos` e `projetos__cbth` numa chamada (`SECOES_PJ`);
    `pj.dados` = as entregas das duas juntas; `pjAchatar` anda seção por
    seção e marca cada linha com a empresa (`org`).
  - `pjAlterar` grava **só a seção da linha** (trava por `updated_at` da
    seção) e registra a seção certa na auditoria.
  - **Só tarefas de ponta** no dia (`pjItensDoDia`): mãe não gera aviso
    (decisão da Karina, 14h20).
  - Mensagem da CBTH termina com "É da CBTH."; no resumão o projeto vem com
    "(CBTH)"; na agenda (Google Tasks) o título ganha "· CBTH" e o link abre
    na CBTH (`linkPj(id, org)`). Link do dia (admin) abre a empresa com mais
    tarefas na lista (`linkDia`).
  - Conversa: busca marca `[CBTH]`; resumo de mudança/criação diz "na CBTH";
    instrução do Carinha fala das duas empresas.
- **`worker/instrucoes/lembretes.md`:** fonte = as duas empresas; só ponta.
- **Testes:** os 9 cenários (novo: CBTH vence hoje → "É da CBTH.",
  Finalizar grava em `projetos__cbth` com Histórico, a WPF intocada, a
  próxima é a da WPF sem marca, mãe em prazo não avisa) + transição; todos
  passam. Com os dados reais: 22/10 Isabela 27 itens (18 da CBTH, vão como
  resumão), Roberto 3, Karina 1; 23/10 Isabela 20, Roberto 6, Karina 5.

---

## 2026-10-21 (7ª) — Projetos: Responsável da mãe herda das filhas

Pedido da Karina às 14h18; desenho aprovado às 14h20 ("manda bala desse jeito").

- **`index.html`, `calcularMaes()`:** linha com algo dentro tem o
  **Responsável calculado**, como status e datas: os responsáveis das
  tarefas de ponta **abertas** lá dentro (canceladas fora; tudo finalizado →
  todas as pontas), sem repetir, **quem tem mais tarefas primeiro**. Nenhuma
  ponta com responsável → fica o da mãe. Mudou = Histórico ("Calculado
  pelas tarefas de dentro · Responsável: A → B", autor Dash automático).
- Na mãe a célula fica cinza (`.pj-resp1.is-auto`, dica "Calculado pelas
  tarefas de dentro"), não abre o pop-up de responsável, o arrastar não
  muda e o CRM (`projetosBridge.editar`) também não.
- **Efeito no 1º carregamento:** na WPF ~220 das 508 mães mudam de
  responsável (ex.: "50 Federações Membros: — → Karina Bupp, Isabela
  Castro"); na CBTH, 4 das 139. Fica tudo no Histórico de cada linha.
- **Testes** (dados reais WPF e CBTH): nenhuma mãe diferente da regra;
  pop-up não abre na mãe; trocar o responsável numa ponta aparece nas mães;
  testes da etapa 2 e do arrastar seguem passando; sem erros.
- **Decidido pro Carinha (fica pra etapa 3, Worker):** avisar só das
  tarefas de ponta (a mãe deixa de gerar aviso), pra herança não repetir
  aviso pra todo mundo de dentro.
- Publicado no commit `b41baaf` (o registro veio no commit seguinte).

---

## 2026-10-21 (6ª) — Projetos: arrastar pra cima/baixo (célula, parte da linha, linha inteira)

Pedido da Karina às 13h53; desenho aprovado às 14h00; publicado com o OK
dela às 14h10. Vale na WPF e na CBTH.

- **`index.html`, bloco PROJETOS ("ARRASTAR PRA CIMA/BAIXO"):**
  1. **Uma célula:** quadradinho azul no canto ao passar o mouse; arrastar
     pra cima ou pra baixo copia o valor na mesma coluna (pré-visual azul
     só no que vai mudar). Colunas: Nome, Critério, Status, Prazo,
     Finalizado, Responsável, Prioridade, Dificuldade, Frente, Objetivo.
  2. **Parte da linha:** Ctrl/Cmd + clique marca células da mesma linha;
     arrastar qualquer uma leva todas. Esc/clique normal desmarca.
  3. **Linha inteira:** quadradinho roxo no canto do nome copia Critério,
     Status, Prazo, Responsável, Prioridade, Dificuldade, Frente e Objetivo —
     **menos o nome**.
  - Regras: sobrescreve (não cria linha); mãe não recebe status/prazo/
    finalizado (calculados); Frente só na entrega; Responsável substitui;
    Finalizado só em linha finalizada. Cada mudança vai pro Histórico
    ("… (arrastado de "X")" no responsável). **Ctrl/Cmd+Z** desfaz o último
    arraste (fora de campo de texto). Tags, Bloqueios, Próxima ação, Forma e
    Histórico ficam fora.
  - CSS `.pj-fill`, `.pj-fill-linha`, `.pj-marcada`, `.pj-fill-alvo`.
  - `CATALOGO_PERMISSOES`: `projetosArrastar` (regra de 25/09).
- **Testes** (navegador sem tela, mouse real, dados reais WPF e CBTH):
  status descendo 2 linhas + Ctrl+Z; responsável subindo; 2 células
  marcadas juntas; linha inteira mantendo o nome; mãe fora; Histórico; sem
  erros.

---

## 2026-10-21 (5ª) — Dash enxuta: saem Tasks, Tasks (piloto) e Gestão; CRM ↔ Projetos (etapa 2 de 3)

Plano aprovado às 13h29; publicado com o OK da Karina às 13h53 ("pode
publicar a parte 2"; o mapa conta as tags herdadas "com ctza").

- **`index.html` — saíram** a Tasks (bloco "TASKS 2"), a Tasks (piloto) e a
  Gestão: botões do menu, telas, JS e o CSS que só elas usavam (podado por
  uso: ficou o que a Projetos, o CRM e o seletor de empresa ainda usam —
  tags `tasksp-tag*`, células `gs-*`, menu de empresa). Arquivo 1,85 MB →
  1,29 MB. As seções `tasks2*`, `tasksPiloto`, `tasksPilotoAreas`,
  `tasksPilotoKpis` **continuam no banco, intocadas** (saíram de
  `CLOUD_SECTIONS`: não são mais lidas nem gravadas).
- **Tags:** o cadastro único (pessoas, empresas, associações) saiu de dentro
  da Tasks (piloto) pra um bloco próprio, **"TAGS"**, com a mesma ponte
  `window.tagsPilotoApi` e a mesma seção (`tasksPilotoCadastro*`). Ponte
  `tagsBridge` no sync.
- **Projetos pra todos:** `PROJETOS_LOGINS`/`PILOTO_LOGINS` saíram;
  `projetosLiberado()` = quem está logado. Projetos é a tela inicial e
  desenha assim que a nuvem chega. Presença mostra "Projetos" e marca a
  linha da Projetos que a pessoa está mexendo.
- **CRM ↔ Projetos** (ponte `projetosBridge`: `tarefas`, `tarefa`, `editar`,
  `criar`, `linhasDoLugar`, `abrirLinha`, `statusOptions`):
  1. **Avisos Gerais** conta as pontas da Projetos por país/estado (tag da
     linha ou de cima): atrasada = Urgência (vermelho), Fim em até 3 dias =
     Atenção (amarelo); pop-up do número edita nome/status/datas/
     responsáveis e tem "Abrir na Projetos ↗"; lista "Tarefas sem país" idem.
  2. **Janela do país:** aba nova **Tarefas (n)** (abertas primeiro;
     finalizadas recolhidas) + "+ Nova tarefa".
  3. **Cartão do @País/Estado** na Projetos: botão **"Abrir no CRM ↗"**
     (`membros2Bridge.abrirPais`).
  4. **Mudar o status do país e Salvar** abre o aviso: tarefas abertas do
     país com caixinha → "Finalizar marcadas"; "Criar tarefa nova" (nome,
     dentro de qual linha com a tag do país, Fim; responsável = quem cria;
     tag do país). Nada muda sozinho; tudo vai pro Histórico da linha. Só
     pelo Salvar da janela (mudar status na Planilha não abre o aviso).
- **Settings — `CATALOGO_PERMISSOES`:** grupo Tasks → **Projetos**
  (`projetos`, `projetosEditar`, `projetosMover`); CRM ganhou
  **`crmProjetos`**; saíram do "Só da Karina" Tasks (piloto), Gestão e Projetos.
- **Testes** (navegador sem tela, dados reais da WPF e da CBTH, nuvem e login
  simulados): Karina/WPF, Leonardo/WPF, Isabela/CBTH — menu, tela inicial,
  tags, Avisos Gerais, aba Tarefas (Austria 20; Distrito Federal 17),
  "Abrir no CRM", aviso de status (finalizar e criar), Settings, seletor de
  empresa; nada grava nas seções antigas; sem erros no console.
- **Observação:** o mapa Avisos Gerais fica com muitos países em Atenção
  por causa dos posts do Ladies Weekend (herdam as tags dos países das
  paradas). A Karina quer assim (conta as herdadas).

---

## 2026-10-21 (4ª) — CBTH: Tasks migrada pra Projetos (etapa 1 de 3)

Pedido da Karina às 13h23 (tirar Tasks/Tasks piloto/Gestão, Projetos na
CBTH, CRM conversando com a Projetos, Carinha lendo as duas). Plano em 3
etapas aprovado às 13h29; prévia aprovada às 13h34 ("pode", com as frentes).

- **Dados (Supabase):** seção nova **`projetos__cbth`** com a Tasks da CBTH
  (`tasks2__cbth`) convertida — **conversão direta**, como a WPF em 08/10:
  Objetivo → campo objetivo; Meta → Entrega; Projeto → Etapa; Entregável →
  Tarefa; o resto → Subtarefa (6 níveis). 668 linhas: 12 entregas, 39
  etapas, 129 tarefas, 488 subtarefas; 111 Finalizado; 514 com tag de estado
  (`paisLink` → `tags.lugares`). Status das pontas: Done → Finalizado,
  Cancelled → Cancelado, On Hold → Bloqueado, Not Started → Não iniciado,
  In Progress/Late/Deadline → Em andamento; mães calculadas pelas filhas
  (regra da Dash). Ids `pj-cbth-<id antigo>`; Histórico "Migrada da Tasks da
  CBTH (caminho; status lá)" em cada linha.
  - Nome limpo: "Acompanhar atualizações (pré CBPE)" (23×) → "… antes da
    CBPE"; "(+15%)" saiu do nome do Instagram e foi pro Critério.
  - Frentes: Iniciativa → Eventos (como a WPF em 20/10); sem frente:
    Comitê → Comitê; site/Instagram/menções → Marketing; as 4 de Governança
    → Federações.
  - A Tasks da CBTH **não foi alterada**. Prévia em
    `tmp_projetos_cbth_2026-10-21`. `sql/2026-10-21_cbth_tasks_para_projetos.sql`.
- **Ainda não feito (etapas 2 e 3):** tirar as abas, abrir a Projetos pra
  todos, CRM ↔ Projetos, Carinha lendo a CBTH. Ver Prox Passos.

---

## 2026-10-21 (3ª) — Carinha: texto do template de bom dia e botão "Tô aqui!"

Pedido da Karina às 12h40/12h43; "pode começar a mudança" às 12h44.

- Template `carinha_bom_dia` (a criar na Meta) com texto novo — "Oi, {nome}!
  Precisando de algo por aí? Nossa janela de 24h já fechou. Me responde aqui
  pra gente poder continuar conversando e eu seguir te mandando suas tarefas
  e avisos. 🙂" — e **um botão só, [Tô aqui!]**.
- O Carinha reconhece "Tô aqui!": reabre a conversa e manda na hora o que
  estava esperando; sem nada, "Oi! Tudo certo por aqui, nada pendente.
  Precisa de algo?" [Tudo certo] [Preciso].
- *Onde:* `worker/whatsapp-bridge.js` (`tratarMensagem`, `pjTemplateBomDia`),
  `worker/instrucoes/lembretes.md`. *Testes:* cenários 4 e 6 com "Tô aqui!";
  todos passam.

---

## 2026-10-21 (2ª) — Carinha: template de bom dia todo dia + datas do Pós-evento do LW

Pedido da Karina às 9h37/9h47/9h48; "pode" às 10h58.

- **Carinha — janela fechada:** às 9h25 do dia seguinte vai o template
  `carinha_bom_dia` ("Bom dia, {nome}! Passando pra ver como estão as coisas
  por aí. Precisa de algo ou quer ver o que tem pra hoje?" [Ver o que tem]
  [Tudo certo]) — todo dia útil enquanto a pessoa não responder; sábado e
  domingo só se houver tarefa do dia. **Sem fallback:** até a Meta aprovar,
  não sai template nenhum (o `aviso_dash` saiu da rotina). Substitui o
  `carinha_segunda` da sessão anterior (que nunca chegou a ser criado).
  Leonardo segue recebendo normal (Karina: "não fica travado").
  - *Onde:* `worker/whatsapp-bridge.js` (`pjTemplateBomDia`, `pjRodada`),
    `worker/instrucoes/lembretes.md`, `claude/LEIA-PRIMEIRO.md`.
  - *Testes:* cenários 4, 5 e 5b refeitos (não aprovado = nada; aprovado =
    bom dia; repete no dia útil seguinte; domingo só com tarefa do dia) +
    os outros 7; todos passam.
- **Projetos — Ladies Weekend 2026 › Calendário de Social › Pós-evento:**
  Fim nas 13 etapas — Post 1 (Selecionar 21/10, Editar/Aprovar/Postar 22/10),
  Post 2 (Pedir 21/10, Receber/Editar/Aprovar 23/10, Postar sáb 24/10), Post 3
  (Escrever 26/10, Arte/Aprovar 27/10, Postar 28/10). Mães por herança: Post 1
  22/10, Post 2 24/10, Post 3 e Pós-evento 28/10, Calendário de Social 21/10 →
  28/10, Realizar Ladies Weekend 2026 27/10 → 28/10. Histórico em cada linha.
  Backup `bkp_projetos_2026-10-21_antes_lw_pos_evento`; revisão 7386 → 7387;
  `sql/2026-10-21_lw_pos_evento_datas.sql`.
- Também nesta sessão: conferido que às 9h25 de hoje a rotina antiga mandou
  o template `aviso_dash` pra Karina, Leonardo e Roberto (janelas fechadas).

---

## 2026-10-21 — Carinha: jeito novo de mandar mensagem (conversa, trava, resumão)

Pedido da Karina em 20/10 (18h09–18h41); "pode começar" às 18h41; OK pra
publicar em 21/10 às 9h26. **Sem piloto: vale pra todos** (Karina, Isabela,
Leonardo, Roberto), cada um só com o que é seu (REGRA DO ROBÔ segue).

- **O que mudou (regras em `worker/instrucoes/lembretes.md`):**
  - Só chama quando tem coisa; uma coisa por mensagem (tarefa, e-mail,
    Slack; reuniões do dia juntas numa só, "precisa de algo pra elas?").
  - **Trava:** no máximo 2 mensagens por conta própria seguidas sem resposta
    em 4h. Furam: reunião nova (avisada antes do horário) e tarefa nova que
    vence hoje/atrasada.
  - Vence hoje vem de cara (várias = uma mensagem com [Ver a 1ª]…). Depois,
    tarefas por prioridade e, entre iguais, a mais difícil. Fechou uma
    (Finalizar, prazo, Depois) → "Próxima: …" sozinha. 5+ tarefas → resumão
    por projeto ("x não iniciadas e y em andamento… por qual?").
  - Texto de conversa (sem "1/5", "Ver próxima", "Onde quer ver?", "Nada
    desse lado", lembrete do meio-dia). Botão novo: **Depois**.
  - Fim de semana: só tarefa do próprio dia; e-mail/Slack/reunião pra segunda.
  - **Janela de 24h:** template só segunda 9h25 (`carinha_segunda`; até a
    Meta aprovar, cai no `aviso_dash` se houver assunto). Outros dias, janela
    fechada = nada. Manutenção em dias úteis 8h–21h: "Tudo certo por aí?
    Precisa de algo?" quando a janela vai fechar sem assunto.
  - E-mail muito importante não vai mais na hora pra quem está na Projetos:
    entra na fila (com a trava). E-mail/Slack não vão mais "no meio" da
    resposta do Claude.
  - A rodada dos :35 (Google) também roda a conversa (e-mail e reunião nova
    não esperam os :05). Chamadas por pessoa por rodada: ~11 (igual antes).
  - Transição: hoje (21/10) a manhã antiga já tinha saído às 9h25; o dia é
    montado na 1ª rodada sem repetir o que ela já mostrou.
- **Onde:** `worker/whatsapp-bridge.js` — bloco "CONVERSA PROATIVA" (novo:
  `pjPlanejarDia`, `pjDespachar`, `pjTrava`, `pjResolver`,
  `pjTratarConversa`, `pjManutencao`, `pjTemplateSegunda`,
  `pjReunioesFuturas`; saíram `pjManha`, `pjMandarDaFila`, `pjUrgentes`,
  `pjMandarEmails`, `pjReunioesHoje`), `pjTratarBotao`, `pjTratarPendencia`,
  `tratarMensagem`, `googleRodada`, `processarEmails`, `instrucoesPj`;
  `worker/instrucoes/lembretes.md`; `claude/LEIA-PRIMEIRO.md`.
  Estado novo em `pj_estado_<tel>.conv` (`wpf_agente_config`). Sem SQL.
- **Testes:** 8 cenários simulados (Supabase/Meta/Claude/Google falsos), 46
  verificações + transição: trava, vence hoje, reuniões, resumão, Depois,
  Mudar prazo, e-mail esperando a conversa, reunião/tarefa nova furando a
  trava, sábado, segunda com template, janela fechada, manutenção, revisor.
- **Karina precisa:** criar o template (virou `carinha_bom_dia`, ver 2ª
  sessão de 21/10); orientar a equipe a mandar "oi" e responder o Carinha.

---

## 2026-10-20 (22ª) — Projetos: USA e UK bloqueados (50 Federações)

Pedido da Karina às 17h13 ("os EUA todo e o UK todo põe bloqueado").

- **50 Federações › 🇺🇸 @United States of America e 🇬🇧 @United Kingdom:**
  toda linha aberta → **Bloqueado**; o que já estava Finalizado ficou (USA: 5,
  ex. "Buscar e contatar candidato"). Mães recalculadas pela regra: os dois
  países e as linhas de dentro com algo aberto = Bloqueado. UK: 24 linhas
  bloqueadas; USA: 19 bloqueadas + 5 finalizadas. Histórico em cada linha.
  Revisão → 9572.
- O item "USA e UK — falaremos mais tarde" do Prox Passos segue em aberto
  (datas e o processo deles).

---

## 2026-10-20 (21ª) — Projetos: dificuldade em todas as linhas

Pedido da Karina às 17h10; "pode" às 17h11.

- **Tarefas da ponta pelo verbo:** **Alta** = Firmar · Discutir · Apresentar
  a proposta · Abrir a federação · Pesquisar candidato · Montar o agente / a
  criação / a postagem · Realizar · Mandar fazer (troféu/medalhas) · Escrever
  o regulamento · Coletar a lista de jogadores · Negociar. **Baixa** = Enviar ·
  Mandar (mensagem/doc) · Avisar · Aprovar · Postar · Publicar · Subir ·
  Marcar · Confirmar · Agradecer · Acompanhar · Receber · Cobrar/cobrança ·
  Perguntar · Listar · Dar acesso · Imprimir · Pegar · Contatar · Recontatar ·
  Tirar. **Média** = o resto (criar, escrever, preparar, coletar, verificar,
  definir, mapear, testar, revisar, aplicar, reiniciar…).
- **Linha com algo dentro:** a maior dificuldade entre as de dentro.
- Valores antigos (50 Federações, postos pelo Claude em 09/10) reaplicados
  pela regra. **Total:** Alta 288 · Média 1.287 · Baixa 904. Histórico em
  cada linha que mudou. Revisão → 9571.

---

## 2026-10-20 (20ª) — Projetos: passar o mouse na cor mostra a frente

Pedido da Karina às 17h10.

- **`index.html`:** `<span class="pj-barra-dica" title="Frente: …">` invisível
  sobre a barrinha (1ª coluna), na mesma largura do degrau de cada nível (5 a
  30px). Mostra "Frente: Federações / Eventos / Comitê / Marketing / Sem
  frente". Testes ok (24, com a dica e a largura conferidas).

---

## 2026-10-20 (19ª) — Projetos: entrega no mesmo tom da etapa

Pedido da Karina às 17h08 ("usa a cor da 1ª filha também na mãe"); "pode".

- **`index.html` (CSS):** barrinha da **entrega** passa a usar o tom da
  etapa: Federações/sem frente #1f3b64 → **#4a78b5**; Eventos #3b1f64 →
  **#7a4ab5**; Comitê #7a1f4f → **#c24a87**; Marketing #8a3b12 → **#c4622d**.
  Largura do degrau segue marcando o nível. Testes ok (23).

---

## 2026-10-20 (18ª) — Projetos: liberada pra Isabela + barrinha na cor da frente

Pedido da Karina às 17h01.

- **Acesso:** lista nova `PROJETOS_LOGINS = ["karina", "isabela"]` e
  `projetosLiberado()` (classe `body.pode-projetos`). Usada no botão da guia,
  no `projetosBridge.get` (a Isabela grava na nuvem) e nos links `?pj=` /
  `?dia=`. **Tasks (piloto) e Gestão continuam só pra Karina**
  (`PILOTO_LOGINS` não mudou). Login dela: `isabela`
  (isabela@worldpokerfederation.org, colab). Banco já permitia (RLS
  `wpf_tem_acesso`).
- **Cores da barrinha pela frente da entrega** (classe `fr-<frente>` na
  linha; degraus do mais escuro ao mais claro por nível): Federações e sem
  frente = azul (igual); **Eventos** = roxos (#3b1f64 → #efe9f8); **Comitê** =
  rosas (#7a1f4f → #f8e8f0); **Marketing** = laranja queimado (#8a3b12 →
  #f8e8de).
- **Testes:** navegador sem tela como Karina (23 ok), Isabela (24 ok: vê a
  Projetos, não vê Tasks piloto/Gestão, grava) e Roberto (não vê a Projetos);
  cores conferidas por nível.
- **Não feito:** no WhatsApp, o "Ver na Dash" do Carinha segue só pra admin
  (Worker) — ver Prox Passos.

---

## 2026-10-20 (17ª) — Projetos: Frentes (sai Iniciativa; Institucional vira Eventos)

Pedido da Karina às 16h57.

- **`index.html`, `FRENTES_PJ` (só a Projetos):** "Iniciativa" saiu da lista;
  "Institucional" agora aparece como **"Eventos"** (id interno continua
  `institucional`, sem migrar dado). Tasks 2 e Tasks (piloto) têm listas
  próprias e não foram tocadas.
- **Dados (revisão → 9545):** Comunicação com Membros Eventos → **Federações**;
  Promover Nations Cups Federações → **Eventos**; Promover TDA em 4
  continentes Iniciativa → **Eventos**. Ficou: Federações = 50 Federações
  Membros, Comunicação com Membros · Eventos = Promover Nations Cups,
  Promover TDA, Organizar o 1º Campeonato Mundial · Comitê e Marketing como
  estavam. Histórico registrado.
- Testes: os 22 do navegador sem tela, ok.

---

## 2026-10-20 (16ª) — Projetos: prioridade em todas as linhas

Pedido da Karina às 16h51; ajustes às 16h53 (Social media automática toda
Baixa; LW 2026 entre Alta e Média, "tudo lá foi importante"; resto
"perfeito").

- **Todas as ~2.480 linhas** (abertas e finalizadas) com prioridade, por
  regra. Os 558 da 50 Federações (postos pelo Claude em 09/10, nenhum à mão
  pela Karina) foram reaplicados pela regra.
  - Gerais: "Aprovar…" = Alta; Avisar / Confirmar o recebimento / Agradecer /
    Acompanhar / Fazer o relatório = Baixa (exceto "Avisar que não dá pra
    manter a posição…", que é Alta, parte da cobrança final — corrigido na
    sequência, 62 linhas).
  - 50 Federações: entrega, continentes, países, buscar e contatar,
    apresentar, abrir, cobrança final (+ aviso), tirar do site, reiniciar
    contato = Alta; coletar/verificar documentos, 1ª–3ª cobrança, estatuto,
    registro = Média; informações, criação e postagem da página = Baixa.
  - LW 2026: Preparativos e Stops = Alta; o resto = Média.
  - Chegar a 16 mil seguidores (Social media automática e Diagnóstico) =
    Baixa.
  - PANAM: plano de ação, regulamento, times, inscrições, realização = Alta;
    anúncio, logística, premiação, mídia, divulgação = Média; fechamento =
    Baixa. Asia Nations Cup = Média (banco de fotos = Baixa).
  - TDA: Firmar a parceria = Alta; promover nos continentes = Média.
    10 Grupos Fem: Grupos = Alta, Mapeamento = Média. Campeonato Mundial =
    Alta. 185 menções: SoMuchPoker = Alta, resto Média. 23.260 acessos =
    Média. Comunicação com Membros = Média (Streaming = Baixa).
- **Total:** Alta 1.190 · Média 859 · Baixa 430 (antes da correção do
  aviso: +62 Alta, −62 Baixa). Histórico em cada linha que mudou.
- SQL com trava. Revisão → 9544.

---

## 2026-10-20 (15ª) — Projetos: 50 Federações dividida entre Autoridade e Governança

Karina às 16h48 ("docs, páginas institucionais… é governança; fechar novas
feds, a expansão em si, é autoridade"); "pode" às 16h50.

- Nos **62 países** da `pj-cl-f14` (USA e UK incluídos — só classificação),
  objetivo próprio **Autoridade** em: Buscar e contatar candidato (`-s1`),
  Apresentar a WPF (`-s2`), Abrir a federação (`-s3`) e Coletar documentos ›
  Reiniciar o processo de contato (`-s4-c6`) = 248 linhas (o que está dentro
  herda). O resto (documentos, cobranças, verificação, informações e páginas
  do site) segue Governança, herdado da entrega.
- **Barras:** Autoridade 554/857 · Governança 518/848 · Alcance 167/254.
- Histórico registrado. Revisão → 9542.

---

## 2026-10-20 (14ª) — Projetos: Social media automática começa em 09/11

Karina às 16h43 ("começar na segunda semana de nov") e 16h48 ("Aplicar na
WPF só em 08/01").

- **`pj-v4-0114`** e tudo dentro: grupos 1 a 5 empurrados **12 dias úteis**
  (Mapear os erros 09→11/11 · Liberar os acessos 09→10/11 · Pesquisar 12→18/11
  · Montar o agente 19/11→02/12 · Testar no Pokercine 03→22/12); **Aplicar na
  WPF** (`pj-v4-0115`) empurrado 22 dias úteis → **08/01→25/01/2027**.
  Duração de cada passo mantida; sem fds, 02/11, 20/11, 25/12, 01/01.
  Histórico em cada linha. Revisão → 9541.

---

## 2026-10-20 (13ª) — Projetos: barras de objetivo contam tarefas; objetivo por linha

Karina às 16h40 ("dividir as tasks em alcance, autoridade e governança pra
mostrar o valor certinho no gráfico") e 16h43 ("conta tarefas"; Comunicação
com Membros → Governança; "Atualizar o site" apagada por ela, não recuperar).

- **`index.html`, bloco PROJETOS** (33 linhas inseridas, 10 trocadas):
  - **Barras Autoridade/Alcance/Governança** contam **tarefas** (linhas da
    ponta; fora as canceladas e as que estão dentro de linha cancelada) pelo
    **objetivo efetivo**; antes contavam entregas inteiras finalizadas. Rótulo
    "feitas/total"; dica com %. Atraso da cor também só pelas tarefas.
  - **Objetivo por linha:** etapa/tarefa pode ter objetivo próprio; vazio =
    herda o de cima (select com "↳ Nome" em cinza itálico, classe
    `is-herdado-obj`). `mapearObjetivos()` no `render()`; `objetivoDe`,
    `temObjetivo`, `pontasDoObjetivo`. Filtro pela barra mostra entregas com
    alguma linha daquele objetivo. Coluna Objetivo continua oculta por padrão
    (botão ⋯ do cabeçalho mostra).
  - Sem permissão nova no `CATALOGO_PERMISSOES` (campo já existia).
- **Dados (Supabase, revisão → 9540):** Comunicação com Membros
  Autoridade → **Governança**; → **Alcance**: LW 2026 › Calendário de Social,
  Alinhamento de Mídia, Divulgação nas Mídias; TDA › Promover na Ásia / América
  do Norte / Europa / América Latina; Asia Nations Cup › Promoção; PANAM ›
  Anúncio, Preparativos › Mídia e Divulgação. Histórico registrado.
- **Como fica hoje:** Governança 842/1282 · Autoridade 230/423 · Alcance
  167/254.
- **Testes:** os 19 anteriores + 3 novos (barras por tarefa e objetivo
  efetivo, célula mostrando o herdado, barra atualiza ao finalizar) = 22 ok.
- **Registro:** às 16h40 a etapa **"Atualizar o site"** (entrega Chegar a
  23.260 acessos no site) foi apagada pela Karina na Dash, com a Mongólia,
  Armenia, Sweden, bandeiras e matérias de torneio dentro. Ela decidiu não
  recuperar ("o que está lá também está nos países em 50 Feds"). Backup mais
  recente com ela: `bkp_projetos_2026-10-13_antes_parenteses`.

---

## 2026-10-20 (12ª) — Projetos: página das federações novas (Mongólia, Armenia, Sweden)

Pedido da Karina às 16h24; OK nos 3 pontos às 16h39.

- **Atualizar o site › Publicar as páginas das federações novas:** processo
  de 10 passos em cada país: Coletar os dados da federação · Coletar os links
  de mídia · Coletar a diretoria · Criar ou pedir uma bio curta · Criar o doc
  com todas as infos · Mandar o doc pro Roberto (Isabela) › Criar a página ·
  Subir a página no ar · Avisar a Isabela (Roberto) › Enviar a página pra
  federação (Isabela).
  - **Mongolia** (`pj-cl-np-749646603d`): Não iniciado, 21/10 → 29/10
    (21, 21, 21, 22, 23, 23, 26→27, 28, 28, 29). "Colocar no ar"
    (`pj-mig-0588-ck3`) virou "Subir a página no ar".
  - **Armenia** e **Sweden**: mesmos passos, já **Finalizado**, sem datas
    (data real desconhecida). "Coletar infos" (`ck0`) virou "Coletar os dados
    da federação"; "Colocar no ar" (`ck1`, `ck2`) virou "Subir a página no
    ar". Ids novos `<país>-st1..st10`.
- **50 Federações › Mongolia:** "Criar página no site" (`p43-s7`) e "Postar
  página no site" (`p43-s8`) Finalizado → **Não iniciado** (a página ainda
  não está no ar), datas 26→27/10 e 28/10.
- Histórico registrado; SQL com trava. Revisão → 9530.

---

## 2026-10-20 (11ª) — Projetos: "Social media automática" (Pokercine → WPF)

Pedido da Karina às 16h24; "vira corrigir erros" / "estão bons" às 16h36.

- **Entrega "Chegar a 16 mil seguidores no Instagram":** "Pokercine social
  media no ar" (`pj-v4-0114`) virou **"Social media automática"**
  (21/10→22/12) e "WPF social media no ar" (`pj-v4-0115`) foi pra dentro dela
  como **"Aplicar na WPF"**. Grupos:
  1. Mapear os erros (`pj-cl-sma-1`) › Mapear todos os erros do social media
     (`pj-mig-0616`, antes "Mapear o que precisa pra ir por ar"), 21→23/10.
  2. Liberar os acessos › Dar à Karina o acesso ao GitHub do Pokercine
     (**Roberto**, 21/10) › Conferir os acessos ao Instagram e à Meta do
     Pokercine (22/10).
  3. Pesquisar a forma mais rápida de montar um agente de postagem
     automática (26→30/10) › Levantar as opções › API da Meta · Agendadores ·
     Agente com IA › Comparar custo, esforço e limites › Conferir as regras
     da Meta › Escolher a abordagem.
  4. Montar o agente no Pokercine (03→13/11) › tipos de post › de onde vem o
     conteúdo › criação do post › Texto · Imagem › postagem automática ›
     aprovação antes de postar › frequência.
  5. Testar no Pokercine (16/11→04/12) › 1º post de teste › Conferir os posts
     › **Corrigir os erros** (`pj-mig-0618`, antes "Consertar o que precisa
     pra dar continuidade", status mantido) › Deixar rodando por 2 semanas ›
     Avaliar o resultado.
  6. Aplicar na WPF (`pj-v4-0115`, 07→22/12) › Aplicar a identidade visual da
     WPF (`pj-mig-0622`, antes "Duplicar projeto pra WPF") › Testar com posts
     da WPF › Aprovar os posts › Linkar ao Instagram da WPF (`pj-mig-0624`,
     antes "Conectar as midias sociais da wpf") › Acompanhar a 1ª semana.
- Tudo com Karina, menos o acesso ao GitHub (Roberto). Sem 02/11 e 20/11.
  Ids antigos mantidos (Histórico preservado + linha da mudança); novos
  `pj-cl-sma-*`. Status das mães acerta quando a Dash abrir (regra nova).
- SQL com trava. Revisão → 9529.

---

## 2026-10-20 (10ª) — Projetos: mãe herda status e datas das filhas (código)

Pedido da Karina às 14h41; regras às 14h47 ("arruma, não troca a regra";
atraso sobe) e (b) às 16h24 ("a mãe só fica bloqueada quando tudo dentro
dela tá bloqueado").

- **`index.html`, bloco PROJETOS** (68 linhas inseridas, 3 trocadas):
  `temFilhas`, `atrasoDentro`, `atrasada`, `statusDasFilhas`,
  `calcularMaes()` (de baixo pra cima), chamada no `render()` e no
  `projetosBridge.apply` (salva se mudou).
  - **Status da linha com algo dentro** (canceladas fora): todas canceladas
    → Cancelado · todas finalizadas → Finalizado ("Finalizado em" = o da
    última filha) · tudo o que está aberto bloqueado → Bloqueado · nada
    começado (Não iniciado, Falta detalhar ou Bloqueado) → Não iniciado
    (entrega em "Falta detalhar" continua assim) · resto → Em andamento.
  - **Datas:** Início = 1º Início das filhas, Fim = último Fim; sem data nas
    filhas, a mãe fica com a dela.
  - **Travado na mãe:** select de status (`disabled`, classe `is-auto`),
    prazo (vira texto, sem pop-up), "Finalizado em"; trava também no
    `aoMudar` e no pop-up do dia. Dica: "Calculado pelas tarefas de dentro".
  - **Vermelho** de atraso sobe de qualquer nível ("Tem tarefa atrasada aqui
    dentro").
  - **Histórico** da mãe: "Calculado pelas tarefas de dentro · …", autor
    "Dash (automático)".
  - Sem função nova pro `CATALOGO_PERMISSOES` (é comportamento da tabela).
- **Efeito nos dados ao abrir a Dash** (simulado): UK e o "Buscar e
  contatar candidato" dele Bloqueado → Não iniciado (só um passo dentro
  está bloqueado; regra b); 48 mães com datas herdadas.
- **Testes:** 19 em navegador sem tela com a Dash real (login e nuvem
  simulados): os 6 casos de status, travas, datas, Finalizado em, atraso de
  neta subindo, Histórico, folha mudando a mãe, mudança forçada recusada,
  gravação na nuvem, sem erro de JS.
- **Não feito:** o Worker (Carinha) não recalcula as mães — quando ele muda
  uma folha pelo WhatsApp, a mãe só acerta quando alguém abre a Dash.

---

## 2026-10-20 (9ª) — Projetos: PANAM Nations Cup detalhada pra 2027

Pedido da Karina às 16h10 e 16h13 (detalhar até a ação, ex. troféu; BSOP e
H2 com Leonardo, o resto que estava com ele → Karina); "manda bala" às 16h16.

- **`pj-cl-np-6a1e6ea233`** (Promover Nations Cups › PANAM Nations Cup):
  **01/02/27 → 06/12/27**, 115 linhas embaixo. Grupos:
  1. **Definir o plano de ação** (`pj-v4-0086`, 01/02→03/03): Discutir com o
     BSOP… durante o BSOP Millions 2027 (`pj-mig-0524`) e Discutir com o H2…
     (`pj-mig-0526`), ambos Karina + Leonardo, cada um › Preparar a proposta ›
     Marcar a reunião › Apresentar a proposta › Receber a resposta; Definir
     onde será o evento; Definir a data do evento; Definir o formato do
     torneio › Estrutura de blinds · Buy-in · Premiação em dinheiro · Número
     de jogadores por time · Regras dos times.
  2. **Anúncio** (`pj-cl-panam-2`, 08→19/03): release (Roberto, aprovação
     Karina) e Informar os membros latino-americanos (Isabela).
  3. **Preparativos** (`pj-cl-panam-3`, 05/04→19/11): Regulamento · Times
     (Isabela) · Inscrições · Logística › Mesas e dealers · Credenciamento ·
     Hospedagem dos times · Premiação › Troféu e Medalhas (designer › orçamento
     › design › fornecedor › orçamento › enviar design › mandar fazer ›
     receber) · Mídia › Cobertura · Transmissão · Fotos (Roberto) ·
     Divulgação (Roberto).
  4. **Realização** (`pj-cl-panam-4`, 22→26/11 — **estimativa**, data do BSOP
     Millions 2027 desconhecida).
  5. **Fechamento** (`pj-cl-panam-5`, 29/11→06/12).
- Os 3 ids antigos mantidos (nomes, responsáveis e datas trocados, Histórico
  preservado); antes: 19→23/10/26, com os 4 da equipe.
- Datas só em dia útil, sem Carnaval, Sexta-feira Santa, 21/04, Corpus
  Christi, 07/09, 12/10, 02/11, 15/11. Datas das linhas de cima = 1º Início e
  último Fim das de baixo.
- SQL com trava (só gravava com a PANAM no formato antigo e sem ids
  `pj-cl-panam-`). Revisão → 9528.

---

## 2026-10-20 (8ª) — Projetos: "Firmar a parceria WPF+TDA" detalhada pra janeiro

Pedido da Karina às 16h04; respostas às 16h06 (Leonardo responsável + passo
de ajuste; 19/01 como estimativa; resto ok).

- **`pj-v4-0081`** (entrega Promover TDA em 4 continentes), 02→06/11 virou
  **04/01→29/01/2027**: Listar o que queremos (04/01) › Listar o que
  oferecemos (05/01) › Criar o PPT da proposta (06→08/01) › Levar o PPT pro
  Leonardo (Karina + Leonardo, 11/01) › Ajustar o PPT com o retorno do
  Leonardo (12/01) › Marcar a reunião com o Matt Savage (13/01) › Apresentar
  a proposta (19/01, estimativa — depende da agenda dele) › Firmar a parceria
  (29/01). Resto com Karina.
- Os 2 primeiros renomeados ("Definir…" → "Listar…", ids `pj-mig-0496/0498`
  mantidos); novos `pj-cl-tda-3..8`. "Marcar a reunião" foi pra 13/01 por
  causa do passo de ajuste (antes 12/01).
- SQL com trava; Histórico registrado. Revisão → 9508.

---

## 2026-10-20 (7ª) — Projetos: "Sugerir streaming de documentário" detalhada

Pedido da Karina às 16h01; "perfeito, bala" às 16h02 (Selecionar feds sai;
datas ok).

- **`pj-mv85gy483jk1`** (entrega Comunicação com Membros), agora: Pegar o
  material de release do documentário (Karina + Roberto, 26/10) › Criar a
  matéria sobre o documentário (Karina, 27/10) › Revisar a matéria (Roberto,
  28/10) › Postar a matéria (Roberto, 28/10) › Criar a mensagem (Karina,
  29/10) › Falar do documentário · Colocar o link da matéria · Sugerir o
  streaming › Enviar a mensagem nos grupos de WhatsApp (Karina, 30/10).
  Ids novos `pj-cl-ds-1..5`, `pj-cl-ds-5-1..3`.
- "Mandar mensagem para selecionadas" (`pj-mv85hpsti34a`) virou "Enviar a
  mensagem nos grupos de WhatsApp" (Início 26/10 → 30/10). **Saiu**
  "Selecionar feds que possam ter interesse" (`pj-mv85hdgb1yoh`, sem
  referências). Linha de cima continua 26→30/10.
- SQL com trava; Histórico registrado. Revisão 9504 → 9507.

---

## 2026-10-20 (6ª) — Projetos: dados acertados pra regra "mãe herda das filhas"

Karina às 14h47 ("arruma, não troca a regra"; "o que estava finalizado
continua") e 14h50 ("se o topo estava finalizado… põe tudo como finalizado").

- **127 linhas → Finalizado:** toda linha não finalizada/cancelada embaixo de
  uma linha Finalizada. Quase todas nos 14 Stops do **Ladies Weekend 2026**
  (fotos da abertura, vídeos, campeã, nº de jogadoras, Rafael, adesivos,
  vídeo da host — Karina escolheu marcar tudo); mais a linha sem nome em
  Ukraine › Postar página no site. "Finalizado em" vazio (data real
  desconhecida). Histórico: "… → Finalizado (a linha de cima já estava
  Finalizada)".
- **UK** (50 Federações): "Pesquisar candidato" Não iniciado → Bloqueado
  (país e "Buscar e contatar candidato" seguem bloqueados pela regra).
- **Correção de informação:** eu tinha dito à Karina que os 14 países que
  mudariam eram da 50 Federações; eram os Stops do LW (corrigido com ela
  antes de gravar).
- **A regra em si (código) ainda não foi feita** — ver Prox Passos.
- SQL com trava. Revisão → 9504.

---

## 2026-10-20 (5ª) — Projetos: "Comunicação com Membros" reorganizada (Holidays + ações das federações)

Pedido da Karina às 14h06; respostas às 14h10 e OK às 14h12 ("cria todos").

- **Entrega `pj-v4-0071`:** nome "Comunicação Clara com Membros" →
  **"Comunicação com Membros"**; critério → "• Parceiros receberam as
  mensagens de Holidays • Matéria das ações das federações publicada e
  enviada a cada trimestre" (saiu o ppt do LW).
- **Mensagens de Holidays** (`pj-v4-0070`, antes "Programar e-mails de
  Holidays"): Natal, Ano Novo, Ano Novo Lunar e Dia Internacional da Mulher
  (ids antigos `pj-cl-np-…` mantidos) subiram um nível e ganharam 4 passos
  (`…-m1..m4`): Escrever a mensagem (Isabela) › Enviar pra aprovação
  (Isabela) › Aprovar a mensagem (Karina) › Enviar pra todos os parceiros que
  celebram (Isabela). Datas (escrever/aprovar/enviar): Natal 10/12 · 14/12 ·
  24/12; Ano Novo 10/12 · 14/12 · 31/12; Ano Novo Lunar 22/01 · 26/01 · 05/02;
  Dia da Mulher 22/02 · 24/02 · 08/03. Fim de cada data = dia do envio (o
  Lunar era 06/02, sábado).
- **Saíram:** "E-mail de fim de ano" (`pj-v4-0066` + `0063..0065`, virou o
  Ano Novo), "Definir as datas dos Holidays" (`0067`), "Escrever os e-mails"
  (`0068`), "Programar o envio" (`0069`). Nenhuma outra linha apontava pra elas.
- **Novo — Promovendo ações das federações** (`pj-cl-cm-pa`), ciclos Março,
  Junho, Setembro e Dezembro 2027 (`…-pa-1..4`), cada um com (`…-pa-N-1..5`):
  Coletar os principais acontecimentos das federações (Karina) › Criar a
  matéria (Karina) › Revisar a matéria (Roberto) › Postar a matéria (Roberto)
  › Mandar mensagem a todos sobre a postagem (Isabela). Março: 01→12/03 ·
  15→19/03 · 22→24/03 · 29/03 · 30/03 (desvia da Sexta-feira Santa); os outros
  no mesmo ritmo (Junho 01→29/06, Setembro 01→28/09 sem o 7/9, Dezembro
  01→28/12).
- **Sugerir streaming de documentário:** igual, por último.
- **Conferido:** 50 linhas na entrega, nenhuma data em sábado/domingo.
  Histórico registrado; SQL com trava. Revisão 9459 → 9460.

---

## 2026-10-20 (4ª) — Projetos: passos da pesquisa de grupos femininos por região

Pedido da Karina às 13h50 (print da linha); "sim" às 13h57 e 13h58.

- **Onde:** entrega **"10 Grupos Fem Membros"** › Mapeamento › **Pesquisar
  os principais grupos femininos por região** (`pj-mig-0244`).
- **Novo:** em cada região (`pj-mig-0244-ck0..ck4`), 5 passos com Karina
  Bupp, Não iniciado (ids `…-ckN-g1..g5`): Pesquisar grupos › Listar os
  grupos nas tarefas › Detalhar as tarefas de cada grupo › Datar as tarefas
  › Colocar responsáveis.
- **Datas** (1 dia útil por passo, região começa 2 dias úteis depois da
  anterior; sem fds, Finados e 20/11): Europa 03→06/11 · América do Norte
  05→10/11 · América Latina 09→12/11 · Ásia e Oceania 11→16/11 · África
  13→18/11 (Datar e Responsáveis no mesmo dia). Início/Fim de cada região =
  1º e último passo.
- **Correções:** Início da linha 01/11 (domingo) → 03/11; " Europa" → "Europa"
  (espaço sobrando). Fim da linha (23/11) não mudou.
- **Histórico** registrado; SQL com trava. Revisão 9451 → 9452.

---

## 2026-10-20 (3ª) — Projetos: responsáveis, aviso da Karina e datas dos 8 em abertura

Pedido da Karina às 13h24; respostas às 13h29 (USA e UK fora, "falaremos
mais tarde") e 13h31; "pode" às 13h32.

- **Nos 60 países (todos menos USA e UK) da "50 Federações Membros":**
  - **Responsável Karina Bupp** em todas as linhas (país e passos, inclusive
    finalizados). Antes só havia Karina ou ninguém.
  - **Isabela Castro** em Perguntar dos documentos e do andamento, Fazer a
    2ª cobrança, Fazer a cobrança final e Avisar que não dá pra manter a
    posição… (240 linhas).
  - **Aviso novo da Karina:** "Fazer a 3ª cobrança" (`…-s4-c7`), entre a 2ª
    e a final; a antiga "Fazer a 3ª cobrança" (`…-s4-c3`) virou **"Fazer a
    cobrança final"**. Status herdado da coleta.
- **Datas dos 8 em abertura** (Ireland, Portugal, Macao, Malaysia,
  Philippines, Singapore, Ecuador, Panama): 1ª pergunta 22/10 · 2ª cobrança
  29/10 · 3ª cobrança 05/11 · cobrança final + aviso 12/11 (antes 05/11) ·
  Estatuto, Registro 12/11 · tirar do site + reiniciar 26/11 (antes 19/11) ·
  Abrir a federação 12/11 · Coletar documentos 22/10→26/11 · Verificar
  documentos 17/11 · Coletar informações pro site (Links, Fotos, Board)
  24/11 · Criar página 27/11 · Postar página 30/11 · país 22/10→30/11.
- **USA e UK:** não mexidos (assunto pra outra conversa).
- **Histórico:** cada mudança de responsável, nome e data registrada na linha.
- **Onde:** Supabase, seção `projetos`, SQL com trava. A 1ª tentativa parou
  na trava (Karina editou um Fim na Dash às 13h24, revisão 9350 → 9362); nada
  se perdeu, gravado em cima da versão dela. Revisão 9362 → 9363.
- **Conferido:** 60 avisos novos, 60 "cobrança final", nenhuma data em
  sábado/domingo; países abertos sem data: só USA e UK.

---

## 2026-10-20 (2ª) — Projetos: prazos de pesquisa/contato e coleta de documentos em 3 cobranças

Pedido da Karina às 13h11 e 13h16; aprovado às 13h18 (os 8 países da coleta;
datas ok, "nada em fds"; levar pros 62; pular Finados).

- **Processo padrão novo (nos 62 países da "50 Federações Membros"):**
  - `Buscar e contatar candidato` › Pesquisar candidato › Contatar candidato
    › Receber a resposta (7 dias) › Recontatar candidato (dia útil seguinte).
    Ids `…-pNN-s1-r1..r4`.
  - `Coletar documentos` › Perguntar dos documentos e do andamento › Fazer a
    2ª cobrança › Fazer a 3ª cobrança (› Avisar que não dá pra manter a
    posição por muito mais tempo) › Estatuto › Registro › Tirar o país do
    site › Reiniciar o processo de contato. Ids `…-pNN-s4-c1..c6`
    (c4 = o aviso, dentro da 3ª cobrança).
  - Status: herdam Finalizado/Cancelado da linha de cima; senão Não iniciado.
    Responsável: Karina Bupp em todas as linhas novas.
- **Datas — 12 países sem nada começado (2 por dia útil, sem Finados):**
  Austria e Croatia 26/10 → resposta 02/11 → recontato 03/11; Denmark e
  Finland 27/10 → 03/11 → 04/11; Lithuania e Netherlands 28/10 → 04/11 →
  05/11; Serbia e Slovakia 29/10 → 05/11 → 06/11; Slovenia e Vietnam 30/10
  → 06/11 → 09/11; Morocco e New Zealand 03/11 → 10/11 → 11/11. Início/Fim
  do país e de "Buscar e contatar candidato" = contato → recontato
  (Histórico registrado).
- **Datas — 8 países em abertura (Ireland, Portugal, Macao, Malaysia,
  Philippines, Singapore, Ecuador, Panama):** 1ª pergunta 22/10, 2ª cobrança
  29/10, 3ª cobrança (e o aviso) 05/11, tirar do site e reiniciar o contato
  19/11. Datas do país e de "Coletar documentos" não mudaram.
- **Onde:** Supabase, seção `projetos`, um bloco SQL com trava (revisão 9349,
  estrutura conferida país a país, 12/8/62 países). Revisão 9349 → 9350.
- **Conferido:** 240 datas na entrega, nenhuma em sábado/domingo; status
  certos em Austria, Morocco, Ireland, Panama, Brazil, UK, USA. Outras
  entregas e CRM intactos.

---

## 2026-10-20 — Projetos: 9 países saem da "50 Federações Membros"

Pedido da Karina às 12h59; "pode seguir" às 13h02 (só na Projetos, CRM não
mexido).

- **O que mudou (só dados, nenhum código):** apagados da entrega
  **"50 Federações Membros"** (`pj-cl-f14`), com as 8 subtarefas de cada
  (81 linhas): Europa — @Albania (`p01`), @Greece (`p15`), @Hungary (`p16`),
  @Latvia (`p20`), @Moldova (`p22`), @Russia (`p28`); Américas — @Guatemala
  (`p58`); África — @Algeria (`p65`), @Senegal (`p68`). Todos estavam Não
  iniciado (país e subtarefas); nenhuma outra linha apontava pra eles.
- **Onde:** Supabase, seção `projetos`, via SQL com trava (só gravava na
  revisão 9348 e com os 9 ids presentes). Revisão 9348 → 9349.
- **Conferido:** 62 países (Europa 29, Ásia 13, Américas 13, África 5,
  Oceania 2), 496 subtarefas, nenhum id dos 9 restante, demais entregas e
  CRM (*Membros - Federações*) intactos. Meta 50 segue coberta.
- **Por quê:** atualização da lista de candidatas pedida pela Karina.

---

## 2026-10-15 — Manhã começa pelo resumo e garante que a pessoa veja agenda e tarefas

Karina às 9h42 (print: "3 tarefas", depois "6 reuniões" e os botões — não
dava pra entender que os botões eram das tarefas) e 9h43–9h44 (perguntar por
onde começar; garantir que a pessoa veja tudo).

- **Worker:** 1ª mensagem "Hoje você tem N compromissos na agenda e M
  tarefas na Dash. Por onde quer começar?" [Ver agenda] [Ver tarefas]. Ver
  tarefas → "M tarefas de hoje… Onde você quer ver?" [Ver aqui] [Ver na
  Dash] (equipe: já vai a 1ª tarefa). Ver agenda → lista dos compromissos.
  "Falar aqui" virou **"Ver aqui"**. `estado.dia` guarda o que já foi visto:
  o que falta é oferecido no fim das tarefas, no Ver na Dash e depois de
  resolver; a partir do meio-dia, o que ainda faltar vai sozinho, uma vez.
  Só agenda: resumo + lista juntos; só tarefas: direto pra pergunta.
  "reuniões" → "compromissos" (agenda tem blocos como "Postar SA").
- **Revisor:** confere contagem de tarefas e de compromissos no resumo,
  lista da agenda completa, pergunta antes dos botões e botões certos.
- **Testes:** 86 simulados ok.

---

## 2026-10-14 (6ª) — Carinha novo liberado pra todos + pedido de reconectar o Google

Karina às 18h00 (teste da agenda com comandos), 18h15 ("não gostei, não vamos
testar"; agenda é automática) e 18h17 ("pode liberar e mandar pra todos";
cada um só o seu; Isabela e Karina também Slack).

- **Worker (commits `ab85b9a`, `c408ff1`):**
  - comandos de teste da agenda pelo WhatsApp (admin): `limpar agenda`,
    `agenda teste`, `agenda agora`, `agenda normal` — a Karina não quis usar;
    ficaram no código (ver Prox Passos);
  - rotina nova traz também **Slack** (só `recebe_slack`: Karina e Isabela)
    e **recado do sistema** (texto exato) junto dos e-mails; janela fechada
    com recado pendente → template uma vez, recado no "Ver agora";
  - abertura da equipe só com **[Falar aqui]** (a guia Projetos na Dash
    ainda é só da Karina; "Ver na Dash" só pra admin).
- **Supabase:** `projetos_liberados` = `{"todos": true}` (18h20). Avisos
  `sistema|reconectar_google_1410` pra Isabela, Leonardo e Roberto (texto:
  a partir de amanhã as tarefas do dia toda manhã + e-mails (+ Slack pra
  Isabela); função nova da agenda; reconectar o Google marcando todas as
  permissões, link google.html). Janela: Isabela aberta (recebe na rodada das
  19h05); Leonardo (última msg 23/09) e Roberto (nunca escreveu) recebem o
  template e o recado chega no "Ver agora".
  **Mudado às 18h40 (Karina: "eles vão mandar um oi"):** o recado não sai
  sozinho (nem rodada, nem template); vai com o texto exato quando a pessoa
  escreve qualquer coisa — "oi" recebe só o recado (commit seguinte).
- **Testes:** 80 simulados ok.

---

## 2026-10-14 (5ª) — Agenda: só a ação; as linhas de cima só na descrição

Karina às 17h56: "Promover TDA na Ásia…" apareceu na agenda, mas é linha
mãe (6 itens dentro); concluir na agenda não pode finalizar várias coisas.

- **Worker (commit `46f7758`):** `pjParaAgenda` só pega linha **sem nada
  dentro**; a descrição explica onde ela está ("Está dentro de: …, na entrega
  …"), o nome da linha na Dash, responsáveis, prazo e link, e avisa que
  concluir finaliza só ela; trava extra: concluída de linha com itens dentro
  não finaliza nada. A "Promover na Ásia" que já estava na agenda da Karina
  sai sozinha na próxima rodada (:35).
- **Observação:** a mãe "Promover na Ásia" tem Fim 09/10, mas o único item
  aberto (Post pós evento, Roberto/Isabela) vence 30/10 — prazo da mãe velho.
- **Testes:** 69 simulados ok.

---

## 2026-10-14 (4ª) — "Ver na Dash" vira pop-up só com as tarefas, com troca de status

Karina às 12h57 (no celular abriu a Dash normal) e 13h18 (mudar status
dentro do pop-up, visual simples e clean).

- **Dash (`index.html`, PROJETOS, `painelDoDia`, commit `53f6341`):** o
  painel lateral virou **pop-up centralizado** (no celular sobe de baixo,
  92% da tela), z-index máximo; Principais/Outras; "X de N finalizadas";
  cada tarefa com bolinha de prazo, prazo colorido, caminho e **status em
  pílula** (Não iniciado / Em andamento / Bloqueado / Finalizado) que grava
  igual à tabela (Histórico + nuvem); clicar no nome fecha e leva à linha.
- **Worker:** link `?dia=` com ids separados por `~` (sem vírgula, que o
  WhatsApp pode cortar) + `v=` (o celular não abre cópia velha do cache).
  Aceita os dois formatos.
- **Investigação:** com login simulado (sessão salva e login digitado),
  desktop e celular, o painel abriu — não reproduziu o problema do celular
  da Karina; as duas causas prováveis (link cortado na vírgula, cache)
  foram tratadas. Conferir no próximo teste dela.
- **Testes:** navegador sem tela com a Dash real e backend simulado: abre,
  muda status (1 de 3 finalizadas, riscada), nome leva à linha.

---

## 2026-10-14 (3ª) — Carinha é um só: a conversa também lê a Projetos; atalho "ver agora" tolerante

Karina às 12h33 (print: "ver ra" + "agora" caíram no Carinha de conversa,
que leu a Tasks antiga e jogou países soltos) e 12h46 ("não pode ter carinha
antigo e novo, tem que ser apenas o novo"; aprovou (a) e (b)).

- **Worker (commit `164a2e5`):**
  - (a) **atalho:** "ver agora", "agora", "tarefas", "minhas tarefas",
    "tarefas de hoje"… com erro de digitação (distância ≤ 2) abrem a lista de
    hoje ([Falar aqui] [Ver na Dash]) a qualquer hora; duas mensagens em
    sequência abrem uma vez só (90 s);
  - (b) **conversa pela Projetos** pra quem está em `projetos_liberados`:
    ferramentas `tarefas_de_hoje`, `buscar_projetos`,
    `propor_mudanca_projetos`, `propor_criacao_projetos` (+ Google, e pra
    admin Read AI e CRM); as da Tasks (buscar, resumo_alertas,
    propor_mudanca/criacao/contexto, analise_geral) desligadas; instrução
    nova (`instrucoesPj`): sempre "o que fazer + de qual projeto + prazo",
    nunca nome solto; só as da pessoa (as dos outros só se ela pedir); sem
    "Novidades" da Tasks. Mudança/criação pela conversa com "sim", Histórico
    e auditoria; quem não é admin só mexe nas próprias.
  - Bloco das instruções do Google virou constante (`INSTR_GOOGLE`), usada
    pelos dois textos.
- **Supabase:** `pj_estado_<tel da Karina>` zerado de novo pro teste.
- **Testes:** 66 simulados ok (atalho, debounce, ferramentas certas, busca
  só das dela com caminho, ferramenta antiga recusada, mudança pela conversa,
  Isabela não mexe na linha da Karina).
- Quem NÃO está liberado (equipe) segue com o Carinha antigo no modo só
  e-mail até a Karina liberar — aí todos passam pro novo.

---

## 2026-10-14 (2ª) — Carinha: abertura com Falar aqui / Ver na Dash, fila 1 a 1, revisor de texto, painel do dia

Pedidos da Karina às 12h07 (revisor revisar tudo, texto claro pra quem não
tem contexto; aprovou os 4 pontos às 12h15) e 12h15 (link mostra a lista do
dia com Principais/Outras; primeiro a contagem com Falar aqui / Ver na Dash;
uma por vez com Ver próxima).

- **Conferido antes:** as 7 tarefas do 1º "Ver agora" eram todas dela (3
  compartilhadas com Isabela/Roberto); contagem 7 = 7.
- **Worker (commit `8f67ad4`):** abertura "Você tem N tarefas hoje!" +
  reuniões com [Falar aqui] [Ver na Dash]; tarefas numa fila
  (`estado.fila`), uma por vez ("1/N · …", botão Ver próxima); **revisor de
  texto** (Haiku) depois do redator, reescrevendo pra quem não tem contexto
  e sem inventar; "👥 Com Fulana e Fulano" nas compartilhadas; "Próxima
  tarefa" → **"Criar tarefa nova"**; depois de resolver, [Ver próxima]
  [Criar tarefa nova]; link por tarefa saiu da mensagem; revisor de código
  confere a fila, a abertura (contagem + botões) e o formato de cada
  mensagem; estado gravado por partes (hora em hora/agenda não desfazem a
  fila).
- **Dash (`index.html`, PROJETOS):** `?dia=<ids>&org=wpf` abre o painel
  "Suas tarefas de hoje" com **Principais** (as que o Carinha trouxe) e
  **Outras** (demais abertas em nome de quem está logado); clicar leva à
  linha. Testado em navegador sem tela (desktop e celular), sem erros.
- **Supabase:** `pj_estado_<tel da Karina>` zerado pra testar de novo
  (`{"manhaPendente":"2026-10-14"}`).
- **Docs:** `worker/instrucoes/lembretes.md` (manhã e revisores).
- **Testes:** 58 simulados, todos ok.

---

## 2026-10-14 — Carinha lê a Projetos: manhã, revisor, botões e agenda (piloto: Karina)

Pedido da Karina às 11h38; respostas e "pode seguir" às 11h48.

- **Decisões dela:** (1) atraso: 4º dia e depois a cada 3 (7, 10, 13…);
  (2) fala no dia que vence, inclusive sábado/domingo, e pergunta uma vez se
  prazo em fim de semana é proposital (fora do Ladies Weekend); (3) estreia
  traz o que já estava no amarelo/atrasado, primeiro só pra ela; (4) só a
  ponta, a mãe só em deadline/atrasada, e a mensagem diz o que fazer de fato;
  (5) tarefas: manhã + urgente na hora; e-mails à parte conforme chegam;
  (6) janela de 24h: se a pessoa escreve, abre; fechada = template;
  (7) agenda: 🟡 em deadline; vencida sem "concluída" vira 🔴 e vem pra hoje.
- **Worker (`worker/whatsapp-bridge.js`, bloco "PROJETOS + AGENDA",
  commit `fd57678`):**
  - lê a seção `projetos`; 5 gatilhos; pergunta de fim de semana;
  - manhã: abertura com contagem + reuniões do dia (Google Agenda da
    pessoa), uma mensagem por tarefa com 3 botões e link `?pj=`; a IA (Haiku)
    só reescreve "o que fazer" (texto guardado; sem IA vai o nome da linha);
  - **revisor** em código antes de enviar (contagem, gatilho, dono, status,
    texto, botões); se barrar, tarefas não saem e a Karina é avisada;
  - e-mail: só o que ainda está não lido no Gmail; sem o teto de 3/dia;
  - durante o dia: tarefa nova vencendo hoje/amanhã ou atrasada vai na hora;
  - botões Finalizar · Começar · Mudar prazo (Amanhã / Em 3 dias / Próx.
    segunda ou data escrita) · Próxima tarefa (cria logo depois) · Sim,
    proposital — tudo com "sim", Histórico da linha e auditoria;
  - agenda pelo **Google Tasks** (escopo opcional `tasks`, pedido na
    conexão): cria/atualiza/conclui/remove na rodada dos :35; concluir lá =
    Finalizado na Projetos;
  - só pra quem está em `projetos_liberados`; o resto segue no modo só
    e-mail, sem mudança.
- **`worker/wrangler.toml`:** cron das 9h25 todo dia (`25 12 * * *`); fim de
  semana só vale pra quem está na Projetos.
- **Dash (`index.html`, bloco PROJETOS):** link direto `?pj=<id>&org=wpf`
  abre a Projetos com a linha aberta e destacada (limpa filtro se esconder).
  Não ganhou permissão no `CATALOGO_PERMISSOES`: não é função nova, só
  abre uma linha que a pessoa já vê.
- **Supabase:** `wpf_agente_config` → `projetos_liberados` =
  `{"emails":["karina@worldpokerfederation.org"]}` e
  `pj_estado_<tel da Karina>` = `{"manhaPendente":"2026-10-14"}` (pra testar
  hoje com "Ver agora").
- **Docs:** `worker/instrucoes/lembretes.md` reescrito (regras de 14/10 no
  lugar das de 09/10); LEIA-PRIMEIRO; seção "Atualização 14/10" no doc BAIER.
- **Testes:** 53 simulados (Supabase/Meta/Google/IA): gatilhos, estreia,
  fim de semana, revisor barrando "diz 3, mostra 2", contagem errada e
  tarefa finalizada, janela fechada + Ver agora, cada botão até gravar,
  urgentes, agenda (criar, mover pro Fim, 🔴, concluir nos dois sentidos,
  apagada, trocou de dono), IA fora do ar. Deploy do Worker ok.

---

## 2026-10-13 (4ª) — Carinha liberado pra todos, só com avisos de e-mail

Pedido e OK da Karina às 19h14 ("pode liberar o carinha").

- **Regras (Karina):** (1) só e-mail relevante — spam/propaganda não; (2)
  cada um só do próprio e-mail, NADA dos outros; (3) NINGUÉM recebe nada de
  Tasks até segunda ordem. Agenda e o resto: amanhã.
- **Worker (commit `f6e7e65`):** modo **só e-mail** (`somenteEmail`,
  `ehAvisoEmail`), ligado por padrão; chave `avisos_somente_email`
  `{"ligado": true}` em `wpf_agente_config` (`false` volta o antigo). Na
  rodada proativa: não detecta Tasks nem Slack, sem check-in 9h25, sem
  "nada em aberto", sem resgate; só manda aviso `email|…` (máx. 3/dia; janela
  fechada → template às 9h25, só se houver e-mail). "Ver agora", e-mail
  urgente e conversa também só trazem e-mail; a conversa não traz
  "Novidades" da Tasks por conta própria. Vale pra todos, inclusive a Karina
  (reunião e Slack dela também param de vir sozinhos). Avisos de outro tipo
  já guardados (Isabela 10, Karina 13) ficam guardados, não são enviados.
- **Supabase:** `proativo = true` pra Isabela, Leonardo e Roberto (volta da
  pausa de 07/10).
- **Google conectado:** Karina, Isabela, Leonardo. Roberto ainda não.
- **Testes:** 27 (os 25 do Google + 2 do modo só e-mail: Isa recebe só o
  e-mail dela, nada de Tasks/check-in, Karina não recebe reunião).

---

## 2026-10-13 (3ª) — Projetos: nomes sem parênteses/"Nome: detalhe", Reels, Posts por país, Holidays

Pedidos da Karina às 18h18 e 18h23; respostas às 18h23 (Lifas = Roberto;
sem "DMC"; Coletar números só renomear; Holidays = Mulher, Natal, Ano Novo,
Ano Novo Lunar) e 18h32 (Buscar candidato → não iniciado; "pode gravar").

- **Backup antes:** `bkp_projetos_2026-10-13_antes_parenteses` (rev. 8399).
  SQL em `sql/2026-10-13_projetos_sem_parenteses.sql` (com a volta).
  1ª tentativa barrada pela trava (Karina editou às 18h28); aplicado sobre a
  versão atual às 18h34 (rev. 8400). Rascunho `tmp_projetos_2026-10-13`
  ficou no banco (apagar exige confirmação; ver Prox Passos).
- **Parênteses → sublinhas:** Coletar documentos › Estatuto · Registro e
  Coletar informações pro site › Links · Fotos · Board (71 de cada, 50
  Federações); Aplicar mudanças estruturais › URLs · Redirecionamentos;
  Organizar drive › Texto editorial · Material visual; Conferir as
  participações › Seguiu o perfil da WPF · Marcou uma amiga; Pokernews ›
  Global · BR; Relembrar de ler as instruções › 1ª vez · 2ª vez.
- **"Nome: detalhe" → grupo:** Asia Nations Cup › Infos · Promoção; PANAM
  Nations Cup › Definir o plano de ação; SEO › Estruturação · Produção;
  Adwords › Budget · Campanha · CPC; Publicar as páginas das federações
  novas › Armenia (Coletar infos · Colocar no ar) · Sweden · Mongolia.
- **Pessoas → Responsáveis:** "Aprovar… (Karina, Lifas e Isa)" (7 linhas) →
  Karina, Roberto, Isabela; Cobertura do stop → Rafael; Receber portfólio de
  imagens/vídeos → Andressa.
- **Renomes:** Sorteio Mundial; Consolidar o relatório do LW 2026 (sem
  "cópia"); Passar o contato de mídia (14); Receber o details submission
  preenchido (14); Coletar todos os números; Preparar o press release;
  Liechenstein → Liechtenstein.
- **Reels colaborativos:** Reels 1 word to define LW e Reels Faltam 2 dias,
  cada um com Pedir os vídeos aos hosts › Enviar os vídeos pra Nina ›
  Produzir o Reels › Aprovar o Reels › Postar (status de antes copiado).
- **Mudou de lugar:** PPT Ladies Weekend saiu de Comunicação Clara com
  Membros → Realizar Ladies Weekend 2026 › Fechamento.
- **Novo:** Calendário de Social › Posts Individuais dos Países (depois do
  Sorteio Mundial): 14 países × Coletar agendas e atrações › Coletar mídia ›
  Criar copy do post › Aplicar template/criar post › Definir legenda ›
  Postar. UK, Brazil e Bulgaria finalizados.
- **Holidays:** Definir as datas dos Holidays › Natal (25/12/2026), Ano Novo
  (01/01/2027), Ano Novo Lunar (06/02/2027), Dia Internacional da Mulher
  (08/03/2027), com a data no Fim.
- **Status:** 20 países da 50 Federações que só tinham "Buscar e contatar
  candidato" em andamento → país e passo Não iniciado (UK, bloqueado, ficou).
- **Conferido:** 1246 → 1725 linhas, nenhum id antigo sumiu, nenhum id
  repetido; único parêntese que sobrou: "Vídeo do Bill (CBTH e H2)".
- **REGRA nova** em `worker/instrucoes/organizacao-projetos.md` ("nome
  limpo, sempre") + LEIA-PRIMEIRO.

---

## 2026-10-13 (2ª) — Projetos: "+" antes da setinha nas linhas com algo dentro

Pedido da Karina em 13/10 (12h29); "posta então" às 18h09 (sem escolher entre
sempre visível / ao passar o mouse → foi a sugestão: ao passar o mouse).

- Linha com algo dentro: `+ ▸`. O "+" (cinza discreto, igual ao da linha
  vazia) aparece ao passar o mouse na linha; clique cria um item novo no fim,
  abre a linha e põe o cursor no nome (`novoFilho`). A setinha segue
  abrindo/fechando.
- Linha vazia: só o "+" fixo (como antes). Último nível: nada.
- Duas casinhas fixas em toda linha: o "+" fica sempre na mesma coluna e os
  nomes seguem alinhados. O hover vale só pra própria linha (não acende os
  "+" das linhas de dentro).
- **Onde:** `index.html`, `CELULAS.nome`, ação `novo-filho` em `aoClicar`,
  CSS `.pj-seta-abrir.is-mais-hover`.
- **Testes:** navegador sem tela com dados de exemplo: + só na linha com o
  mouse; clique cria a etapa e foca o nome; sem erros.
- **Por quê:** antes, linha com sublinhas não tinha como criar mais uma pelo
  nome (o + sumia com a setinha).

---

## 2026-10-13 — Google liberado pra equipe (Carinha deles segue pausado)

- **O que mudou:** `wpf_agente_config` chave `google_liberados` =
  `{"todos": true}` (SQL pelo conector, aprovado pela Karina às 14h36).
  Isabela, Leonardo e Roberto já podem conectar pelo google.html.
  `proativo` deles continua `false` (Carinha pausado, como decidido).
- **Onde:** Supabase.
- **Por quê:** Karina vai mandar o link pra equipe já; religar o Carinha só
  no fim. Karina conectou o Google dela em 13/10 (11h47).

---

## 2026-10-12 — Google de cada pessoa (Gmail, Agenda, Drive) no Carinha

- **O que mudou:**
  - **Google Cloud (Karina, superadmin):** projeto "Carinha" na organização
    worldpokerfederation.org, Gmail/Calendar/Drive API ativas, tela de
    consentimento **Interna**, cliente OAuth Web "Carinha Worker" (retorno
    `…workers.dev/google/retorno`), segredos `GOOGLE_CLIENT_ID` e
    `GOOGLE_CLIENT_SECRET` no Cloudflare, app marcado como **Confiável** no
    Admin Console (organização inteira). Delegação em todo o domínio NÃO usada.
  - **Supabase (`sql/2026-10-12_google_conexoes.sql`):** tabela
    `wpf_agente_google` (email, refresh_token, escopos, gmail_ultimo, ativo;
    RLS sem política = só o robô) + coluna `dono` em `wpf_agente_emails`
    (29 linhas antigas = karina@).
  - **Worker:** rotas `/google/conectar`, `/google/retorno` (só conta
    @worldpokerfederation.org cadastrada em `wpf_agente_pessoas`; senão revoga),
    `/google/status` e `/google/desconectar` (com login da Dash). Cron novo
    `35 * * * *`: lê e-mails novos de cada conexão (histórico do Gmail, em
    lote) e faz a mesma triagem; parados sem resposta 1x/dia útil às 9h35.
    Ferramentas do Carinha pra quem conectou: `buscar_emails`, `propor_email`
    (sai da conta dela com a assinatura do Gmail), `buscar_agenda`,
    `propor_evento` (fuso SP, convite, Meet), `buscar_drive`, `ler_arquivo`,
    `propor_salvar_anexo` (Carinha sugere pastas, a pessoa escolhe). Tudo que
    mexe espera o "sim" (marcado antes de executar: sim repetido não reenvia);
    ação só roda na conta de quem pediu. "desconectar google" no WhatsApp.
    Script antigo do Gmail (`/gmail`) continua até a Karina conectar; depois é
    ignorado. Conserto: os "parados sem resposta" do script nunca chegavam
    (mesmo id do e-mail já visto); no caminho novo o id é `sr:<thread>`.
  - **Dash (`index.html`):** ícone "Meu Google" na barra lateral (bolinha
    verde = conectado), janelinha conectar/desconectar; aparece só pra quem o
    Worker diz que está liberado. Permissão nova `google` no
    `CATALOGO_PERMISSOES` (grupo "Conta").
  - **`google.html`:** página separada pra mandar no WhatsApp, com o botão
    "Conectar com Google".
- **REGRA nova (Karina, 12/10):** cada um recebe avisos SÓ dos próprios
  e-mails e agenda (substitui "e-mail só pra Karina", 21/09). Piloto: só admin
  conecta; liberar = `wpf_agente_config` chave `google_liberados`
  `{"todos": true}` (ou `{"emails": [...]}`).
- **Verificação:** 25 testes com Google/Supabase/Meta/Claude simulados
  (conexão, recusa fora do domínio, piloto, regra por dono, parados, envio,
  evento, anexo, conversa ponta a ponta, desconectar, cron). Deploy do Worker
  e do Pages com sucesso (commit `7df7643`).
- **Por quê:** Karina quer que cada pessoa da Dash ligue o próprio Google e
  receba no WhatsApp o que importa do e-mail/agenda, com o Carinha agindo
  (e-mail, evento, anexo) só com o sim.

---

## 2026-10-09 (23ª) — Projetos: bandeirinha automática em nome que é só um país

Pedido da Karina às 16:34, aprovado às 16:35.

- **O que mudou (só código, nenhum dado):** toda linha cujo nome é **só um
  país** — com ou sem @, em inglês ou português (nomes do `Intl.DisplayNames`)
  ou apelido (USA, EUA, UK, Brasil, The Philippines, Macao/Macau, Dominican
  Rep.…) — aparece com a bandeira na frente. Nome que já começa com bandeira
  (entrega das federações) não duplica. Basque Country → imagem da ikurriña.
  Nomes com mais texto ("Enviar o vídeo…", "Europa") não ganham.
- **Onde:** `index.html`, bloco "PROJETOS": `normPais`, `isoDoPais`
  (`mapaPaises`), `bandeiraHtml`, `bandeiraDoNome`, `htmlNomeComMencoes`.
- **Testes:** 13 nomes (Brazil, Uruguay, USA, UK, The Philippines, Hong Kong,
  🇦🇷 @Argentina sem duplicar, Basque Country com imagem, United States of
  America, Japão; "Enviar o vídeo", "Europa", "Grupo novo 4" sem bandeira);
  sem erros.

---

## 2026-10-09 (22ª) — Ladies Weekend 2026 reorganizado por país

Pedido da Karina às 16:23; respostas às 16:28 (uma etapa só de Stops;
material do evento vem de cada stop; ordem das etapas definida por ela).

- **Backup antes:** `bkp_projetos_2026-10-09_antes_lw_por_pais` (rev. 7892).
- **Etapas (nesta ordem):**
  1. **Preparativos** (nova, ✓): Criar o formulário › Criar a apresentação
     inicial › Definir as datas do evento.
  2. **Stops** (`pj-v4-0035`): os **14 países** (`pj-cl-pp-xx`), cada um com
     o mesmo processo, montado com as linhas que estavam espalhadas (mantendo
     status e Histórico): Fechar o stop › Coletar as infos › Receber o
     formulário preenchido › Passar o contato de mídia › Alinhar o
     compartilhamento › Compartilhar o sorteio › Enviar o vídeo da host pros
     Reels (só quem participou, com o nome da host) › Enviar o material do
     evento (fotos da abertura › vídeos de ação › campeã) › Coletar os
     resultados (nº de jogadoras › campeã › fotos). Específicos dentro do
     país: Brazil (Fechar o stop no H2, Vídeo do Bill, Adesivos, Cobertura),
     Bulgaria (Página e arte do insta), Liechtenstein (Confirmar se vai
     acontecer), UK (Kerryjane). No fim, os stops que não aconteceram
     (cancelados, Belgium incluída).
  3. **Calendário de Social** (`pj-cl-lw-124`): Pré-evento, Sorteio (sem a
     lista por país), Reels (sem a coleta por país), Durante o evento (cada
     post: Enviar pra Nina › Aprovar › Postar), Pós-evento.
  4. **Alinhamento de Mídia (DMCs)** (`pj-v4-0036`): Preparar material pros
     stops + passos do grupo (sem o pedido por país).
  5. **Divulgação nas Mídias** (`pj-v4-0056`).
  6. **Fechamento** (`pj-cl-lw-210`): relatório, agradecimento, Wrap Up.
- Saíram as listas antigas e as etapas Captação de hosts / Alinhamentos
  Brasil (tudo foi pra dentro dos países). "Fechar o stop no H2 (…)" →
  "Fechar o stop no H2" (regra dos parênteses).
- **Onde:** Supabase `projetos` (bloco SQL com funções temporárias da sessão,
  `pg_temp`). Revisão → 7894.

---

## 2026-10-09 (21ª) — Grupos femininos com storyline; LW: resultados sem parênteses

Pedido da Karina às 16:02, respostas às 16:11 e "pode gravar tudo" às 16:14.

- **Chegar a 10 grupos femininos no Comitê** (`pj-v4-0075`): prazo
  01/11/2026 → 31/08/2027. Etapas: **Mapeamento** (`pj-mig-0243`, nov/2026:
  Pesquisar por região — 5 regiões — › Consolidar a lista de candidatos) e
  **Grupos** (`pj-cl-gf-002`) com 10 unidades e o processo dela em todas:
  Mapear o grupo › Entrar em contato › Apresentar a WPF › Receber os
  documentos de registro da associação (Karina) › Mandar o certificado ›
  Pegar as informações pro site › Enviar pro Lifas › Subir a página
  (Isabela). FLP&Co FR, Liga Feminina BR e Ladies Royale BR com 1–3 feitos
  (estavam "finalizado", voltaram pra Em andamento — faltam docs,
  certificado e site); "Grupo novo 4" a "10" (`pj-cl-gf-g04..g10`) a renomear
  com @ no mapeamento. Dificuldade por passo. Saíram Prospectar/Negociar/
  Fechar (genéricas). Afiliação no Comitê = grupo certificado pela WPF.
- **LW 2026:** "Coletar os resultados de cada stop (nº de jogadoras, campeã,
  fotos)" → sem parênteses; cada um dos 14 países ganhou 3 itens: Coletar o
  nº de jogadoras › Coletar a campeã › Coletar as fotos.
- **Regra nova** em `organizacao-projetos.md`: nada de lista entre parênteses.
- **Onde:** Supabase `projetos` (bloco SQL por id). Revisão → 7883.

---

## 2026-10-09 (20ª) — Ladies Weekend 2026: correções (Japan, Belgium, listas, adesivos)

Respostas da Karina às 15:58.

- **Japan aconteceu; Belgium cancelou e nunca entra:** Japan volta pra
  "Fechar os stops" (finalizado) e é reativado em Coletar infos (finalizado)
  e Garantir que stops compartilhem (não iniciado); entra em Garantir
  recebimento e Pedir contato de mídia (finalizado) e Coletar resultados (não
  iniciado). Belgium sai de todas as listas e fica só em "Stops que não
  aconteceram", como **cancelado**. Reels: ficam como estão (foi só com alguns).
- **Listas completas e finalizadas:** Coletar infos + Philippines e Brazil;
  Alinhar compartilhamento + USA, Japan e Brazil.
- **Adesivos reorganizados** (ela pediu pra reorganizar o que não funciona):
  Receber proposta ✓ › Enviar pra aprovação ✓ › **Aprovar (em andamento)** ›
  OK pro fornecedor e Pagamento voltam pra não iniciado (vêm depois da
  aprovação).
- **Lista de e-mails de mídias:** PokerLife, Focus Gaming News e PokerBrasil
  finalizados.
- **Regra:** `organizacao-projetos.md` — o agente pode reescrever/reorganizar
  (nome, ordem, status fora de ordem) pra história funcionar.
- **Onde:** Supabase `projetos`, via bloco SQL que acha cada linha pelo id
  (25 operações); Histórico em cada mudança. Revisão → 7841.

---

## 2026-10-09 (19ª) — Ladies Weekend 2026: storyline completo (7 etapas)

Pedido da Karina em 09/10 (15:27–15:37), com as respostas dela.

- **Backup antes:** seção `bkp_projetos_2026-10-09_antes_storyline_lw`
  (cópia inteira da `projetos`, revisão 7839).
- **Dados (Supabase, entrega `pj-v4-0057`, via SQL montando a árvore a partir
  de uma tabela; ids novos `pj-cl-lw-NNN`; ids antigos mantidos com o
  Histórico, nome/status trocados registrados):**
  1. **Captação de hosts:** Japan sai de "Fechar os stops" e vai pra "não
     aconteceram"; Belgium entra nos fechados (lista online de 14 stops,
     So Much Poker — decisão dela).
  2. **Stops fechados → Informações dos stops:** Coletar infos (Japan
     cancelado) + Details submission quebrada: Criar formulário › Enviar ›
     Garantir recebimento (14 stops) › Cobrar › Conferir (tudo finalizado).
  3. **Alinhamentos Brasil (nova):** Stop H2 (8 passos) · Vídeo do Bill
     (Pedir ✓ › Receber › Revisar › Enviar pra Nina › Confirmar postagem) ·
     Adesivos (Criar artes ✓ › Enviar pra Isa ✓ › Enviar ao fornecedor ✓ ›
     Receber proposta › Enviar pra aprovação › Aprovar › OK pro fornecedor ›
     Pagamento › Receber) · Cobertura (Rafael) com os 8 de "Cobertura Brasil"
     + briefing, acesso no H2, cobertura, material, envio pra Nina.
  4. **Fluxo de mídia e cobertura → Fluxo de mídia:** Bulgaria agrupada;
     Preparar material quebrado; **Grupo dos DMC**: Pedir contato a cada stop
     (14, o "USA: confirmar contato" virou o item dos EUA) › Material de
     instruções › Criar grupo › Adicionar › Compartilhar (✓) › Relembrar 1ª
     (13/10) e 2ª (15/10).
  5. **Calendário de postagens (nova, junta as 5 etapas):** Pré-evento
     (cada semana: Criar › Aprovar › Postar ✓) · Sorteio Mundial (Garantir
     que stops compartilhem + Belgium/USA, Japan cancelado › Conferir
     participações › Realizar › Notificar ganhadoras › Stop escolhido ›
     Pagar 2 buy-ins do ME › Garantir inscrição › Anunciar) · Reels (+ Pedir
     vídeos ✓ e Aprovar) · Durante o evento (Post 1/2/3: Pedir material ›
     Receber › Enviar pra Nina › Aprovar (Karina, Lifas e Isa) › Postar) ·
     Pós-evento (cada post quebrado).
  6. Divulgação nas mídias: sem mudança.
  7. **Fechamento do evento (nova):** Coletar resultados de cada stop (14) ›
     Consolidar relatório › Agradecer hosts › Números pro Wrap Up.
  - Removidas as 4 linhas sem nome (autorizado). Revisão → 7840.
- **Regra:** seção "Storyline" em `worker/instrucoes/organizacao-projetos.md`
  (sequência real de passos; perguntar quando não dá pra ver; "se tem de um,
  tem de todos"; mesmo começo = grupo).
- Pontos que a revisão final achou (foram pra Karina decidir, ver Prox Passos).

---

## 2026-10-09 (18ª) — Projetos: setinha só quando tem algo dentro; vazia mostra "+"

Pedido da Karina em 09/10 (15:19), aprovado às 15:20.

- Linha com algo dentro: setinha ▸/▾ (abre/fecha), como antes.
- Linha vazia: no lugar da setinha, um **+** cinza claro, discreto; clicar
  cria o 1º item dentro (mesmo comportamento de antes). Último nível: nada.
- **Onde:** `index.html`, `CELULAS.nome` (seta) e CSS `.pj-seta-abrir.is-mais`.
- **Testes:** cheia ▸, vazia +, clique no + cria e vira ▾; sem erros.

---

## 2026-10-09 (17ª) — Projetos: coluna Dificuldade; prioridade e dificuldade na entrega 14; regras de lembrete

Pedido da Karina em 09/10 (15:09), aprovado às 15:11 ("manda bala").

- **Coluna nova "Dificuldade"** (esforço: Alta/Média/Baixa), **oculta por
  padrão** — inclusive pra quem já tinha a lista de colunas salva (uma vez
  só, chave `wpf_projetos_ocultas_dific`); aparece pelo ⋯. Campo
  `dificuldade`; vai pro Histórico. Mesmas cores da Prioridade.
  **Onde:** `index.html` — `normalizar`, `COLUNAS` (`dific`), `ocultas`,
  `ICONE_COL`, `CELULAS.dific`, `ROTULO_CAMPO`, `valorLegivel`.
- **Dados (Supabase, entrega 14, via SQL):** prioridade e dificuldade em
  todos os países e passos, pelo CRM:
  Abertura → Alta/Média · Negociação → Alta/Alta · Lead → Média/Alta ·
  Membro → Baixa/Baixa. Passos: dificuldade pelo tipo (Buscar e contatar
  Alta · Apresentar Média · Abrir a federação Alta · Coletar documentos
  Média · Verificar, Coletar infos, Criar e Postar página Baixa) e prioridade
  herdada do país. Histórico em cada linha. 71 países (a Karina tirou China
  e Kazakhstan e renomeou "@Fed Basque Country" antes) e 568 passos.
  Revisão → 7816.
- **Regras do Carinha** em `worker/instrucoes/lembretes.md` (aviso no
  LEIA-PRIMEIRO): quando lembrar por Dificuldade/período, rotatividade (máx.
  5 itens/dia por pessoa, por nota de prioridade + prazo + tempo sem
  aparecer), sem dono/sem data → Karina, ritual manhã/19h. **Ainda não
  ligado** (aguarda liberação; decisões no Prox Passos).
- **Testes:** coluna oculta por padrão (com e sem lista salva), aparece ao
  mostrar, troca grava e vai pro Histórico; sem erros.

---

## 2026-10-09 (16ª) — Correção: bandeira basca enorme

Karina, 09/10 15:01: a bandeira do Basque Country aparecia ENORME.
- **Causa:** o CSS `.pj-band-img` (tamanho da imagem) estava junto do CSS da ↗
  e foi apagado sem querer quando a ↗ saiu (11ª/15ª).
- **Correção:** CSS de volta e tamanho também direto na imagem (1,25em ×
  0,72em, do tamanho das outras bandeiras), pra não depender do CSS.
- **Onde:** `index.html` — `IMG_EUSKADI` e `.pj-band-img`.
- **Teste:** ao lado de 🇦🇷 e 🇹🇼, mesmo tamanho; sem erros.

---

## 2026-10-09 (15ª) — Projetos: ↗ sai, entra o chip de contagem finalizados/total

Pedido da Karina em 09/10 (14:56), ajustado e aprovado às 14:57 ("em tudo
que tenha sub item tem o chip, é uma contagem").

- **O que mudou:** a ↗ e o pop-up dela saíram. Depois do nome, em **toda
  linha que tem algo dentro** (entrega, etapa, tarefa, subtarefa), um chip
  discreto cinza "**feitos/total**" — conta **tudo abaixo** da linha, em todos
  os níveis, sem os cancelados. Fica verde quando está tudo finalizado.
  Ex. entrega 14: 388/662 (41 países + 347 passos de 5 + 73 + 584).
- **Onde:** `index.html`, bloco "PROJETOS": `contagemDentro`, `chipContagem`
  (no lugar de `setaCriterio`/`abrirPopCriterio`, removidas), clique
  `crit-comp` removido; CSS `.pj-contagem` (no lugar do da ↗).
  `organizacao-projetos.md`: frase da ↗ trocada pela do chip.
- **Testes:** contagens conferidas à mão (8/22, 7/15, 4/4 verde, 0/4, 2/4,
  1/5, 0/3, 1/5, 1/1 verde); nenhuma ↗ sobrando; sem erros.

---

## 2026-10-09 (14ª) — Projetos: Próxima ação só com ações de fato (+N quando há várias)

Pedido da Karina em 09/10 (14:51: "próxima ação diz Macao… tem que ser
tarefas de fato, ações, e não organizacional"), aprovado às 14:53.

- **Regra nova:** ação = linha **sem nada dentro**, não finalizada/cancelada,
  em qualquer nível. Linha com filhos (entrega, continente, país) nunca é
  ação. Folha cujo nome é só citação/bandeira ("🇦🇷 @Argentina" sem passos)
  é unidade, não ação; se a linha só tiver isso → **"Falta detalhar"**.
- **Várias ao mesmo tempo:** cada grupo de ações (os passos de um país, as
  tarefas de uma etapa) dá a sua 1ª pendente. A célula mostra a 1ª (com "…")
  e um selo **"+N"**; clicar abre a lista de todas, cada uma levando até a
  linha. Quando a unidade é citação (o país) — ou o nome se repete — o
  rótulo leva a unidade: "Buscar e contatar candidato · 🇦🇱 Albania".
- Vale também na tarefa com subtarefas (ex.: o país mostra o próximo passo).
  "Tudo feito" quando não sobra nada.
- **Onde:** `index.html`, bloco "PROJETOS": `soCitacao`, `proximasAcoes`
  (no lugar de `proximaTarefa` na célula; a função antiga ficou sem uso),
  célula `proximaAcao`; CSS "09/10 (14:51)" (`.pj-prox-mais`,
  `.pj-prox-lista`, `.pj-prox-falta`).
- **Testes:** entrega com países (1ª + "+2" e lista com país), continente,
  país finalizado ("Tudo feito"), país com passo pendente, entrega só com
  "@País" ("Falta detalhar"), entrega com etapas/tarefas simples ("+1"),
  clique na lista leva à linha; sem erros.

---

## 2026-10-09 (13ª) — Projetos: cores do status por prazo (azul / amarelo / vermelho)

Pedido da Karina em 09/10 (14:49), aprovado na hora ("três dias, manda bala").

- **Em andamento** passa a ser **azul** (antes amarelo).
- **Prazo próximo = amarelo:** Não iniciado ou Em andamento com Fim entre
  hoje e daqui a **3 dias** (inclusive). Dica ao passar o mouse: "Prazo
  próximo (Fim dd/mm/aaaa)".
- **Atrasado = vermelho** (como antes): Não iniciado ou Em andamento com Fim
  já passado.
- Sem Fim, Não iniciado fica cinza e Em andamento azul. Falta detalhar,
  Bloqueado, Finalizado e Cancelado não mudaram.
- **Onde:** `index.html`, bloco "PROJETOS" (`DIAS_PROXIMO`, `somaDias`,
  `proximaDoPrazo`, `classeStatus`, célula `status`); CSS "09/10 (Karina,
  14:49)" (`.pj-status.is-andamento` azul, `.pj-status.is-proximo`).
- **Testes:** 11 casos (sem prazo, longe, hoje, +2, +3, +4, atrasado,
  finalizado/bloqueado com prazo próximo), todos certos; sem erros.

---

## 2026-10-09 (12ª) — Bandeiras aparecem no Windows; bandeira basca como imagem

Pedido da Karina em 09/10 (14:40: "ficaram iniciais"), aprovado às 14:42.

- **O que mudou:** o Windows não desenha bandeira em emoji (mostra as duas
  letras). A Dash agora carrega a fonte *Twemoji Country Flags* (só os
  caracteres de bandeira, `unicode-range: U+1F1E6-1F1FF`; ~78 KB, jsdelivr,
  pacote `country-flag-emoji-polyfill@0.1`) e põe ela primeiro no `body`.
  Vale pra qualquer bandeira em emoji em toda a Dash; o resto do texto não muda.
- **Basque Country:** não existe emoji da ikurriña. A sequência gravada
  (🏴 + tags es-pv) vira uma imagem SVG pequena da bandeira basca na hora de
  mostrar o nome (e na Próxima ação). Os dados não mudaram.
- **Onde:** `index.html` — `@font-face` + `font-family` do `body` (topo do
  CSS); bloco "PROJETOS": `SEQ_EUSKADI`, `IMG_EUSKADI`, `comBandeiras`,
  `htmlNomeComMencoes` (mostra a imagem mesmo sem citação reconhecida),
  célula `proximaAcao`; CSS `.pj-band-img`.
- **Testes (navegador sem fonte de emoji, como o Windows):** 🇦🇷 e 🇹🇼
  desenhadas pela fonte; bandeira basca como imagem; sem erros.
- Obs.: não havia nenhum jeito anterior de bandeira na Dash (procurado no
  código e no Changelog).

---

## 2026-10-09 (11ª) — Projetos: ↗ vira pop-up pequeno só com os números

Pedido da Karina em 09/10 (14:11), aprovado às 14:13.

- **O que mudou:** o pop-up da ↗ agora é pequeno e branco e mostra só:
  "**X de N** (%) / tarefas finalizadas · M na lista" (quando o nome começa
  com número) e "A de B itens finalizados (%)". Ex. entrega 14: 41 de 50 ·
  73 na lista · 346/347 de 584.
- **Saiu** (da 10ª): tópicos do critério, marcas ✓/◐/✗, "Confirmado por",
  aviso "Falta detalhar", ↗ laranja, lista por etapa, travadas e próxima ação.
  Campo `criterioCheck` removido do `normalizar` (nada tinha sido gravado
  além de testes). A ideia ficou no Prox Passos ("Critério × tarefas").
- **Regra:** `organizacao-projetos.md` — a seção virou "Critério de
  conclusão" (agente confere e propõe tarefas, sem ligação na Dash).
- **Onde:** `index.html` — `setaCriterio`, `abrirPopCriterio` (reescrita),
  `normalizar`, CSS "↗ andamento".
- **Testes:** pop-up branco (216px) com as 2 linhas; seta só com critério;
  fecha ao clicar fora; sem erros.

---

## 2026-10-09 (10ª) — Projetos: membros finalizados, bandeiras, ↗ Critério × andamento

Pedidos da Karina em 09/10 (13:59 e 14:04), aprovados às 14:01 e 14:05.

- **Dados (Supabase, `projetos`, entrega 14 `pj-cl-f14`, via SQL):**
  - As **41 tarefas de países Membro** (CRM) → Finalizado, **com os 8 passos**
    (328 passos). "Finalizado em" vazio. Histórico "Status: … → Finalizado
    (país Membro no CRM)". Revisão → 7701.
  - **Bandeira em emoji** antes do nome das 73 tarefas ("🇦🇷 @Argentina").
    Basque Country tratado igual aos outros: bandeira por sequência de
    subdivisão (ES-PV) — a maioria dos aparelhos mostra 🏴 preta, porque não
    existe emoji oficial do País Basco. Histórico "Nome: … → …". Revisão → 7705.
- **↗ Critério × andamento (código):** setinha depois do nome em toda linha
  com critério. Pop-up: à esquerda, cada tópico do critério com marca
  ✓ atingido / ◐ parcial / ✗ não e "Confirmado por" (liga etapas/tarefas/
  subtarefas de dentro da linha, com o andamento de cada uma); tópico sem
  ligação = "⚠ Falta detalhar" e a ↗ fica laranja. À direita, calculado:
  "X de N" quando o nome começa com número (conta as tarefas finalizadas da
  entrega), barra de progresso, andamento por etapa, travadas e próxima ação.
  Tudo vai pro Histórico. Campo novo `criterioCheck` (por texto do tópico).
- **Regra pros agentes:** seção "Critério × andamento" em
  `worker/instrucoes/organizacao-projetos.md` (apontar tópicos sem tarefa e
  pedir pra preencher). **Carinha:** ainda não lê a Projetos → Prox Passos.
- **Onde:** `index.html` — `normalizar` (`criterioCheck`), `CELULAS.nome`
  (`setaCriterio`), `aoClicar` (`crit-comp`), funções `topicosCriterio`,
  `topicosSemConfirmacao`, `descendentes`, `textoProg`, `abrirPopCriterio`;
  CSS "↗ critério × andamento". Sem permissão nova (faz parte da Projetos).
- **Testes (navegador sem rede, dados de teste):** seta só em linha com
  critério; aviso 3/3 → 0 ao ligar; "2 de 50"; progresso 17/24; etapas;
  marca salva; desligar volta o aviso; Histórico; sem erros.

---

## 2026-10-09 (9ª) — Projetos: entrega 14 "50 Federações Membros" + modelo de organização das entregas

Pedido da Karina em 09/10 (13:42), aprovado às 13:45 (73 países; status pelo
CRM como sugerido; Américas juntas; Federações + Governança).

- **Modelo novo (regra pros agentes):** `worker/instrucoes/organizacao-projetos.md`
  — Entrega (meta com número) › Etapa (agrupamento) › Tarefa ("@unidade",
  pelo menos N) › Subtarefas (processo padrão igual em todas). Aviso no
  `LEIA-PRIMEIRO.md`; nota no topo do `detalhador.md` (na Projetos a unidade
  pode ser o nome sozinho). O push em `worker/` republica o Worker (código igual).
- **Dados (Supabase, seção `projetos`, via SQL com trava — só gravava com 13
  entregas e sem `pj-cl-f14`):** entrega 14 **"50 Federações Membros"**
  (`pj-cl-f14`), Frente Federações, Objetivo Governança, critério em 3
  tópicos, status Em andamento. Etapas (continentes) Europa 35, Ásia 15,
  Américas 14, África 7, Oceania 2 (`pj-cl-f14-c1..c5`); 73 tarefas "@País"
  (todos os países com status no quadro *Membros - Federações*; Andorra, sem
  status, ficou fora), ids `pj-cl-f14-p01..p73`; 8 subtarefas por país =
  584 (`…-s1..s8`): Buscar e contatar candidato · Apresentar a WPF · Abrir a
  federação · Coletar documentos (estatuto e registro) · Verificar documentos ·
  Coletar informações pro site (links, fotos, board) · Criar página no site ·
  Postar página no site. Status pelo CRM: Membro 1–3 finalizados; Abertura
  1–2 finalizados, 3 andamento; Negociação 1 finalizado, 2 andamento; Lead 1
  andamento; resto Não iniciado. "Finalizado em" vazio (data real desconhecida).
  Histórico "Criou a …" (autor "Claude (a pedido da Karina)"). Revisão → 7690.
- **Conferido:** 14 entregas; 584 subtarefas; Brazil (Membro) e UK
  (Negociação) com os status certos; entrega 13 intacta (41 em "Membros").

---

## 2026-10-09 (8ª) — Projetos: critério em tópicos, sem legenda de níveis, 6 níveis

Pedido da Karina em 09/10 (13:19), aprovado por ela às 13:22.

- **Critério de conclusão em tópicos (só na edição):** ao clicar e escrever,
  Enter abre um tópico novo ("• ", ou "- " se a linha já usa traço; a 1ª
  linha ganha o marcador junto). Enter num tópico vazio tira o marcador;
  Shift+Enter quebra a linha sem tópico. **Fechado, o critério continua
  EXATAMENTE como antes** (uma linha, "…"); o resto aparece ao clicar.
- **Legenda Entrega/Etapa/Tarefa** (chips embaixo do logo) saiu.
- **6 níveis** (antes 4): Entrega › Etapa › Tarefa › Subtarefa › Subtarefa ›
  Subtarefa — o 5º e o 6º também se chamam "Subtarefa" (decisão dela).
  Recuo de 12px e degrau da barrinha de 5px a mais a cada nível, em azuis
  cada vez mais claros; seta/criar até o 6º. Arrastar, Duplicar, Histórico,
  bloqueios e citações valem nos níveis novos. Nenhum dado mudou.
- **Onde:** `index.html` — `NIVEIS`/`NOME_NIVEL` (níveis `subtarefa2`,
  `subtarefa3`; a linha recebe também `is-subtarefa`), título da seta
  ("Criar a 1ª …"), `linhaHtml`, CSS "09/10 (7ª)" dos níveis 5 e 6, HTML
  `.pj-legenda` removido, keydown novo do `.pj-crit-txt` (tópicos).
  Sem permissão nova no `CATALOGO_PERMISSOES` (nenhuma função nova).
- **Testes (navegador sem rede, dados de teste):** 6 níveis com recuos 20→80px,
  7º nível não é criado, sem legenda, tópicos com "•" e com "-", tópico vazio
  sai, Shift+Enter, critério fechado igual, gravação no `projetos`; sem erros.

---

## 2026-10-09 (7ª) — Projetos: 41 países-membros como tarefas em "Membros" (entrega 13)

Pedido da Karina em 09/10 (13:06), aprovado por ela às 13:08 ("cita, não só
o nome"; "mexe na entrega 13 apenas").

- **O que mudou (só dados, nenhum código):** dentro da entrega
  **"50 Federações Membros 2"** › etapa **"Membros"** entraram **41 tarefas**,
  uma por país com status **Membro** no CRM (quadro *Membros - Federações*,
  seção `members2`), em ordem alfabética: @Argentina … @Zambia.
- Nome com citação (`@País`), pra virar link azul e ganhar a tag de lugar
  sozinha ao abrir a Dash. Status *Não iniciado*; sem responsável, prazo ou
  prioridade. Ids `pj-cl-mbr-01` a `pj-cl-mbr-41`; Histórico "Criou a
  tarefa" (autor "Claude (a pedido da Karina)").
- **Não mexido:** a etapa "Membros" em si, o resto da entrega 13, a entrega
  12 ("@Taiwan", deixada como está a pedido dela), as demais entregas e o CRM.
- **Onde:** Supabase, seção `projetos` (`data[12].subtasks[0].subtasks`), via
  SQL com trava (só gravava se a etapa ainda estivesse vazia). Revisão
  7676 → 7677. Conferido: 13 entregas, 41 tarefas, 1ª @Argentina, última @Zambia.
- **Por quê:** acompanhar cada federação-membro dentro da meta das 50.

---

## 2026-10-09 (6ª) — Projetos: bloqueios automáticos (Depende de) + 26 dependências cadastradas

Pedido da Karina em 09/10 (09:54–09:56), aprovado por ela ("manda bala").
Decisão dela: "aguardando é uma trava" — esperar outra tarefa conta como bloqueio.

- **Campo "Depende de"** na tarefa/subtarefa (no pop-up da coluna
  Bloqueios; lista as tarefas da mesma entrega, por etapa). Campo novo
  `dependeDe` (id da tarefa).
- **Travas automáticas na coluna Bloqueios:** tarefa que depende de outra
  não finalizada/cancelada mostra 🔒 laranja ("Travada, esperando: X");
  se a outra está Bloqueada (ou com bloqueio escrito, ou travada por
  bloqueio — em cadeia), 🔒 vermelho ("Travada por bloqueio: X"). Status
  não muda sozinho. Quando a de antes termina, a trava some.
- **Entrega e etapa** mostram "🔒 N" = tarefas de dentro bloqueadas ou
  travadas; o pop-up lista cada uma com link pra ir até ela. Bloqueio
  escrito à mão continua ("Escritos à mão").
- **Dados (nuvem, via SQL, depois do código publicado):** 26 dependências
  cadastradas — Canada (Fechar a nova associação ← Canada: contato com
  MSPT, confirmado por ela), adesivos do Brasil, vídeo do Bill, pagamento
  Rafael, sorteio, Reels, Promover na Ásia, Asia Nations Cup, 3 posts
  durante o evento, PPT, e-mail de fim de ano, Holidays. Conferido: 26
  linhas com `dependeDe` (de 414 linhas; as 194 subtarefas da checklist
  já estavam salvas na nuvem).
- **Onde:** `index.html`, bloco "PROJETOS" (`normalizar` → `dependeDe`,
  `travaDe`, `travadasDentro`, `opcoesDependencia`, célula `bloq`,
  `abrirPopBloqueios`), CSS "travas automáticas"; seção `projetos` no Supabase.
- **Testes:** 161 da guia + 25 de linhas + 9 de filtros + 8 de fumaça, todos ok.

---

## 2026-10-09 (5ª) — Projetos: cantos arredondados, letra mais escura, recuo por nível

Pedido da Karina em 09/10 (09:48), aprovado por ela ("pode").

- **Planilha arredondada:** caixa com cantos de 12px; barrinhas de cor de
  cada linha com a ponta direita arredondada.
- **Letra um pouco mais escura:** etapa #45433e, tarefa #62605a,
  subtarefa #7b7972 (entrega segue quase preta).
- **Recuo leve a cada nível (12px):** entrega 0, etapa +12, tarefa +24,
  subtarefa +36 — desfaz a decisão de 08/10 (etapa alinhada com a entrega).
- **Legenda:** saiu o chip "Subtarefa" (ficam Entrega, Etapa, Tarefa).
- **Onde:** `index.html`, CSS "09/10 (5ª)" e legenda da Projetos.
- **Testes:** 153 da guia + 25 de linhas + 9 de filtros + 8 de fumaça, todos ok.

---

## 2026-10-09 (4ª) — Projetos: Checklist vira Subtarefa, barras numa cor só, Próxima ação numa linha

Pedidos da Karina em 09/10 (09:38), aprovados por ela ("manda bala").

- **Subtarefa (4º nível) no lugar da Checklist:** a tarefa ganhou setinha
  (cria/abre subtarefas); Enter na subtarefa cria a próxima. A subtarefa
  fica mais à frente (nome recuado), barra de 20px azul bem claro, legenda
  "Subtarefa". Saíram o menu do + (Checklist/Formulário) e o ícone ☑ do
  nome — o + volta quando o Formulário existir.
- **Conversão das checklists:** as 31 tarefas com checklist (194 itens)
  viram subtarefas ao abrir a Dash: mesmo texto, item marcado = Finalizado,
  não marcado = Não iniciado, responsável = o da tarefa. Ids fixos
  (`<id da tarefa>-ck<n>`) e marca `checklistMigrado`, pra não duplicar nem
  repetir; a lista antiga fica guardada em `checklist` (não aparece). Testei
  no retrato dos dados: 194 subtarefas, 121 finalizadas, 0 ids repetidos.
  A conversão vai pra nuvem junto com a próxima edição na Projetos (até lá,
  cada abertura refaz igual).
- **Barras:** cada degrau todo na cor do próprio nível (etapa 10px azul
  médio, tarefa 15px azul claro, subtarefa 20px) — corrigindo a 3ª
  versão, que pintava as cores dos níveis de cima.
- **Próxima ação:** numa linha com "…"; clicar expande (nome inteiro,
  responsável e "ir pra tarefa →"); clicar fora recolhe. Continua
  apontando pra tarefa (subtarefa não conta).
- **Onde:** `index.html`, bloco "PROJETOS" (`NIVEIS`/`ULTIMO_NIVEL`,
  `normalizar`, `projetosBridge.apply`, célula `nome` e `proximaAcao`,
  `proximaTarefa`, ação `prox-abrir`), CSS "09/10 (4ª)", legenda.
- **Testes:** 152 da guia + 25 de linhas + 9 de filtros + 8 de fumaça, todos ok.

---

## 2026-10-09 (3ª) — Projetos: Próxima ação automática, barras sem buraco, sem coluna Checklist, citação azul com cartão, rolagem do topo suave

Pedidos da Karina em 09/10 (09:10), aprovados por ela ("pode").

- **Próxima ação automática:** deixou de ser campo de escrever. Na entrega
  e na etapa mostra a 1ª tarefa ainda não finalizada/cancelada (na ordem da
  planilha; se a etapa não tem tarefas, ela mesma conta) + o responsável;
  clicar abre o caminho e leva até a linha (pisca em amarelo). Na tarefa:
  "—". Antes conferi na nuvem: 0 de 220 linhas tinham texto ali (nada perdido).
- **Barras sem espaço em branco:** na etapa o trecho antes da barra dela
  vem na cor da entrega; na tarefa, entrega + etapa + tarefa (degraus contínuos).
- **Coluna Checklist saiu.** A checklist fica no + e no ícone ☑ ao lado do
  nome. No menu do +, Checklist ganhou emoji (✅), igual ao 📝 do Formulário.
- **Citação azul:** fora da edição o nome mostra a citação sem o @, em azul
  (link). Clicar na pessoa/org abre cartão (cargo, org, e-mail, telefone,
  site, rede social, países, pessoas da org) + "Linhas da Projetos que
  citam"; clicar no país abre tudo ligado a ele (federações, empresas,
  pessoas, linhas que citam). Clicar no resto do nome volta pra edição,
  onde o @ aparece (decisão padrão: ela não escolheu entre as opções).
- **Barra de rolagem de cima** fina e clarinha.
- **Onde:** `index.html`, bloco "PROJETOS" (`COLUNAS` sem `checklist`,
  célula `proximaAcao`, `proximaTarefa`, `irParaLinha`, `partesMencao`,
  `htmlNomeComMencoes`, `nomeSemArroba`, `abrirPopMencao`, `.pj-nome-ver`),
  CSS "09/10 (3ª)".
- **Testes:** 147 da guia + 25 de linhas + 9 de filtros + 8 de fumaça, todos ok.

---

## 2026-10-09 (2ª) — Projetos: citação com @ no lugar da coluna Tags, cores, barras, rolagem no topo, larguras ajustáveis, Enter cria linha, menu do +

Pedidos da Karina em 09/10, publicados com o OK dela ("dps disso publica tudo").

- **Citação com @ (substitui a coluna Tags):** a coluna **Tags saiu**. No
  nome da linha, digitar **@** abre a lista (equipe, contatos, federações,
  empresas/mídias, países); ↑/↓ e Enter/Tab ou clique escolhem e escrevem
  "@Nome " — e a tag é marcada. Apagar o @ do nome tira a tag (as outras
  tags da linha ficam). Linha com "@Nome" no nome (ex.: criada pelo
  Carinha) ganha a tag sozinha ao abrir a Dash (só acrescenta). Histórico
  registra "Citou @X" / "Tirou a citação @X". Os dados continuam em
  `tags` (nada foi apagado); as tags antigas que não estão citadas no nome
  seguem gravadas, só não aparecem mais numa coluna.
- **Cores do status:** Falta detalhar e Bloqueado voltaram pro **laranja**;
  só Atrasado fica vermelho.
- **Barras de nível mais grossas (5px) e em escada:** entrega começa na
  borda, etapa onde a da entrega termina, tarefa onde a da etapa termina.
- **Barra de rolagem também no topo** da planilha (sincronizada com a de baixo).
- **Larguras ajustáveis:** arrastar a borda direita do cabeçalho; duplo
  clique volta ao padrão; salvo por navegador (`wpf_projetos_larguras`).
- **Fundo bege da página de volta**; só a planilha fica branca.
- **Setinha:** em linha sem filhos cria a 1ª etapa/tarefa. **Enter** no
  nome cria a próxima linha logo abaixo, no mesmo nível (Shift+Enter quebra linha).
- **Botão +** ao lado do nome abre menu: **Checklist** (abre a checklist
  da linha) e **Formulário** ("em breve"). Linha com checklist mostra ☑ ao
  lado do nome; a bolinha de atualizações já está pronta pra quando o
  formulário existir.
- **Carinha/agentes:** `worker/instrucoes/detalhador.md` ganhou a regra
  1a (citar com @ no nome, nome igual ao do cadastro) e a tabela de
  campos/regra 5 passaram a falar de citação em vez de tag.
- **Onde:** `index.html`, bloco "PROJETOS" (`COLUNAS` sem `tags`,
  `candidatosMencao`/`mencoesDe`/`sincronizarMencoes`/
  `mencoesParaTagsEmTudo`/`checarMencao`/`escolherMencao`, `#pj-mencao`,
  `aoMudar`, `render`, Enter no nome, `abrirMenuAnexo`, `larguraCol`,
  `sincronizarRolagemTopo`), CSS "09/10"; `worker/instrucoes/detalhador.md`.
- **Testes:** 135 da guia + 25 de linhas + 9 de filtros + 8 de fumaça, todos ok.

---

## 2026-10-09 — Projetos: colunas novas, Tags numa coluna, Responsável numa linha, Critério numa linha, filtro de Prioridade

Pedido da Karina (combinado em 08/10), publicado com o OK dela.

- **Colunas:** saíram **Progresso** e **Ação atual** (campo `acaoAtual`
  deixou de existir; antes conferi: 0 de 219 linhas tinham texto ali).
  **Pessoas, Orgs e Países** viraram uma coluna só, **Tags** ("👤 2 🏢 3
  📍 1", só o que tem; clicar abre o painel com abas Pessoas / Orgs /
  Países). **Objetivo, Frente e Prioridade** nascem ocultas.
- **Botão ⋯** no fim do cabeçalho: lista de colunas pra mostrar/ocultar
  qualquer uma (menos Nome), salva por navegador (`wpf_projetos_ocultas`).
- **Filtro de Prioridade** no topo, ao lado de Frente (Todas / Alta / Média
  / Baixa / Sem prioridade); a entrega aparece se ela ou algo dentro dela
  tiver a prioridade.
- **Responsável numa linha:** 1º nome + "+N" (todos no mouse); clicar abre
  a lista pra pôr e tirar.
- **Critério de conclusão numa linha** com "…"; clicar abre inteiro pra
  ler/editar e recolhe ao sair.
- **Larguras enxutas:** Nome 360, Critério 220, Status 128, Prazo 128,
  Finalizado 118, Forma 84, Responsável 150, Bloqueios/Checklist/Histórico
  100, Tags 120.
- **Onde:** `index.html`, bloco "PROJETOS" (`COLUNAS`, `ocultas`/
  `visiveis`, `abrirPopColunas`, `tagsCelulaTodas`, abas do painel de tags,
  `abrirPopResp`, `prioFiltro`/`temPrio`, célula `criterio`), CSS "09/10".
- **Testes:** 130 da guia + 25 de linhas + 9 de filtros + 8 de fumaça.

## 2026-10-08 (11ª) — Projetos reorganizada: cada entrega é uma meta (11 entregas); tela branca; balão no Histórico

Pedido da Karina, com o OK dela ("faz isso").

- **Dados (seção `projetos`):** a versão de 39 entregas (10ª) foi trocada por
  **11 entregas, 45 etapas e 163 tarefas**, sempre com as três camadas
  (Entrega › Etapa › Tarefa). O que tinha mais um nível embaixo da tarefa
  virou checklist; mesma ação em vários países continua sendo uma tarefa
  com checklist de países.
  1. **Chegar a 50 federações-membro** — etapas: Fechar 11 novas federações
     (tarefas "Fechar a federação da Angola como membro", Reino Unido, EUA,
     Mongólia; os passos em checklist), Fechar 7 federações em abertura,
     Substituir 6 federações, 33 federações-membro já certificadas.
  2. **Evento Ladies Weekend 2026 com 20 paradas** — no modelo do LW 2027:
     Captação de hosts, Stops fechados (o que falta do Brasil fica como
     tarefa com prazo), Fluxo de mídia e cobertura, Calendário de postagens
     (pré, Sorteio, Reels, durante, pós) e Divulgação nas mídias de poker.
     Fases do modelo sem registro em 2026 ficaram de fora.
  3. **Wrap Up de 2026 pros parceiros** (nova; Institucional) — PPT Ladies
     Weekend, E-mail de fim de ano, Programar e-mails de Holidays, com 3
     tarefas cada (sem responsável e sem prazo ainda).
  4. Chegar a 10 grupos femininos no Comitê · 5. Promover WPF+TDA em 4
     continentes (+ firmar a parceria) · 6. Promover 2 Nations Cups ·
     7. Organizar o 1º Campeonato Mundial · 8. Chegar a 23.260 acessos no
     site (SEO, Adwords, atualizar o site) · 9. Chegar a 16 mil seguidores no
     IG · 10. Chegar a 185 menções (uma etapa por mídia) · 11. Organizar a
     dash com as 4 áreas.
  - Gravado em partes na tabela temporária, conferido por md5 (bate com a
    prévia). Antes de trocar, conferi que ninguém tinha mexido na versão 10ª.
- **Tela toda branca** na Projetos (não só o painel):
  `body:has(#projetos-view:not(.hidden))`. **Histórico** com balão de fala
  (SVG `BALAO`) no lugar do 🕘, na célula e no cabeçalho. CSS "08/10 (12ª)".
- **Por quê:** a Karina quer a gestão sucinta e fácil de seguir: poucas
  entregas grandes (as metas), com as três camadas sempre.

## 2026-10-08 (10ª) — Projetos recebe as tarefas da Tasks; filtro por objetivo

Pedido da Karina, gravado e publicado com o OK dela.

- **Dados (Supabase, seção `projetos`):** a guia Projetos foi preenchida
  com o conteúdo da Tasks (`tasks2`), lido e convertido. A Tasks **não foi
  alterada**. A linha de teste vazia foi apagada (pedido dela). Ficaram
  **39 entregas, 127 etapas e 82 tarefas**.
  - Objetivo › Meta › Projeto › Entregável › Tarefa virou Entrega › Etapa ›
    Tarefa. As regiões (AFRICA, Stops Americas…) não viraram nível, e o que
    passava de 3 níveis virou checklist.
  - **Mesma ação em vários países = uma ação com checklist de países**:
    Abrir federações observer (7 países), Substituir federações (6),
    Federações-membro já certificadas (33), Stops do LW 2026 (13 + 8 que
    não aconteceram), Páginas de federação. Ação de um país só vira etapa
    "País: ação". O prazo da etapa vai do primeiro ao último país.
  - Grupos femininos: uma entrega com as etapas Mapear grupos › Prospectar
    › Negociar a afiliação › Fechar novos membros.
  - Meta da Tasks foi pro **Critério** ("… · Meta: 50 feds-membros"). Objetivo
    e Frente vieram da Tasks. País da linha → tag Países.
  - Status: Late/Deadline/In Progress → Em andamento (o vermelho vem pela
    data); On Hold → Bloqueado; Done → Finalizado; Cancelled → Cancelado.
    A Tasks não guarda a data de finalização, então Finalizado fica vazio.
  - Correções pedidas: Germany 02/11 → 13/11; "Federação certificada" das
    substituições não veio; Leonardo Martins → Leonardo Cavarge; o modelo
    de LW sem datas (2º objetivo "Aumentar autoridade da marca") ignorado.
  - Cada entrega tem no Histórico de onde veio na Tasks.
  - Como foi gravado: em partes numa tabela temporária
    (`public._mig_projetos`, com RLS), conferidas por md5, e juntadas na
    seção `projetos`. O md5 final bate com a prévia.
- **Filtro por objetivo (`index.html`):** clicar em Autoridade, Alcance ou
  Governança mostra só as entregas dele; clicar de novo mostra todas (Enter
  também funciona). Junta com o filtro de Frente; as barras continuam
  contando pela Frente. **Onde:** bloco "PROJETOS" (`porFrente`,
  `objFiltro`, `filtradas`, `clicarObjetivo`), CSS "08/10 (11ª)".
- **Por quê:** a Karina quer a gestão no modelo novo, com as tarefas que já
  existiam, e ver por objetivo.

## 2026-10-08 (9ª) — Projetos: níveis em azul, nomes em tons de cinza, cores de status, arrastar linhas, Duplicar

Pedido da Karina, publicado com o OK dela.

- **Níveis em degradê de azul** (barrinha das linhas e chips da legenda),
  no lugar do roxo da 8ª: entrega `#1f3b64` (escuro), etapa `#4a78b5`
  (médio), tarefa `#a9c3e4` na barrinha, com o chip `#dbe7f5` (claro).
- **Texto do Nome em tons de cinza:** entrega `#1f1e1b` (quase preto,
  negrito), etapa `#55534d` (médio), tarefa `#858379` (claro), todos
  legíveis.
- **Cores de status:** Em andamento em amarelo. Atrasado (Em andamento ou
  Não iniciado com o Fim já passado), Bloqueado e Falta detalhar em
  vermelho. Os outros status não mudaram.
- **Arrastar linhas** pela alça ⠿, que aparece antes do nome ao passar o
  mouse. A linha vai pra junto de outra do mesmo nível (antes ou depois)
  ou pra dentro de uma linha do nível de cima: uma tarefa pode ir pra uma
  etapa de outra entrega, e uma etapa pra outra entrega. Níveis errados
  não aceitam a linha. A mudança de lugar fica no Histórico da linha e das
  duas de cima (de onde saiu e pra onde foi).
- **Botão direito → Duplicar:** a cópia leva tudo (etapas e tarefas de
  dentro, checklist, bloqueios) com ids novos, entra logo embaixo da
  original com "(cópia)" no nome, e o Histórico dela começa do zero
  ("Duplicou de …").
- **Onde:** `index.html`, bloco JS "PROJETOS" (`CELULAS.nome` com
  `.pj-alca`, `moverLinha`, `alvoDrop`, `duplicarLinha`, menu `#pj-menu`),
  CSS "08/10 (8ª→10ª)" e "08/10 (9ª)".
- **Por quê:** a Karina quer os níveis fáceis de distinguir, poder
  reorganizar as linhas e duplicar linhas.

## 2026-10-08 (8ª) — Projetos: planilha estilo Notion (Entrega › Etapa › Tarefa numa árvore só), Checklist, Histórico, visual limpo, logo

Pedido da Karina, publicado com o OK dela. Substitui o layout da 7ª
(planilha dentro da planilha), que ela não aprovou. Uma versão
intermediária com uma janela pop-up para as Etapas também foi rejeitada e
**nunca foi publicada**.

- **Uma tabela só, estilo Notion:** entregas, etapas e tarefas aparecem
  na mesma planilha, com todas as colunas em todos os níveis. A setinha
  ▸/▾ abre as etapas da entrega e as tarefas da etapa (o estado fica
  guardado no navegador). O "+" ao lado do nome cria uma etapa ou uma
  tarefa. **Sem recuo:** todos os nomes começam alinhados.
- **Barrinha fina de cor** no começo de cada linha, em **degradê de
  roxo**: entrega `#4b1fa8` (escuro), etapa `#8b5cf6` (médio), tarefa
  `#c4b0fb` (claro). Os chips Entrega / Etapa / Tarefa ficam **só na
  legenda do topo**, nas mesmas cores, e não aparecem nas linhas.
- **Coluna Checklist:** mostra "☑ feitos/total" ou "+". Clicar abre a
  lista: marcar, editar, × para tirar, Enter adiciona.
- **Coluna Histórico:** mostra "🕘 N" ou "+". Toda edição fica registrada
  sozinha (quem, o quê, quando), por exemplo "Prioridade: — → Alta",
  status, prazo, responsáveis, bloqueios, tags, checklist, criar e apagar
  (apagar fica registrado na linha de cima). Também dá para registrar à
  mão o que foi pedido, por qual canal (WhatsApp, e-mail, telefone,
  reunião…) e quem pediu. Guarda no máximo 300 registros por linha.
- **Frente e Objetivo:** escolhidos na entrega; etapas e tarefas mostram
  o valor herdado em cinza.
- **Visual limpo:** sem grade vertical, pills suaves, e os "+" vazios só
  aparecem ao passar o mouse na linha. Fundo branco na aba, e o logo da
  WPF no lugar do título "Projetos" (igual em Tasks).
- **Onde:** `index.html`, bloco JS "PROJETOS" (`COLUNAS`, `CELULAS`,
  `render` em árvore, `registrar`/`registrarCampo`, `abrirPopChecklist`,
  `abrirPopHistorico`; saíram `planilhaEtapas`/`listaTarefas`), HTML
  `#projetos-view` (`.pj-logo`, `.pj-legenda`), CSS "08/10 (5ª)" a "(8ª)".
  Dados: `checklist[]` e `historico[]` em cada linha (seção `projetos`).
- **Por quê:** a Karina quer o modelo clássico de planilha do Notion,
  elegante e limpo, com os três níveis conectados.

## 2026-10-08 (7ª) — Projetos: etapas numa planilha dentro da entrega, tarefas em lista; Prazo, Forma, Bloqueios

Pedido da Karina, publicado com o OK dela.

- **Planilha dentro da planilha:** a setinha da entrega abre, logo
  embaixo, um cartão arredondado com a **planilha das etapas** (cabeçalho
  próprio, mesmas colunas na mesma ordem, sem Frente/Objetivo, "+ Etapa");
  ele fica do tamanho da área visível e não rola junto com a de cima
  (`ajustarSubs`). A setinha da etapa abre a **lista de tarefas** (Status,
  Prazo, Finalizado, Forma, Responsável, "+ Tarefa"). O "+" que aparecia
  ao passar o mouse na linha saiu.
- **Prazo num selo só** (`01/12 → 15/12`; "até"/"desde" quando falta uma
  data; ano só se não for o atual). Clicar abre Início e Fim (pop-up).
- **Forma** depois de Finalizado: Finalizado depois do Fim = Atrasado; até
  o Fim = Em dia (igual ao piloto).
- **Bloqueios em lista:** a célula mostra o número (⚠ N, laranja); clicar
  abre a lista (Enter adiciona, × tira; cada um guarda a data em que
  entrou). Texto antigo virou o 1º bloqueio (`bloqueios` = lista).
- **Ação atual** e **Próxima ação** separadas (`acaoAtual`,
  `proximaAcao`; o texto antigo foi pra Ação atual).
- **Pessoas, Orgs e Países** mostram só o número (nomes no mouse).
- **Nomes:** Prazo, Finalizado, Países. **Falta detalhar** na cor do
  Bloqueado.
- **Onde:** `index.html`, bloco JS "PROJETOS" (`normalizar`, `COLUNAS`,
  `CELULAS`, `planilhaEtapas`, `listaTarefas`, `abrirPopPrazo`,
  `abrirPopBloqueios`), CSS "08/10 (3ª)".
- **Verificação:** 113 testes (inclui planilha das etapas e lista de
  tarefas, colunas certas em cada uma, cartão parado ao rolar, Prazo e
  Forma em entrega e tarefa, Bloqueios em lista, contagem das tags,
  migração dos campos antigos) + 3 do arraste longe + fumaça.

---

## 2026-10-08 (6ª) — Projetos: Entrega › Etapa › Tarefa, Progresso, colunas arrastáveis

Pedido da Karina, publicado com o OK dela.

- **Três níveis:** Entrega (etapas em `entrega.subtasks`) › Etapa (tarefas
  em `etapa.subtasks`) › Tarefa (último nível). **Selo do nível antes do
  nome** (Entrega roxo, Etapa azul, Tarefa cinza). Setinha abre/fecha
  (lembrado no navegador: `wpf_projetos_abertas`); **+** ao passar o mouse
  cria etapa/tarefa embaixo (foco no nome). Etapa/tarefa nascem "Não
  iniciado". Frente e Objetivo são da entrega (etapas/tarefas mostram o
  dela, em cinza). Apagar leva o que está dentro (dois cliques).
- **Coluna Progresso** depois de Status: % das linhas da ponta embaixo que
  estão finalizadas (canceladas fora); sem nada embaixo = 0% ou 100%.
  Azul; verde em 100%.
- **"Nome da entrega" → "Nome".**
- **Colunas arrastáveis** pelo cabeçalho (alça ⋮⋮, linha roxa onde cai;
  a tabela rola sozinha perto da borda). Nome sempre 1ª, lixeira sempre no
  fim. Ordem salva **no navegador** (`wpf_projetos_colunas`). Colunas
  passaram a ser geradas pelo JS (`COLUNAS`, `CELULAS`, `ordemColunas`).
- **Barras por objetivo:** etapas e tarefas atrasadas também contam pra
  amarelo/vermelho.
- **Onde:** `index.html`, bloco JS "PROJETOS" (reorganizado), tabela
  `#pj-colgroup`/`#pj-cabeca`, CSS "08/10 (2ª)".
- **Verificação:** 104 testes (níveis, selos, +, foco, recuo, herança de
  frente/objetivo, progresso, cancelada fora, abrir/fechar, nuvem com a
  árvore, apagar com filhos, etapa vencida na barra, arrastar e F5) + 3 do
  arraste longe com rolagem + fumaça em todas as abas.

---

## 2026-10-08 (5ª) — Guia Projetos (Entregas); bug do cadastro do piloto

Pedido da Karina: guia nova **Projetos** com a planilha do 1º nível,
**Entregas** (depois vêm Etapas e Tarefas dentro de cada uma).

- **Onde:** botão no menu logo depois da Tasks (piloto), só pro login
  `karina` (`PILOTO_LOGINS`); permissão `projetos` no `CATALOGO_PERMISSOES`
  (grupo "Só da Karina"). Dados na nuvem, seção **`projetos`** (CBTH:
  `projetos__cbth`); começa vazia. Não lê nem grava Tasks, Tasks (piloto)
  nem CRM — as tags usam o cadastro do piloto por uma ponte nova
  (`window.tagsPilotoApi`, só leitura + criar cadastro; nunca semeia).
- **Colunas** (barra de rolagem horizontal, nome fixo à esquerda, fundo
  branco no estilo do piloto): Nome da entrega (380px) · Critério de
  conclusão · Status · Prazo (início → fim numa linha, datas pequenas) ·
  Finalizado em · Responsável · Prioridade · Ação atual/próxima ·
  Bloqueios · Frente · Objetivo · Pessoas · Orgs · País · lixeira.
- **Status:** Falta detalhar · Não iniciado · Em andamento (azul) ·
  Bloqueado (laranja) · Finalizado (verde) · Cancelado (riscado).
  **Em andamento ou Não iniciado com o Fim vencido = vermelho** (sem
  amarelo). Finalizado põe a data do dia em "Finalizado em" (corrigível);
  sair do Finalizado limpa. Entrega nova nasce "Falta detalhar".
- **Frente:** filtro no topo (entrega nova nasce na frente escolhida) +
  coluna pra trocar.
- **Barras por objetivo no topo** (Autoridade, Alcance, Governança):
  cheio = finalizadas/total (canceladas fora), seguem o filtro de Frente.
  Verde = nada atrasado; amarelo = 1–2 atrasadas há até 7 dias; vermelho =
  atraso > 7 dias ou 3+ atrasadas (`ATRASO_POUCO_DIAS`, `ATRASADAS_MUITAS`).
- **Tags em 3 colunas, cada uma com seu painel:** Pessoas (equipe +
  contatos; pessoa nova com tipo Contato/Serviços/Outro, org opcional e
  país opcional), Orgs (federações/associações + empresas + mídias; org
  nova com tipo Empresa/Federação/Mídia/Outro — Federação vai pra
  associações) e País. A ponte do piloto ganhou `criar(tipo, nome, lugar,
  extra)` com categoria, org e tipo.
- **Apagar** em dois cliques. **Sincronização:** `encolherPermitido` —
  seção em que a pessoa apagou de propósito passa uma vez pela trava
  "encolheu demais" (o envio que dá certo limpa a marca).
- **Bug do piloto corrigido (OK da Karina):** `tasksPilotoBridge.apply`
  nunca lia o cadastro da nuvem (o `data` era trocado antes) — só valia a
  cópia local; num navegador sem cópia, o painel de tags recriava o
  cadastro do CRM e gravava por cima. Agora lê do pacote original.
- **Onde:** `index.html` — CSS "PROJETOS (08/10)", `#projetos-view`,
  `#nav-projetos`, `NAV_VIEWS`, `presencaOnde`, `CLOUD_SECTIONS`,
  `secaoDaOrg`, `projetosBridge` (collect/apply), `encolheuDemais`,
  `tagsPilotoApi` (bloco do piloto), bloco JS "PROJETOS".
- **Verificação:** 76 testes no Chromium com Supabase simulado (menu e
  acesso, colunas, rolagem e nome fixo, criar/editar, cores de status,
  Finalizado em, responsáveis, prioridade, frente, objetivo, barras e
  cores, tags nas 3 colunas e cadastro novo, cadastro da nuvem sem cópia
  local, filtro de frente, outro PC e F5, apagar passando a trava,
  celular, CBTH separada, piloto intocado) + fumaça em todas as abas.

---

## 2026-10-08 (4ª) — LW 2027 com o nível Item; Detalhador: nunca pular nível; CRM: Andorra e Mongolia

- **LW 2027 na Tasks (piloto):** a árvore criada na 2ª entrada tinha pulado
  o nível Item (etapas direto na entrega). Agora é Demanda › Entrega ›
  **Item** › Etapa: 15 itens novos (ids `task-1791478334727NN`, com
  responsável, fim e critério), e as 24 etapas de antes foram pra dentro
  deles, sem mudar nome, data, responsável nem id. Nenhum item sem etapa.
  Entrega "Stops fechados" continua vazia (um item por stop, depois).
  Itens: Data do LW 2027 · Formatos do evento · Pacote de contrapartidas ·
  Prazo de envio das infos pelos stops · Estimativa de stops · Calendário
  planejado · Ppt da proposta · Lista de federações com eventos ·
  Calendário de postagens final · Páginas dos stops no site · Guia do
  fluxo de mídia · Fluxo alinhado com os stops · Lista de mídias e canais
  de poker · Press release do LW 2027 · Publicações nas mídias.
  Gravado pelo conector do Supabase (antes, conferido sem gravar: 8 / 15 /
  24, nenhuma etapa perdida).
- **Detalhador, regra 6** (`worker/instrucoes/detalhador.md`): "Nunca
  pular nível" — etapa sempre dentro de um Item; ação única vira Item +
  Etapa; preferir item com etapas. *Motivo:* pedido da Karina.
- **CRM (Membros - Federações):** Andorra sem status (não é membro);
  Mongolia de Negociação para **Membro**. Continua 41 membros.
- **Conector do Supabase grava, sim:** o cancelamento das 4 gravações da
  2ª entrada não chegou no banco (nada nos logs do Postgres, sem trigger);
  teste de UPDATE com 0 linhas e as gravações acima passaram. Causa
  provável: o pedido de aprovação expirou/fechou naquela sessão.
- **Os países a sondar** a Karina e a equipe colocam depois, na mão.

---

## 2026-10-08 (3ª) — Tasks (piloto): "Finalizado em" vira data de conclusão; Frente oculta com filtro no topo

- **"Finalizado em" = quando a linha foi CONCLUÍDA** (antes era tratado como
  prazo). Pedido da Karina: a coluna depende da finalização e a Forma
  checa se foi em dia ou com atraso.
  - O **prazo é o Fim** (`prazoDe` = `endDate`): é ele que marca Deadline/Late.
  - Linha vira **Done** → "Finalizado em" recebe a data de hoje (dá pra
    corrigir). Sai do Done → limpa. Linha aberta: campo vazio e travado.
  - Ao carregar, linha sem filhos que não está Done perde a data (limpa o
    que eu tinha preenchido no LW 2027; vai pra nuvem na próxima gravação).
  - Agrupador só tem "Finalizado em" quando **todos** os filhos (não
    cancelados) têm; vale a última data.
  - **Forma:** Finalizado em depois do Fim = Atrasado; até o Fim = Em dia.
- **Frente oculta:** a coluna sumiu da tabela; no canto de cima, à
  direita, um seletor **Frente** (Todas / cada frente / Sem frente) usa o
  mesmo filtro de antes (`filtros.area`). Largura da Frente foi pra Tags.
- **Instrução do Detalhador:** "Finalizado em" nunca é preenchido na
  criação; o Fim é o prazo.
- **Onde:** `index.html` (bloco do piloto: `prazoDe`, `statusEntrega`,
  `computeRollupDatas`, `ensureTaskDefaults`, handler de status, input
  `dataEntrega`, `sincronizarFrenteTopo`, `#tasksp-frente-topo`, CSS da
  grade); `worker/instrucoes/detalhador.md`.
- **Verificação:** 88 + 32 + 34 + 34 testes; sem texto cortado a 1500px.

---

## 2026-10-08 (2ª) — Detalhador fase 0: 1ª demanda real (LW 2027) criada na Tasks (piloto)

- Demanda **"Ladies Weekend 2027 — 20 stops"** (Karina · Comitê ·
  Autoridade · Alta) com 8 entregas e 24 etapas: Formato e data (até
  31/10/2026) → Planejamento do calendário de postagens (nov) → Apresentação
  (ppt, Karina, dez) → Captação de hosts (dez–abr) → Stops fechados (até
  31/05/2027; critério: formulário preenchido) → Calendário de postagens
  (jun) → Fluxo de mídia em tempo real (Roberto + Isabela, jun–ago) →
  Divulgação nas mídias de poker (Roberto + Isabela, mar–out/2027).
  Itens por federação e por stop entram depois (modelo no contexto das
  entregas "Captação de hosts" e "Stops fechados").
- **Nina** criada no cadastro do piloto como pessoa, sem país,
  `categoria: "Serviços"` (tag 👤 nas entregas de calendário e fluxo).
- **Como gravou:** o cadastro da Nina foi pelo conector do Supabase; a
  demanda **não** passou pelo conector (toda gravação em `tasksPiloto` foi
  cancelada, 4 vezes, mesmo pequenas e com a Karina aprovando). A Karina
  rodou o SQL pronto (`lw2027_tasks_piloto.sql`) no SQL Editor.
- **Erro meu, corrigido na 3ª entrada:** preenchi "Finalizado em" com o
  prazo de cada linha.

---

## 2026-10-08 — Detalhador (fase 0): instrução escrita e registrada no BAIER

Pedido da Karina: colocar no BAIER que a quebra de demandas ("tudo
picadinho") pode ser testada primeiro aqui com o Claude e depois o Carinha
faz igual: ela descreve a demanda, o Claude pergunta o que falta e monta
tudo na Tasks sozinho.

- **Instrução nova:** `worker/instrucoes/detalhador.md` — estrutura
  Demanda › Entrega › Item › Etapa (o que é cada nível, teste rápido,
  exemplo), regras do picadinho (etapa com verbo, uma pessoa, até ~2h;
  nome é o trabalho, o resto é tag; espera de terceiro = Aguardando),
  campos por nível, as 7 perguntas do doc do chefe, como perguntar (uma
  rodada, só o que falta, sem inventar), formato da proposta, gravação na
  Tasks (piloto) só com "sim", o que não pode e 3 exemplos. É a mesma que o
  Carinha vai usar na fase 3.
- **Doc BAIER** (claude.ai/code/artifact/0c3c2576-…): estrutura atualizada
  pra Demanda › Entrega › Item › Etapa (Entradas, Detalhador, fase 3);
  parágrafo novo "Fase 0 — Detalhador manual" na Ordem de construção;
  fase 3 diz que o Carinha assume o Detalhador com a mesma instrução.
- **LEIA-PRIMEIRO:** regra da fase 0 (seguir a instrução quando a Karina
  descrever uma demanda).
- **Obs.:** o push em `worker/` dispara o deploy automático do Worker do
  WhatsApp (mesmo código; só entrou um .md).

---

## 2026-10-07 (11ª) — Tasks (piloto): limpeza refeita, nomes de colunas, nada cortando

- **Limpeza das demandas refeita.** A 1ª limpeza (8ª entrada) apagou no
  navegador e marcou "feito" no cadastro, mas o envio pra nuvem foi
  **barrado pela trava "encolheu demais"** (`encolheuDemais`: lista que cai
  pra menos de 40% do tamanho não sobe e volta da nuvem). Resultado: as 13
  demandas voltaram. Agora (marca `2026-10-07-so-lw-2`): os IDs das
  demandas apagadas ficam em `cadastro.limpezaIds`; elas são tiradas de
  novo sempre que a lista chega (abrir a aba ou vir da nuvem) e o envio
  desta limpeza vai **forçado** (`scheduleCloudSave({ forcar: true })`),
  porque o encolher é de propósito. Demanda criada depois tem ID novo e
  não é afetada. Só fica "Chegar a 20 eventos Ladies Weekend 2026" e o que
  está dentro. A Tasks real não muda. *Roda quando a Karina abrir a aba.*
- **Nomes das colunas:** Início/Fim → **Período** (o filtro dele é pela
  data de início); Data entrega → **Finalizado em**; Status entrega →
  **Forma**. Só os nomes; o cálculo é o mesmo.
- **Prioridade Baixa em cinza** (Média amarela e Alta vermelha, iguais).
- **Nada cortando:** Finalizado em com letra menor; chips de Responsável
  menores e coluna um pouco mais larga (tirado de Tags/Frente); cabeçalho
  Prioridade com letra menor. Conferido a 1920, 1500 e 1400px sem texto
  cortado em Responsável, cabeçalho, Objetivo e Prioridade.
- **Onde:** `index.html`, só o bloco do piloto (`piloto_limpeza`,
  `apply` da ponte do piloto, cabeçalho, CSS das colunas).
- **Verificação:** 85 + 32 + 34 + 34 testes (inclui: demanda apagada que
  volta pela nuvem sai de novo, mesmo grande o bastante pra acionar a
  trava; demanda nova fica).

---

## 2026-10-07 (10ª) — Tasks (piloto): campos que faltavam do doc do chefe

Pedido da Karina: "faz tudo que falta" (comparação com os campos do doc
do chefe).

- **Prioridade:** coluna nova depois de Responsável: Alta (vermelho),
  Média (amarelo), Baixa (azul) ou "—". Vale pra qualquer linha. As
  larguras das colunas foram reajustadas pra caber sem apertar o nome.
- **Entrega (detalhes, clique no nome):** além do contexto, agora tem
  **resultado esperado**, **escopo** e **critério de conclusão**
  (opcionais; o critério obrigatório continua só no Item).
- **Etapa (detalhes):** **resultado esperado** no topo.
- **Aguardando:** além de quem destrava / desde / próximo retorno, agora
  tem **motivo** e **ação pra destravar**. Aparecem no mouse sobre o selo
  "aguarda".
- **Onde:** `index.html`, só o bloco do piloto (`prioridadeCellMarkup`,
  handler `.tasksp-prio-select`, `abrirContextoPainel`, selo do
  aguardando, cabeçalho, CSS `tasksp-col-prio`/`tasksp-prio-select` e
  grade das colunas). Campos novos na linha: `prioridade`, `resultado`,
  `escopo`, `criterio` (Entrega), `aguardando.motivo`, `aguardando.acao`.
- **Verificação:** 85 + 32 + 33 + 34 testes; cabeçalho e linhas com 12
  colunas; cabeçalho conferido em print a 1500px.

---

## 2026-10-07 (9ª) — Tasks (piloto): "+" mais claro e alinhado com a seta

- **O que mudou:** o "+" antes da setinha ficou mais claro (sem negrito,
  mesmo cinza da seta, mais suave; escurece no mouse) e alinhado com a
  seta (os dois numa caixinha de 16px, centralizados na mesma altura).
  *Motivo:* no print da Karina, o "+" estava escuro e desalinhado.
- **Onde:** `index.html`, só CSS do piloto (`.tasksp-add-nome`,
  `.tasksp-name-row .tasksp-toggle`).
- **Verificação:** centro do "+" e da seta na mesma altura (medido);
  79 + 32 + 33 + 34 testes.

---

## 2026-10-07 (8ª) — Tasks (piloto): Pessoas nas tags, só a demanda do LW, "+" no lugar do contexto

- **Tags › Pessoas:** o grupo Pessoas aparece sempre no painel de tags
  (antes sumia porque o cadastro do piloto tem 0 pessoas). Junta a
  **equipe** (Karina, Isabela, Leonardo, Roberto…, marcada "equipe") e os
  contatos, todos com o chip 👤. Sem grupo "Equipe" separado. Dá pra criar
  pessoa nova digitando o nome. Colar texto com o nome de alguém da equipe
  também vira tag. *Motivo:* pedido da Karina.
- **Limpeza das demandas (só piloto, só WPF, roda uma vez):** ficou só
  **"Chegar a 20 eventos Ladies Weekend 2026"** (Awareness, Captação,
  Formalização e alinhamento, Preparativos) com tudo dentro; as outras 12
  demandas saíram do piloto (inclusive "…**no** Ladies Weekend 2026", dos
  Stops). Marca `cadastro.limpeza = "2026-10-07-so-lw"`; se a demanda não
  for achada, não apaga nada. **A Tasks real não mudou** (as demandas
  continuam lá). *Motivo:* pedido da Karina.
- **"+" no lugar do contexto:** o botão de contexto saiu; o "+" (adicionar
  o nível de baixo) foi do fim da linha para antes da setinha. No fim da
  linha ficou só a lixeira. Os detalhes (contexto, critério, depende de,
  evidência, Aguardando, anexar formulário) agora **abrem clicando no
  nome** da linha; o foco fica no nome, Esc fecha. Ao mudar o status para
  Aguardando, os detalhes abrem sozinhos, como antes. *Motivo:* pedido da
  Karina (aprovado: detalhes pelo clique no nome).
- **Onde:** `index.html`, só o bloco do piloto (`limparDemandasWpf`,
  `opcoesDeTag`/`montarTagsPainel`/`chipTag`/`textoParaTags`, linha da
  tabela, `abrirContextoPainel(botao, opc)`, CSS `tasksp-add-nome`).
  Bloco da Tasks real idêntico ao anterior.
- **Verificação:** 79 + 32 + 33 + 34 testes.

---

## 2026-10-07 (7ª) — Tasks (piloto): coluna Status entrega

- **O que mudou:** coluna **Status entrega** logo depois de Data entrega,
  automática (não se edita): **Atrasado** quando o Fim é depois da Data
  de entrega; **Em dia** quando o Fim é até a Data de entrega; "—" quando
  falta uma das duas. Vale pra todas as linhas (nas de agrupamento, com o
  Fim e a Data de entrega calculados). No mouse, mostra as duas datas.
- **Onde:** `index.html`, bloco do piloto (`statusEntrega`,
  `statusEntregaMarkup`, cabeçalho e CSS `tasksp-stent`).
- **Verificação:** 75 + 31 + 27 + 34 testes.

---

## 2026-10-07 (6ª) — Tasks (piloto): Demanda › Entrega › Item › Etapa, colunas novas

Pedido da Karina (ajustes na Tasks piloto).

- **Níveis:** Demanda › Entrega › Item › Etapa. "Objetivo" deixa de ser
  linha e vira **coluna** (Autoridade, Alcance, Governança — a lista fixa
  que já existia em `objetivoLink`). Na 1ª abertura, cada objetivo antigo
  some e o que estava dentro sobe pra raiz com a coluna preenchida pelo
  nome dele (autoridade/alcance/governança); Meta vira **Demanda** (por
  dentro `rowType "meta"`). Demanda não exige mais número no nome.
- **Um card só** com a lista inteira (antes, um card por objetivo).
- **Colunas:** Nome · Status · **Início / Fim** (as duas na mesma coluna)
  · **Data entrega** (campo novo `dataEntrega`; sobe pra linha de cima como
  o Fim; é ela que marca **Deadline/Late** — sem ela vale o Fim) ·
  Responsável · **Frente** (era Área) · **Objetivo** (herda de cima) ·
  **Tags**. Arrastar e colar valem pras colunas novas; filtro por Frente e
  Objetivo.
- **Sem KPIs:** some o progresso da meta (pontuação/KPI automático).
- **Tags:** saem as pessoas da **equipe** (já estão em Responsável); ficam
  **Empresas**, entra **Associações** (🏛, cadastro próprio, com lugares),
  **Países/Estados** e **Pessoas** (contatos), nessa ordem. **Federações
  passam de empresa a associação** (no cadastro, nas tags e na
  reorganização da WPF).
- **Uma vez só:** marca `niveis = "2026-10-07-niveis"` no cadastro do
  piloto (por empresa; vale pra WPF e CBTH).
- **Verificação:** 72 (piloto) + 31 (tags) + 27 (reorganização) + 34
  (Gestão), todos passando. Tasks real intocada.
- **Publicação:** commit `264f333`; sha256 `fc677a35…`, igual ao testado.

---

## 2026-10-07 (5ª) — Guia Gestão: protótipo do modelo do doc do chefe

Pedido da Karina: "cria uma nova guia chamada Gestão e monta um gestor de
tarefas exatamente do jeito descrito naquele doc… quero ver como é".

- **O que é:** guia nova **Gestão** (ícone de prancheta), só pro login
  `karina`, **isolada**: dados só no navegador (`wpf_gestao_v1`), sem
  nuvem; não lê nem grava Tasks, CRM ou Carinha. Vem com o exemplo do doc
  (influenciadores A, B e C + uma demanda vaga) e um modelo de rotina.
  A IA/WhatsApp/Calendar do doc ainda não existem: aqui a pessoa faz na
  tela o que o assistente vai conduzir.
- **Entregas:** entrega principal (resultado, escopo, responsável,
  prioridade, prazo, critério de conclusão); o "assistente verifica" com
  as 7 perguntas do doc → "Precisa de detalhamento" / "Pronta para
  planejar" / "Concluída"; itens acompanhados com status próprio; etapas
  (ação, resultado esperado, responsável, depende de, status, prazo) com
  "próxima ação" e "esperando dependência"; Aguardando abre o bloqueio
  (motivo, quem precisa responder, desde, ação pra destravar, próximo
  retorno — vermelho quando vence); aplicar modelo de rotina.
- **Meu dia:** pessoa e dia; etapas executáveis (só de entregas prontas,
  dependências ok); aguardando terceiros à parte (não conta como horas);
  compromissos (simulam o Calendar); linha do tempo 8h–20h com expediente
  9h–19h, almoço 12h–13h e margem de 20%; bloco com resultado esperado,
  recusado se sobrepõe algo; "Confirmar plano" = versão original; ajuste
  depois disso pede motivo e vira nova versão; fechamento por bloco
  (concluído/parcial/não iniciado/bloqueado, resultado, referência,
  pendência), "verificado por evidência" só com link; "Fechar o dia"
  conclui ou bloqueia as etapas; o que não foi feito não passa sozinho.
- **Painel do gestor:** indicadores (em aberto, % claras, % com próxima
  ação, bloqueios, sem responsável/retorno, blocos de hoje), tabela das
  entregas com etapa atual e bloqueios, decisões necessárias, resumo de
  hoje planejado × realizado com os motivos dos ajustes.
- **Rotinas:** modelos editáveis; "Iniciar ocorrência" cria a entrega com
  um item por nome e as etapas encadeadas. "Recomeçar com o exemplo".
- **Onde:** `index.html` — HTML `#gestao-view`, `#nav-gestao`, CSS
  `gs-*`, bloco JS "GESTÃO" (IIFE, depois do piloto), `NAV_VIEWS`,
  `presencaOnde`, `CATALOGO_PERMISSOES` (`gestao`, fixo da Karina).
- **Verificação:** 34 testes (`teste_gestao.mjs`) com os casos de
  validação do doc (influenciadores, demanda vaga, agenda sem espaço,
  dependência externa, ajuste com motivo, relato × evidência, rotina) +
  66 + 29 + 26 das outras baterias; Tasks real e CRM intocados; nada vai
  pra nuvem; Isabela não vê; celular sem rolagem lateral.
- **Publicação:** commit `1bcdb69`; sha256 `c0c744a2…`, igual ao testado.

---

## 2026-10-07 (4ª) — Tasks (piloto): reorganização em lote com tags (só WPF)

Regras aprovadas pela Karina ("sim"; regiões ficam; apagar só no piloto;
"primeiro só da WPF, CBTH depois").

- **O que faz:** na 1ª abertura do piloto da WPF depois desta versão, as
  linhas que eram país, federação ou empresa ganham nome de trabalho e
  tags: Stops › país → "Stop do Ladies Weekend" 📍; Em Abertura / Em
  negociação / Substituições / Membros › região → "Abrir / Fechar /
  Substituir federação" e "Manter federação-membro" 📍 + 🏢 "Fed <país>"
  (empresa criada no cadastro, tipo Federação, ligada ao país); parcerias
  de mídia → "Parceria de mídia" 🏢; Ladies Royale / Liga Feminina →
  "Grupo feminino" 🏢; Grupo Fem / Contato França → 📍 France; Patrocinio
  GG → "Patrocínio" 🏢 GG ("Reunião com GG" → "Reunião de patrocínio");
  "Fed Basque Country" → 📍 Spain 🏢 Fed Basque Country. Agrupadores por
  região/continente ficam. "Nova entregável" **vazio** sai do piloto.
- **Uma vez só:** marca `reorg = "2026-10-07-wpf"` no cadastro do piloto
  (vai pra nuvem); o aviso no topo diz quantas linhas mudaram. CBTH não é
  tocada. A Tasks real não muda.
- **Verificação:** 26 testes (`teste_reorg.mjs`) com os nomes reais + 66 +
  29 anteriores.
- **Publicação:** commit `02e50a9`; sha256 `f1109beb…af4d`, igual ao
  testado.

---

## 2026-10-07 (3ª) — Tasks (piloto), fase 1: Tags e cadastro único

Primeira fase do projeto "Assistente da equipe — projeto em BAIER"
(aprovado pela Karina, "manda bala").

- **Coluna Tags** (no lugar de País, só no piloto): toda linha tem tags de
  **pessoas** (equipe, com bolinha colorida, e contatos, com 👤),
  **empresas** (🏢) e **lugares** (📍; WPF países, CBTH estados), várias de
  cada. Mostra até 3 e "+N". A linha de baixo **herda** as tags de cima
  (clarinhas) e soma as próprias. O país que cada linha tinha virou a 1ª
  tag de lugar (`paisLink` → `tags.lugares`).
- **Painel de tags** (clique na célula): tags da linha com ×, herdadas,
  busca por equipe, contatos, empresas e lugares; "+ Criar contato/empresa"
  pede o lugar (sugere o da linha) e entra no cadastro. Fecha ao clicar
  fora ou Esc.
- **Cadastro único** (`tasksPilotoCadastro`, + `__cbth`): pessoas e
  empresas existem por si, com `lugares` (um ou mais). Semeado uma vez a
  partir dos contatos/empresas de cada país do CRM, juntando repetidos
  (pessoa: mesmo e-mail ou nome; empresa: mesmo nome, sem acento). **O CRM
  real não muda.** Só a Karina envia essa seção; fora do histórico geral.
- **Filtro "Tags"** no cabeçalho (pessoa, empresa, lugar, "sem tags"),
  contando as herdadas. Arrastar e copiar/colar levam as tags (texto =
  nomes separados por vírgula).
- **Verificação:** 29 testes novos (`teste_fase1.mjs`) + os 66 do piloto.
  Tasks real, coluna País dela e CRM real intocados; Isabela não envia.
- **Publicação:** commit `f14d969`; sha256 `da805963…2631`, igual ao
  testado. Só linhas do piloto mudaram no arquivo.

---

## 2026-10-07 (2ª) — Carinha: mensagens pausadas pra Isabela, Leonardo e Roberto

- **O que mudou (Supabase):** `proativo = false` pros três em
  `wpf_agente_pessoas` (`sql/2026-10-07_pausa_mensagens_equipe.sql`, com a
  volta comentada). Param check-in, avisos, Slack e template. Se eles
  mandarem mensagem, o Carinha responde normal. `recebe_avisos` (o SAIR
  deles) não foi tocado. Karina segue recebendo tudo.
- **Por quê:** pedido da Karina enquanto o projeto do assistente é
  montado na metodologia BAIER.

---

## 2026-10-07 — Tasks (piloto): cópia da Tasks com Entrega › Item › Etapa

Pedido da Karina, aprovado ("pode"), primeiro passo do plano do assistente
da equipe (doc "Assistente da equipe × o que já temos").

- **O que mudou:** aba nova **Tasks (piloto)** (ícone de frasco no menu), só
  pro login `karina` (`PILOTO_LOGINS`). Na 1ª abertura copia a Tasks real
  da empresa ativa (tarefas, áreas, KPIs) e daí vive por conta própria.
  Faixa no topo avisa que é cópia separada. Na cópia:
  1. **Nomes:** Projeto → **Entrega**, Entregável → **Item**, Tarefa →
     **Etapa** (Objetivo e Meta iguais). Por dentro o `rowType` continua
     `projeto`/`entregavel`/`tarefa`, pra portar e pro robô sem conversão.
  2. **Item:** critério de conclusão (no painel de detalhes, botão 📄);
     selo **DETALHAR** quando falta responsável, fim, critério ou etapas
     (diz o que falta no mouse); chip **→ próxima ação** = a 1ª etapa em
     aberto. Selos numa linha embaixo do nome.
  3. **Etapa:** painel de detalhes com **depende de** (outras etapas do
     mesmo Item), **link de evidência** (só http/https vira link) e
     **Anexar formulário**.
  4. **Status Aguardando** (roxo), em Item e Etapa: ao escolher, abre o
     painel com quem destrava, desde (hoje, automático) e próximo retorno;
     chip "aguarda X · retorno dd/mm" (vermelho "cobrar" quando a data
     chega). Etapa em Aguardando **não vira Deadline/Late sozinha**. Item
     com todas as etapas vivas em Aguardando fica Aguardando.
  5. **Forms vira anexo:** sai do seletor de tipo; etapa com formulário
     mostra o botão "Formulário" (mesmo popup de antes). As tarefas Forms
     copiadas viraram etapas com o formulário anexado. Formulário criado
     pelo piloto vai pra `wpf_forms` normal (é real).
- **Isolamento:** o bloco JS da Tasks foi copiado e renomeado por script
  (ids/classes `tasksp-`, chaves `wpf_tasksp_`, 330 regras de CSS
  duplicadas com o prefixo). Nuvem: seções novas `tasksPiloto`,
  `tasksPilotoAreas`, `tasksPilotoKpis` (+ `__cbth`); o robô não lê (ele lê
  `tasks2*`/`members2*`); ficam fora das versões do `historicoGeral`; o
  histórico do piloto fica só no navegador. A ponte do piloto devolve nada
  pra quem não é Karina, então ninguém mais envia essas seções. O piloto
  não recalcula o Avisos Gerais do CRM. Fora do bloco novo, só 4 linhas
  do arquivo mudaram (`CLOUD_SECTIONS`, `SECOES_HISTORICO_TODAS`,
  `secaoDaOrg`, `CATALOGO_PERMISSOES`) + acréscimos em
  `preencherSecoesPorOrg`, `applyAllData`, `NAV_VIEWS`, `concluirLogin`
  (classe `pode-piloto`) e `presencaOnde`.
- **Permissão:** `tasksPiloto` no grupo "Só da Karina (fixo)" do
  `CATALOGO_PERMISSOES` (regra de 25/09).
- **Verificação:** JS e CSS válidos; 66 testes no Chromium com Supabase
  simulado (`teste_piloto.mjs`, sessão de 07/10): cópia com todas as
  linhas; nomes novos e antigos (real intacta, Forms continua tipo lá);
  sem Forms no seletor; selo, próxima ação, critério; Aguardando (painel,
  desde, chip, sem Late, rollup, cor); depende de; evidência (e
  `javascript:` recusado); anexar e reabrir formulário; nova linha "Nova
  etapa"; nuvem com os campos novos; **Tasks real na nuvem idêntica** e
  nunca enviada pelo piloto; edição na real não toca o piloto e
  vice-versa; F5; outro PC da Karina recebe da nuvem; Isabela não vê e não
  envia nada do piloto; CBTH em `__cbth`; celular sem rolagem lateral;
  sem erros de página.
- **Publicação:** commit `eefa7cc`; sha256 do `index.html` no repo =
  `ae176462…8acd`, igual ao testado.

---

## 2026-09-25 — Settings (etapa 1 do plano "Settings e Carinha")

- **O que mudou:** aba nova **Settings** (engrenagem no menu), só pro login
  da Karina. Planilha com uma linha por pessoa: Nome, E-mail, Celular,
  empresas (WPF, CBTH, Canário — "Resp." e "Acesso"), Papel, botão
  **Permissões** (pop-up por aba com marcar/desmarcar tudo e selo "novo")
  e **Resetar senha** (dois cliques; senha provisória de 10 caracteres
  aparece uma vez, com Copiar). **+ Pessoa** cria o login com senha
  provisória. Salva sozinho a cada mudança; se falhar, a linha volta.
- **Onde:** `index.html` (aba `config-view`, `CATALOGO_PERMISSOES`,
  `SETTINGS_LOGINS`); `worker/whatsapp-bridge.js` (rotas `/admin/pessoas`,
  `/admin/pessoa`, `/admin/reset-senha`, só login `karina`);
  `sql/2026-09-25_settings.sql` (colunas `empresas` e `permissoes` em
  `wpf_acesso`, preenchidas com "tudo liberado"; `wpf_meu_acesso` devolve
  as duas). Volta: `sql/2026-09-25_settings_volta.sql`.
- **Decisões da Karina (25/09):** permissões ficam gravadas mas **não
  bloqueiam** ainda (segue "todo mundo vê tudo"); Settings e Carinha
  continuam só dela, sempre. + Ação só na WPF. Interação registrada
  automaticamente a cada envio.
- **Travas:** a Karina não tira de si mesma o papel de adm. Nome e e-mail
  de quem já existe não mudam pela Settings (ligam Tasks e robô). Pessoa
  nova com celular entra no robô com `recebe_avisos = false`.
- **Verificação:** 22 testes das rotas do Worker (banco e Auth simulados)
  + 32 no Chromium (computador e celular; Karina, colab e falha de rede).

---

## 2026-09-25 — Dash no celular

- **O que mudou:** `index.html` trocado pela versão da Karina com layout de
  celular (telas até 760px). Entra a meta `viewport`; menu vira barra
  embaixo; Tasks rola de lado com checkbox e Nome presos à esquerda (recuo
  por nível menor: 10px em vez de 26px); CRM empilha mapa e legenda e a
  planilha rola de lado com o país preso; Carinha e pop-ups ajustados à
  tela; campos com fonte 16px (iPhone não dá zoom). No computador nada muda.
- **Onde:** `index.html` (bloco `@media (max-width: 760px)` no CSS e
  `nameIndent` da Tasks).
- **Por quê:** pedido da Karina — usar a Dash pelo celular.
- **Verificação:** sintaxe do JS ok; Chromium em 1400px e 390px, versão
  antiga e nova, zero erros; Tasks e CRM sem rolagem lateral da página.
  Sem login real (Supabase fora do teste): falta conferir no celular com
  dados, principalmente a tabela da Tasks cheia.

---

## 2026-09-24 (5ª) — CBTH: "Aumentar alcance" restaurado; KPI Ladies manual

- **O que aconteceu:** às 19:40 alguém usou "Restaurar" no Histórico da
  Tasks da CBTH e voltou pra versão de 22/09 19:06 (830 itens): sumiu o
  Ladies Weekend 2026, voltaram os blocos apagados de propósito
  (Regularizar Federações atuais, Fed Piauí, Fed Amapá) e o que foi feito
  em 23–24/09 na CBTH se desfez.
- **Restaurado (Supabase, cópia `bkp_tasks2__cbth_2026-09-24_1940_restaurar_antigo`):**
  a versão boa de 24/09 18:58 (628 itens: com Ladies Weekend, sem os
  blocos apagados — igual ao que estava antes do "Restaurar") **+ os 34
  itens de "Aumentar alcance da marca" que existiam em 21/09** e sumiram
  até 22/09, cada um embaixo da mesma meta (mesmos ids, metas renomeadas
  depois): BSOP, CBPE, CódigoPoker, Ladies Weekend (em "35 menções");
  Projeto Social Media LW 2026 com o calendário de postagens inteiro (em
  "seguidores"); Website com Adwords e Páginas das Federações (em
  "acessos"). Total 662. O "Projeto Social Media LW 2026" (21/09) e o
  "Ladies Weekend 2026" (23/09) parecem a mesma coisa refeita — os dois
  ficaram; a Karina apaga o que sobrar.
- **KPI Ladies Weekend 2026: manual** (decisão da Karina) — fonte tirada no
  dado (`source: ""`, valor 16) e no código (sai de `KPI_SOURCES` e de
  `KPI_APELIDOS`, pra nenhum navegador religar sozinho).
- **Publicação:** commit pelo Chrome; sha256 `c98ea9fe…`.

---

## 2026-09-24 (4ª) — Limpeza da Dash: saem as abas antigas

Pedido da Karina: tirar tudo que não é usado ("tirando os dados de mkt"),
garantindo que nada de CRM e Tasks se perca. Aprovado, inclusive tirar a
tela de backup/versões (Settings).

- **Saíram do código (JS + HTML):** Geral, Goals, Tasks antiga (com o popup
  "Tarefas de Fulana", o "Tasks em atraso" e o resumo por e-mail),
  Members (2º mapa-múndi + mapas embutidos de EUA, China e Reino Unido),
  Committee, Social, Slack (aba, card e consulta a cada 20 s) e Settings
  (lista de usuários antiga e tela de backup/versões). Menu: só Tasks e
  CRM (Marketing e Forms continuam no código, escondidos).
- **Ficam:** Tasks, CRM (com o mapa do Brasil da CBTH), formulários (tarefas
  "Forms"), leitura do Marketing a cada 5 min, login, presença, Carinha.
- **Nuvem:** a Dash só lê/grava `users`, `tasks2*`, `members2*` e os
  históricos. As seções antigas (`federations`, `committee`, `states`,
  `committeeStates`, `brazilStates`, `goals`, `tasks`, `social`, `socialBR`,
  `affiliations`) **continuam no banco, intocadas**.
- **Tasks sem depender das abas antigas:**
  - metas automáticas (acessos, seguidores, CPC, gasto AdWords) leem o
    número da planilha de Marketing (`FONTE_DA_META` → `KPI_SOURCES`), em
    vez da Goals;
  - KPIs de federações contam do CRM (`membros2Bridge.contarStatus` /
    `contarColuna`): Member Federations 39→41 e Opening 7→8 (CRM mais
    atual), National Championships 20 e Digital Presence 20 (iguais);
    **Ladies Weekend 2026 mantém 16** (no CRM seria 2 — ver Prox Passos);
  - a Tasks da WPF não copia mais da Tasks antiga quando vazia; KPIs não
    semeiam mais da Goals.
- **Status da sincronização visível:** o "☁️ Sincronizado / Salvando… /
  navegador sem espaço" morava numa tela escondida (ninguém via). Agora é
  uma etiqueta fixa no canto inferior esquerdo.
- **Como foi feito:** análise de escopo do script (acorn + eslint-scope):
  saiu todo comando/declaração das partes antigas que o código que fica não
  usa; conferido depois que nenhuma referência ficou apontando pro que saiu
  (só 3, todas protegidas por `typeof`) e que todo `id` que o JS procura
  existe no HTML. `todayISO`/`formatEntryDate` (usadas pela Tasks) e a
  limpeza do link `?verTarefas` foram mantidas.
- **Peso:** arquivo 1,76 MB → 1,27 MB; elementos na página 13.445 → 1.499;
  processamento ao abrir 132 ms → 62 ms; memória 19 → 11 MB.
- **Verificação:** JS válido, CSS 1393/1393; 71 + 12 (CRM) + 26 (navegador
  cheio) + 4 (estrago) + 3 (popup) + 6/7 fumaça (menu, CRM, logo, KPIs do
  CRM, status visível, sem erros; o 7º é seletor do teste — a mesma checagem
  falha igual na versão anterior).
- **Publicação:** commit `aa55a83` pelo Chrome; sha256 `5b5b4583…`.

---

## 2026-09-24 (3ª) — CRM apagado às 18:58 e restaurado; sincronização blindada

- **O que aconteceu:** às 18:58 um navegador (IP `187.102.164.186`) com os
  dados locais perdidos (memória cheia antes da correção) abriu a Dash e a
  junta da sincronização leu "não tenho" como "apaguei": gravou o CRM
  quase vazio (WPF 11,8 KB → 1,6 KB; CBTH 2,5 KB → 0,7 KB), as seções
  antigas vazias/de exemplo e a lista de usuários com a semente "karina".
  Tasks não foi tocada.
- **Restaurado (Supabase, com cópia `bkp_*_2026-09-24_1858_estragado`):**
  `members2` e as seções antigas a partir do `historicoGeral` (versão de
  18:16, igual à última gravação boa); `members2__cbth` a partir da leitura
  das 16:40 + tipos de empresa + Amapá e Espírito Santo em Lead (achados no
  retrato do robô de 18:31) — 2.558 caracteres, igual à última versão boa.
  Usuários sem o "karina".
- **Blindagem (código):**
  1. envio que deixaria uma seção com menos de 40% do tamanho que ela tem
     na nuvem (> 1 KB) é bloqueado e a seção volta da nuvem (históricos
     fora; restaurar versão passa) — `encolheuDemais`, `cloudTamanhos`;
  2. na primeira abertura com esta versão, vale a nuvem
     (`wpf_sync_protegido_v1`) — cobre navegadores que perderam dados
     antes da correção;
  3. sem usuário-semente (`USERS_SEED = []`) e `semUsuariosFantasma` tira
     "karina" quando existe "Karina …".
- **Verificação:** teste `teste_estrago.mjs` reproduz o caso (na versão
  anterior o CRM ia de 2.047 pra 637 caracteres e perdia os estados; na
  nova, intacto) + 26 + 71 + 12.
- **Publicação:** commit `8f2f292` pelo Chrome; sha256 `bae3487d…`.

- **Popup "Tarefas de Fulana"** (mesmo dia): abria sozinho com links velhos
  dos e-mails de resumo (`?verTarefas=`). Deixou de abrir (commit `6781e14`)
  e depois saiu junto com a Tasks antiga; o parâmetro é tirado do endereço.

---

## 2026-09-24 (2ª) — Tarefas da CBTH sumindo: navegador cheio e timeouts

Karina: "as tarefas das tasks da CBTH estão sumindo depois de atualizadas"
(acontecia no Chrome da Isabela). Aprovado com as decisões dela.

- **Diagnóstico (banco + código):**
  1. **Históricos gigantes.** A Tasks guardava 1 versão por clique (as 12
     versões cobriam segundos, 2,7 MB na CBTH) e o histórico geral guardava
     o histórico da Tasks DENTRO de cada versão (5,4 MB).
  2. **Banco recusando gravação:** cada envio levava ~3 MB de histórico;
     entre 18:06 e 18:17, 8 envios caíram com `statement timeout`
     (500/502/520, todos do mesmo computador).
  3. **Navegador cheio (localStorage ~5 mi caracteres):** a gravação local
     não tinha proteção e dava erro ANTES do envio pra nuvem — a edição
     ficava só na tela e sumia na próxima atualização. Pior: com o
     navegador cheio a Dash nem terminava de iniciar (reproduzido no
     teste: "Cannot access 'CARINHA_LOGINS' before initialization"), e a
     sincronização parava de vez.
  - Os blocos Regularizar Federações atuais, Fed Piauí e Fed Amapá (CBTH)
    também sumiram hoje — **apagados de propósito pela Karina**, não é bug.
- **Restaurado (dado, não código):** projeto **Ladies Weekend 2026** (6
  linhas: Calendário de Postagens IG, Pré/Durante/Pós evento, Alinhar com
  Nina) de volta em Aumentar alcance da marca › Alcançar 9.605 seguidores,
  a partir da versão de 23/09 04:10 (tasks2Historico__cbth). Gravado no
  Supabase com trava de concorrência. Cópia de antes:
  seção `bkp_tasks2__cbth_2026-09-24_antes_restauro` (622 ids → 628).
  Itens criados no dia 24 nesse bloco não tinham cópia na nuvem.
- **Correção no código:**
  - **Toda gravação local protegida** (`Storage.prototype.setItem`, no
    início do script): sem espaço → apaga os históricos locais (a nuvem tem
    cópia) e tenta de novo; se ainda não couber, não lança erro — a edição
    segue pra nuvem, a cópia local fica marcada como incompleta
    (`wpf_local_incompleto`) e o rodapé mostra "navegador sem espaço:
    salvando direto na nuvem".
  - **Cópia local incompleta → na abertura vale a nuvem** (não é tratada
    como edição feita aqui; o estado local vira versão antes).
  - **Histórico da Tasks:** no máximo 1 versão a cada 15 min
    (`HISTORICO_INTERVALO_MS`), 12 versões; restaurar/importar forçam.
  - **Histórico geral:** no máximo 1 a cada 30 min, sem nenhum histórico
    dentro (`SECOES_HISTORICO_TODAS`).
  - Versões antigas **afinadas** ao abrir e ao chegar da nuvem
    (`afinarVersoes`, uma por janela de tempo) — na próxima gravação a
    nuvem encolhe (CBTH: 12 versões → 3).
- **Onde:** `index.html` — bloco "Memória do navegador cheia" no início do
  script principal; `setCloudStatus`; `HISTORICO_GERAL_*`,
  `registrarVersaoGeral`, `retratoSemSenhas`, `applyAllData`,
  `loadFromCloud`; Tasks: `registrarSnapshot`, `tasks2Bridge.apply`.
- **Verificação:** JS válido. Teste novo `teste_espaco.mjs` com nuvem
  simulada: **na versão anterior a Dash quebra ao iniciar** com o
  navegador cheio; na nova (26 testes): carga conclui, edição chega na
  nuvem, rodapé avisa, atualização de outra pessoa não apaga a edição, F5
  com cópia incompleta não apaga nada, histórico cheio é encolhido; 12
  versões a segundos viram 1; 4 edições seguidas mandam histórico no
  máximo 1 vez; depois disso envios só com a tarefa. Regressão: 71 + 12
  do CRM.
- **Publicação:** push bloqueado nesta sessão → pelo Chrome da Karina,
  commit `f0bd05b`; sha256 do `index.html` no repo = `5212b80b…6bbe`.

---

## 2026-09-24 — CRM: janela do país, Contatos, Empresas e histórico de interações

Pedido da Karina (WPF e CBTH), aprovado com as decisões dela em cada ponto.

- **Janela do país:** o card do país saiu da coluna da direita e virou
  janela flutuante por cima do mapa/planilha. Botões **minimizar** (vira
  barrinha com o nome no rodapé; clicou, volta), **maximizar** (ocupa a
  área do CRM; duplo clique no cabeçalho também) e **fechar**. Arrasta pelo
  cabeçalho; a posição fica no navegador (`wpf_crm_janela_pos`). No
  celular vira painel de baixo, largura toda. Some junto quando troca de
  aba (mora dentro da view do CRM). z-index 880 (abaixo do Carinha, do
  popup de avisos e dos modais).
- **Abas:** Pipeline (status + Tipo de membro + Salvar, como antes; Ver
  detalhes do país; **Última interação**), Contatos e Empresas.
- **Interações — cada pipeline tem o seu histórico:** cards com data (hoje
  por padrão, data local), pessoas envolvidas e texto; mais recente em cima;
  "por Fulana" no card. Pessoas = **contatos do país + equipe** (chips;
  Enter ou escolher da lista; nome desconhecido vira contato novo do país).
  Texto grava enquanto digita. Excluir em dois cliques. Card criado e
  deixado em branco some ao fechar a janela. Gravado em
  `countryData2[pais].interacoes` do pipeline (vai pra nuvem no
  `statusPorQuadro`, que já levava o registro inteiro).
- **Avisos Gerais:** sem interações (decisão da Karina) — a janela mostra
  só o status calculado; o popup de tarefas continua igual.
- **Contatos (do país, iguais em todos os pipelines):** vários cards com
  nome, cargo, empresa, telefone e e-mail. A empresa é escolhida entre as
  Empresas do país; digitar uma nova cria a empresa. Em
  `dadosPaises2[pais].__contatos`.
- **Empresas (do país):** cards com nome, **tipo**, telefone e e-mail
  gerais, site, rede social e a lista dos contatos dela. Tipos: Federação,
  Comitê, LW Host, Patrocinador, Outros + **"+ Novo tipo…"** (vale pra
  todas as empresas daqui pra frente; `tiposEmpresa` no pacote do CRM,
  por empresa WPF/CBTH). Excluir empresa deixa os contatos dela sem
  empresa. Em `dadosPaises2[pais].__empresas`.
- **Planilha:** "Histórico · <pipeline>" logo depois do status de cada
  pipeline (menos Avisos Gerais), e as colunas **Empresas** e
  **Contatos**. Mostram um resumo (histórico = data + começo do texto +
  "+N"); clicar abre a janela do país na aba certa (histórico de outro
  pipeline troca o pipeline ativo). Filtram por texto. Sem × (não se
  apagam). A leitura dos pipelines na planilha passou a ser uma vez por
  desenho (`memoBoards2`), não uma por célula.
- **Migração (WPF):** saíram as colunas Nome federação, Contato fed, Nome
  comitê, Contato comitê, Website e Rede social — todas vazias, menos 1
  valor: a rede social do Brazil virou a Empresa **CBTH** (Federação) com
  o Instagram. Os valores antigos continuam gravados no país. Roda no load
  e quando o pacote chega da nuvem, sem duplicar (se alguém com a Dash
  antiga aberta devolver as colunas, migra de novo). CBTH não tinha
  colunas.
- **Onde:** `index.html` — HTML `#panel2` (movido pra dentro de
  `#members2-view`, fora do `#sidebar2`) + `#panel2-minibar`; CSS
  `#panel2*`, `.pj2-*`, `.pl2-rel*`/`.pl2-hist-*`; JS no bloco do CRM:
  `colunasDaPlanilha`, `aplicarOrdem2`, `valorDaCelula`, `celulaMarkup`,
  `TIPOS_VIRTUAIS2`, `selectCountry2`/`fecharPaisSelecionado2`,
  `trocarQuadro2`, bloco novo "Janela do país, Contatos, Empresas e
  Interações" (depois do listener de `panel2-detalhes`), `getDados`/`apply`
  do `membros2Bridge` (`tiposEmpresa`, migração, redesenho da janela).
- **Verificação:** JS válido, CSS 1391/1391. 71 testes no Chromium com os
  dados reais de hoje (migração e não-duplicar; janela fixed sobre o mapa;
  interação com data/autor/pessoas/texto; equipe x contato; escolher da
  lista; tirar pessoa; Salvar status mantém interações; ordem; minimizar,
  barrinha, maximizar, duplo clique, arrastar; contatos com empresa nova;
  foco não se perde; tipos, novo tipo; excluir em 2 cliques; card vazio
  some; histórico separado por pipeline; Avisos sem interações; planilha:
  ordem das colunas, resumo, filtro, clique abre na aba/pipeline certos;
  F5 idêntico; outro navegador recebe tudo; celular; CBTH com estados e
  chaves `__cbth`) + 12 de regressão (Tipo de membro, legenda, Ver
  detalhes por cima da janela, status e texto pela planilha, + Coluna,
  Avisos Gerais, Tasks) — sem erros de página.
- **Publicação:** push bloqueado nesta sessão (repo fora das fontes). O
  Claude publicou pelo **Chrome da Karina** (extensão Claude in Chrome,
  logada como karinabupp), upload na página do GitHub: commit `b96665c`.
  Conferido: sha256 do `index.html` no repo = `e0c3d2e3…3ac3`, igual ao
  testado. Docs (`claude/`) no commit seguinte.

---

## 2026-09-23 (6ª) — Carinha na Dash (janelinha de assistente, só pra Karina)

Pedido da Karina, aprovado ("mesma conversa, pode mandar bala").

- **Dash:** bolinha com a foto do Carinha no canto inferior direito (Tasks e
  CRM), só pra login `karina`. Clicou → janela de chat (360×520) com o
  cabeçalho "Carinha"; arrasta pelo cabeçalho (e a bolinha também);
  minimizar volta pra bolinha. Posição e estado ficam no navegador
  (`wpf_carinha_pos`, `wpf_carinha_min`); começa minimizado. Mostra a
  conversa (inclusive a do WhatsApp, marcada "· WhatsApp"), com negrito/
  itálico/links; opções viram botões clicáveis (só na última mensagem);
  Enter envia, Shift+Enter quebra linha. Depois de cada resposta a Dash
  puxa da nuvem (se ele mudou algo, aparece na hora). Foto recortada e
  reduzida (128px, ~5KB) embutida no arquivo.
- **Robô:** rota `/chat` (GET = histórico, POST = mensagem). Confere o login
  do Supabase (`wpf_meu_acesso`) e só aceita `karina` (`LOGINS_CHAT_DASH`).
  A mensagem passa pelo **mesmo** `tratarMensagem` do WhatsApp — mesma
  conversa, mesmas regras, mesmas confirmações. Com `env.__dash`, o que ele
  "envia" pra Karina volta pra Dash em vez do WhatsApp; recado pra outra
  pessoa continua indo pelo WhatsApp.
- **Banco:** coluna `canal` em `wpf_whatsapp_messages` (null = WhatsApp,
  'dash'; `sql/2026-09-23_canal_dash.sql`). A janela de 24h do WhatsApp só
  conta mensagens do WhatsApp (senão o robô acharia que pode mandar texto
  livre no celular e falharia).
- **Verificação:** 10 testes do robô (401 sem login; 403 Isabela; resposta
  com botões; nada sai pelo WhatsApp; Claude vê a conversa do celular;
  gravado como Dash; não abre a janela de 24h; histórico junto; botão com
  contexto) + 15 da janelinha no Chromium (Isabela não vê; minimizado no
  canto; abre; histórico; enviar; botões; login; contexto; arrastar;
  minimizar no lugar; F5 mantém; aparece no CRM) + regressão completa.

---

## 2026-09-23 (5ª) — Avisos Gerais: "Tarefas sem país" e "em <lugar>"

Karina viu "Confirmar contato de resp por mídias — USA · Isabela" na lista e
achou que tinha país. Conferido no banco: a tarefa não tem país, nem o
entregável "USA" onde ela está (Stops Americas › USA) — "USA" era o nome do
pai. Pra não confundir:
- título "Tarefas sem país" ("Tarefas sem estado" na CBTH);
- o lugar aparece como "em USA".
- **Verificação:** 21 do Avisos Gerais + 32 + 28 + 36.

---

## 2026-09-23 (4ª) — Avisos Gerais: a lista ao lado é das tarefas SEM país

Karina: "por país você mostra no mapa; a lista ao lado é das tarefas em
atenção (deadline) ou urgência (late) que não têm país". (Na 2ª de hoje eu
tinha listado as COM país, e o clique abria o popup do país inteiro — por
isso apareciam duas tarefas.)

- `tarefasSemPais2`: tarefas (folhas) sem país/estado — nem próprio nem
  herdado — em Late (vermelho) ou Deadline (amarelo); Done e o resto fora.
  Segue o filtro por responsável e o da cor. Título "Sem país N" (na CBTH,
  "Sem estado"); vazio: "Nenhuma tarefa em urgência ou deadline sem país."
  Cada linha: nome, onde está (o pai), responsável, fim.
- Clique abre **só a tarefa clicada** no popup de edição (modo
  `popupAvisos2.semPais`; título "Sem país" + Urgência/Atenção). O número
  no mapa continua abrindo todas as do país.
- Card continua com a altura do mapa.
- **Verificação:** 21 testes do Avisos Gerais (novos: só sem país, as com
  país fora, Done fora, título, pai/responsável/fim, clique abre só uma, Esc)
  + 32 + 28 + 3 + 36 + 20.

---

## 2026-09-23 (3ª) — Avisos Gerais: card da direita com a altura do mapa

Karina (print): com a lista de tarefas, o card da direita ficou mais alto
que o do mapa. Regra dela: mesma altura, e **a altura do mapa não muda**.

- No Avisos Gerais o card ganha `.com-tarefas`: altura = altura do card do
  mapa, medida ao vivo (`medirAlturaMapa2` + ResizeObserver no `#wrap2` e
  no resize da janela), e a lista de tarefas ocupa o que sobra rolando por
  dentro. Detalhe: dentro da coluna flex o card não encolhia abaixo do
  conteúdo (`min-height: auto`) — foi preciso `min-height: 0`.
- Nos outros pipelines o card continua como era.
- **Verificação:** 4 testes novos (mesma altura e mesmo topo; lista rola com
  32 tarefas; continua igual ao mudar a janela; mapa com a mesma altura de
  antes) + 17 do Avisos Gerais + 32 + 28 + 3 + 36 + 20.

---

## 2026-09-23 (2ª) — CRM › Avisos Gerais: lista de tarefas embaixo da legenda

Pedido da Karina (WPF e CBTH, só no Avisos Gerais).

- Embaixo da legenda, **"Tarefas N"**: as que contam no Avisos Gerais, com
  quadradinho **vermelho = Urgência (Late)** e **amarelo = Deadline**
  (cores do próprio pipeline). Done e o resto não aparecem. Urgência
  primeiro, depois por Fim. Cada linha: nome, país/estado, responsável(is),
  fim. Clicar abre o popup do país (o mesmo do número no mapa).
- Segue o filtro por responsável e o filtro da cor (clicar em Atenção na
  legenda → só Deadline). Nos outros pipelines a lista não aparece.
- Como o resto do Avisos Gerais, entram as tarefas que têm país/estado.
- **Onde:** `index.html` — `#legend2-tarefas`, `renderTarefasAvisos2`
  (chamada no `renderLegend2`), CSS `.avisos2-*`.
- **Verificação:** 7 testes novos (ordem e cores, fora o que não conta,
  país/responsável/fim, filtro da cor, clique abre o popup, filtro por
  responsável, outros pipelines sem lista) + 32 + 28 + 3 + 36 + 20.

---

## 2026-09-23 — CRM › Avisos Gerais: busca por responsável

Pedido da Karina: no Avisos Gerais (WPF e CBTH), o buscador deixa de ser
por país/estado e passa a ser por **responsável**. Nos outros pipelines
continua por país/estado.

- Placeholder "Buscar responsável...", lista com os nomes que têm tarefa
  aberta. Escolher (ou digitar parte do nome, ex. "rober") filtra o
  cálculo do Avisos Gerais (`avisos2Responsavel` em `avisosDasTasks2`):
  mapa, números, legenda, planilha e o popup do número passam a contar só
  as tarefas daquela pessoa. "Só as tarefas de Fulana." + botão **Ver
  todos** pra voltar. Trocar de pipeline zera o filtro.
- A busca se ajusta junto com a legenda (`renderLegend2` chama
  `populateSearchList2` quando o pipeline, o filtro ou a lista de nomes
  muda) — sem apagar o que a pessoa está digitando.
- **Onde:** `index.html` (CRM/members2): `avisos2Responsavel`,
  `nomesResponsaveis2`, `aplicarResponsavel2`, `populateSearchList2`,
  `searchGo2`, reset, `trocarQuadro2`, `renderLegend2`.
- **Verificação:** 10 testes novos (placeholder, lista de nomes, filtro por
  pessoa no mapa e na legenda, parte do nome, Ver todos, outros pipelines
  com busca por país) + 32 + 28 + 3 + 36 + 20.

---

## 2026-09-22 (18ª) — REGRA: o que cada pessoa recebe do robô

Regra da Karina, "não pode quebrar":
- **Leonardo** e **Roberto**: só o que é das tarefas deles.
- **Isabela**: as tarefas dela + Slack.
- **Karina**: as dela + Slack + e-mail + tarefas dos outros **só quando
  pedir** (na conversa).

O que violava e foi corrigido:
1. **Slack chegava pros quatro** → coluna `recebe_slack` em
   `wpf_agente_pessoas` (Karina e Isabela = true;
   `sql/2026-09-22_recebe_slack.sql`); `avisosDoSlack` sai cedo pra quem
   não tem.
2. **Avisos "Da equipe" pra Karina** (tarefa/entregável dos outros que
   acabou de atrasar) → removidos da detecção. Isso **substitui** a decisão
   de mais cedo hoje (ela queria recebê-los) — a regra nova vale.
3. **Entregável vencendo pra admin sem tarefa dela dentro** → agora só vai
   pra quem tem tarefa ali.

Continua: e-mail só pra dona do Gmail (Karina); reuniões (Read AI) e avisos
de sistema pra admin; recado "Falar com X" (Karina → pessoa, sobre a tarefa
DA pessoa) — mas o botão só aparecia nos avisos da equipe, então hoje não
tem mais porta de entrada automática. Na conversa nada mudou (já era só a
pessoa, e os outros quando ela pede).
- **Verificação:** 9 testes da regra (pessoa por pessoa: tarefas e Slack) +
  42 + 32 + 16 + 5 + 28 (testes antigos que esperavam "Da equipe" foram
  ajustados pra regra).

---

## 2026-09-22 (17ª) — CRM da CBTH: Lead e Troca no Status Federações

Pedido da Karina: Lead, Negociação, Troca, Membro.

- **Código:** `PALETA_CBTH_FEDS` ganhou Lead (#e7d09d) e Troca (#6f9bd1);
  `STATUS_CBTH_FEDS` novo; `garantirStatusCbth()` acrescenta os que
  faltarem na ordem certa (sem tirar nada) no load e quando os quadros
  chegam da nuvem — igual à "Abertura" da WPF. Sem isso, a re-sincronização
  da paleta deixaria Lead/Troca cinza.
- **Banco (`members2__cbth`):** status e cores do quadro atualizados. Os 27
  estados continuam como estavam (23 Membro, 4 Negociação).
- **Verificação:** 3 testes novos (CBTH com o quadro antigo na nuvem →
  ordem certa e cores próprias) + 32 + 28 + 36.

---

## 2026-09-22 (16ª) — Robô: botões sempre; Isabela cria pra outras pessoas

Pedidos da Karina (print: resposta terminou com lista numerada em vez de
botões).

- **Causa:** a opção "Voltar pro Ladies Weekend" tinha 25 caracteres (botão
  do WhatsApp aceita 20) e o robô caía na lista numerada. Agora
  `encurtarOpcao` encurta na última palavra que cabe (20 no botão, 24 na
  lista); só não encurta se isso deixar duas opções iguais. E texto maior
  que o corpo de uma mensagem com botões (1024) vai em duas mensagens: o
  texto e, logo abaixo, os botões com a pergunta final (ou "O que
  fazemos?").
- **Isabela cria pra outros:** coluna nova `cria_para_outros` em
  `wpf_agente_pessoas` (`sql/2026-09-22_cria_para_outros.sql`), ligada só
  pra Isabela. Com ela, `validarCriacao` deixa pôr outra pessoa como
  responsável e criar fora das linhas dela (dentro do que ela enxerga). O
  contexto da conversa avisa o Claude. Resto das permissões igual.
- **Verificação:** 6 testes novos + 41 + 32 + 16 + 5 + 28.

---

## 2026-09-22 (15ª) — Forms: linha branca como as outras categorias

Karina (print): a linha da Forms seguia pintada com a cor do status, como a
Tarefa comum. Era isso que ela queria tirar (na 14ª eu mexi no ícone).

- `renderTaskRow`: o fundo por status (`rowStyle`) vale só pra Tarefa
  comum (`rowType === "tarefa" && !ehForms`). A Forms fica branca.
- **Verificação:** 28 testes (1 novo: Forms sem fundo, Tarefa com fundo).

---

## 2026-09-22 (14ª) — Forms: cor, formulários associados, respostas no popup; aba Forms sai

Pedidos da Karina.

- **Cor:** o ícone da tarefa Forms agora segue o status (chip pastel +
  cor), como as outras categorias; só a Tarefa comum fica neutra.
- **Associações (banco, `tasks2`):** "Formulario de Observer" →
  **WPF Affiliation Submission** (`form-1785361051984-tu9za`; tinha um
  formulário vazio, nunca salvo, criado pelo botão); "Details Submission" →
  **WPF Ladies Weekend 2026 — Details Submission**
  (`form-1785354007575-dlazn`). Update conferindo o id de cada tarefa.
- **Respostas no popup:** abas **Formulário | Respostas (N)** no cabeçalho;
  "Respostas" abre a mesma tabela da antiga aba Forms (filtros, excluir)
  dentro do popup. O editor e as respostas são movidos pro popup e
  devolvidos ao fechar. A tabela ganhou altura própria no popup (herdava
  `flex: 1 1 0` e ficava achatada — pego no teste pela foto).
- **Aba Forms fora do menu** (`#nav-forms`); código e dados ficam.
- **Onde:** `index.html` — `typeIconColor/typeIconChip`, HTML/CSS do
  `#forms-popup-abas`, `abrirFormsDaTarefa`, `fecharPopupForms`, botão
  Close das respostas.
- **Verificação:** 27 testes (7 novos: cor, abre o associado com a
  contagem, respostas no popup, altura da tabela, volta, fechar devolve,
  menu) + 36 + 20 + 32.

---

## 2026-09-22 (13ª) — Tasks: categoria "Forms" (tarefa com formulário em popup)

Pedido da Karina: depois de Entregável e Tarefa, uma categoria "Forms" —
tarefa normal, mas clicável, que abre a tela de formulário em popup.

- **Como é por dentro:** rowType continua `"tarefa"` + `ehForms: true`
  (mesma hierarquia, status, regras e visão do robô, que só ganha "(forms)"
  no texto da linha). A categoria "forms" existe no seletor e no ícone
  (`TASK_TYPES.forms`, `TIPOS_SELETOR`, `tipoVisual(t)`). Trocar de volta pra
  Tarefa tira a marca.
- **Botão "Formulário"** ao lado do nome: abre o editor da aba Forms num
  popup (`#forms-popup-overlay`, fora das telas — o `#forms-builder-mode`
  é movido pra dentro do popup e devolvido ao fechar, então Save/Publish/
  Delete são os mesmos). 1ª vez: cria um formulário com o nome da tarefa e
  guarda `t.formId`; depois reabre o mesmo. Fecha no ✕, no Esc ou clicando
  fora. Os dados do formulário continuam em `wpf_forms`.
- **Onde:** `index.html` — bloco "Popup do formulário de uma tarefa Forms",
  `renderTaskRow`, handler do `.tasks2-type-select`, CSS `.tasks2-forms-abrir`
  e `#forms-popup*`; `worker/whatsapp-bridge.js` (`linhaTexto`).
- **Verificação:** 8 testes novos (seletor termina em Forms; por dentro é
  tarefa; popup abre com o nome; guarda o id; visível; fechar devolve o
  editor; reabrir usa o mesmo; voltar pra Tarefa) + 36 + 20 + 32 + robô.

---

## 2026-09-22 (12ª) — Robô: criar linha só depois de confirmar ONDE

Pedido da Karina (ele criou uma tarefa "em qualquer parte" sem confirmar o
lugar).

- `propor_criacao` ganhou `local_confirmado`; sem ele, `validarCriacao`
  **recusa** e manda o robô perguntar onde a linha entra, com 2–3 lugares
  possíveis como opções, e só então propor de novo. Regra de conversa
  reescrita: SEMPRE perguntar onde, mesmo que pareça óbvio; vale também
  pra "Criar tarefa" vindo de reunião, e-mail ou Slack. O resumo continua
  mostrando o caminho completo antes do "Confirma?".
- **Onde:** `worker/whatsapp-bridge.js` — `F_CRIAR`, `validarCriacao`,
  instruções.
- **Verificação:** 2 testes novos (recusa sem confirmar; propõe com o
  lugar) + 41 + 32 + 16 + 5.

---

## 2026-09-22 (11ª) — Presença: bolinha sumia (limite do Supabase)

Karina testou em duas máquinas: a bolinha apareceu e sumiu em seguida.

- **Causa (logs do Realtime):** `ClientPresenceRateLimitReached` — a Dash
  mandava um sinal de presença a cada clique/foco (debounce de 300 ms); o
  Supabase derruba o canal por excesso e a pessoa some do outro lado.
- **Correção:** no máximo **um envio a cada 2,5 s** (junta o que mudou no
  meio); reenvio de segurança a cada 90 s; e se o canal cair
  (`CLOSED`/`CHANNEL_ERROR`/`TIMED_OUT`) a Dash **recria o canal sozinha**
  (espera crescente 3 s → 60 s) e volta a anunciar. Efeito visível: a
  marca na célula do outro demora até ~2,5 s pra acompanhar.
- **Onde:** `index.html`, bloco PRESENÇA (`presencaAgendar`,
  `reiniciarPresenca`, `subscribe`).
- **Verificação:** 20 testes de presença (2 novos: 15 cliques em 2 s ≤ 2
  envios; canal derrubado → recria e reaparece) + 36 login + 12 + 32 CRM.
  Falta ver com duas pessoas de verdade de novo.

---

## 2026-09-22 (10ª) — Robô: pergunta no fim sempre com botões de ação

Pedido da Karina (print: resposta boa, mas terminava em pergunta sem botões).

- A regra do `[[opções: …]]` virou **OBRIGATÓRIO** nas instruções, e o
  código garante: se a resposta termina em "?" e o Claude não mandou
  opções, uma chamada curta ao Haiku (`opcoesParaPergunta`, ~120 tokens)
  gera 2–3 botões de AÇÃO ("Detalhar a Angola", "Focar nos Stops",
  "Depois"). Resposta sem pergunta continua sem botões; quando o Claude já
  manda as opções, usa as dele.
- **Onde:** `worker/whatsapp-bridge.js` — `terminaEmPergunta`,
  `opcoesParaPergunta`, envio da resposta em `tratarMensagem`, instruções.
- **Verificação:** 5 testes novos + 41 + 32 + 16 + 28.

---

## 2026-09-22 (9ª) — Robô: só entregável/tarefa; só o que é seu, salvo se pedir

Pedido da Karina (print: ele listou um objetivo, um projeto e um entregável
como "em Deadline", nenhum dela). Decisão dela: os avisos automáticos "Da
equipe" **continuam** chegando pra ela; na conversa, o robô fala só das
linhas da própria pessoa e das dos outros só quando ela pedir.

- **Só entregável e tarefa.** Objetivo, Meta e Projeto nunca aparecem como
  "em atraso/deadline" (o status deles só reflete o de baixo). O entregável
  com tarefas só entra quando o problema é o **conjunto** (3+ tarefas dele na
  mesma situação) — e aí as tarefas dele saem, pra não repetir; senão fica a
  tarefa (`condensarEntregaveis`). Vale na busca por status/prazo
  (`buscarTasks`), no resumo (`resumoAlertas`) e nos avisos
  (`TIPOS_GRANDES` só entregável; tarefa de outro que acabou de atrasar
  vira aviso quando o entregável não é o problema; entregáveis irmãos que
  atrasaram juntos viram **um** assunto do projeto, com "Já vi, deixa
  comigo" valendo pro grupo inteiro — os itens levam os ancestrais).
- **Só a pessoa por padrão.** `buscar` por status/prazo sem `responsavel`
  devolve só as linhas da própria pessoa (inclusive pra admin); param novo
  `equipe: true` só quando ela pediu sobre outros. `responsavel` também
  pega entregável cujas tarefas são da pessoa. O bloco DA EQUIPE do resumo
  diz "SÓ cite se ela perguntar". Regras de conversa reescritas.
- **Verificação:** 32 (de quem é / entregável-tarefa) + 41 (avisos) + 16
  (Slack) + 28 (Workers). A resposta real do Claude só se confere no
  WhatsApp: repetir "tem alguma tarefa minha em deadline ou late?".

---

## 2026-09-22 (8ª) — CRM: título do pipeline sem borda e alinhado

Pedido da Karina.

- O `<select>` do pipeline perdeu a borda/fundo que ganhou mais cedo hoje e
  ficou com `padding-left: 0`, então o **texto** começa na mesma linha
  vertical da borda do buscador e das linhas da legenda (medido no teste).
- **Onde:** `index.html`, `#board2-select`.
- **Verificação:** 32 testes da legenda/CRM.

---

## 2026-09-22 (7ª) — Slack vira aviso do robô; cor clicável; letra do CRM

Pedidos da Karina, com as decisões dela: ela recebe tudo do Slack; os outros
recebem tudo menos o que é direto pra ela; Slack segue as mesmas regras dos
outros avisos (limite por dia, horários).

- **Slack no WhatsApp, e a aba sai da Dash.** A ponte continua gravando em
  `wpf_slack_messages`; a cada rodada o robô olha o que é novo **desde a
  última rodada daquela pessoa** (marcador `slack_visto_<tel>` em
  `wpf_agente_config`) e monta **um assunto por canal** ("Slack #canal: 3
  mensagens novas de Luana, Maureen — trechos"). Ignora as mensagens do
  próprio robô e as da própria pessoa. Na 1ª vez só marca onde parou.
  Botões: **Criar tarefa · Ver mensagens · Já vi** ("Ver mensagens" lista as
  8 últimas do canal, sem gastar Claude; "Criar tarefa" cai na conversa
  normal, que acha o lugar na Tasks e pede OK antes de gravar).
  Quem recebe: admin recebe tudo; os outros não recebem conversa privada
  nem mensagem que **menciona** a admin (`@{Karina Bupp|U…}`). Bug pego no
  teste: a comparação usava `normalizar()`, que apaga "@" e "{" — um "a
  karina disse" qualquer viraria mensagem direta. Agora só conta com @.
  Prioridade entre e-mail e reunião. `#nav-slack` saiu do menu.
- **Cor dos status: quadradinho clicável.** Abre um seletor próprio
  (degradê + barra de matiz) ligado ao mesmo campo hex — escolher no
  degradê escreve o hex, digitar/colar o hex move o degradê. Sem R/G/B em
  lugar nenhum.
- **Letra do CRM:** nome do pipeline e Mapa/Planilha agora usam exatamente a
  letra do cabeçalho da Tasks (`.tasks2-head-row`: 12px, 700, 0.03em, caixa
  alta) — e não mais monoespaçada. O `<select>` precisou de
  `font-family: inherit` (ele caía no Arial do navegador) e o botão ativo
  do Mapa/Planilha foi de 600 pra 700.
- **Onde:** `worker/whatsapp-bridge.js` (bloco "Slack", `avisosDoSlack`,
  `textoMensagensSlack`, `ehDiretoPraAdmin`, `opcoesDoAviso`, rodada e
  botões); `index.html` (`#cores2-picker` e o JS do seletor,
  `#board2-select`, `#members2-switch button`, `#nav-slack`).
- **Verificação:** 16 testes novos do Slack + 32 da legenda/CRM (5 novos do
  seletor de cor e da letra) + 41 dos avisos + 24 do "de quem é" + 28 dos
  Workers + 36 login + 12 + 18 presença.

---

## 2026-09-22 (6ª) — CRM: cor num campo só e Mapa/Planilha na letra do pipeline

Pedidos da Karina, na sequência do card da legenda.

- **Cores dos status: um código só.** Saiu o `<input type="color">` (era ele
  que abria a janelinha do Chrome com R, G e B). Cada status agora tem um
  quadradinho de amostra + **um campo hex** onde dá pra digitar ou colar.
  Aceita `#abc`, `abc`, `#AABBCC` e `aabbcc`, com espaços; a amostra muda na
  hora; cor escrita errada fica marcada em vermelho e, ao salvar, aquele
  status **mantém a cor anterior** (`corHexValida`).
- **Mapa/Planilha:** mesma letra do nome do pipeline (mono, caixa alta).
- **Nome do pipeline:** caiu pra 12,5px e `letter-spacing .04em` — em caixa
  alta, "MEMBROS - FEDERAÇÕES" estava sendo cortado. Teste novo mede o texto
  e garante que cabe no botão.
- **Onde:** `index.html` — `.cores2-amostra`, `.cores2-hex`,
  `abrirEditorCores2`, handler de `input` em `#cores2-linhas`, salvar cores;
  `#members2-switch button`, `#board2-select`.
- **Verificação:** 26 testes da legenda (6 novos: campo único sem o seletor
  do Chrome, atalho de 3 letras, colar com # e espaços, cor errada marcada e
  preservada, cor nova aplicada no mapa, nome cabe no botão) + 36 login +
  12 + 18 presença.

---

## 2026-09-22 (5ª) — CRM: espaço do card e nome do pipeline "tech"

Pedidos da Karina, aprovados ("pode publicar assim").

- **Sobra entre a busca e os status (45px → 12px):** a mensagem da busca
  ocupava 17px mesmo vazia (`.map-search-msg:empty { display: none }`), a
  margem de baixo da busca caiu de 14 para 4px e o respiro do 1º status de
  14 para 8px (só no card do CRM).
- **Nome do pipeline:** caixa alta monoespaçada (`text-transform:
  uppercase`, família mono, `letter-spacing .07em`, 14px), no seletor e nas
  opções dele.
- **Onde:** `index.html` — `#board2-select`, `#legend2-view
  .map-search-bar`, `#legend2-rows … :first-child`, `.map-search-msg:empty`.
- **Verificação:** 18 testes da legenda (2 novos: vão medido e letra) + 36
  login + 12 + 18 presença.

---

## 2026-09-22 (4ª) — CRM: card da legenda arrumado

Pedido da Karina, aprovado ("faz do jeito que você sugeriu mesmo").

- **Seletor de pipeline** (era um `<select>` com borda invisível, fora do
  alinhamento): ganhou borda, fundo e cantos como botão, e a caixa começa na
  mesma linha da busca e das linhas da legenda (medido no teste).
- **🎨 virou ícone** (SVG de paleta, no tom dos outros ícones).
- **"241 países" saiu** do topo do card (`#legend2-total` removido do HTML e
  do `renderLegend2`). A porcentagem de cada status já é sobre os países com
  status do pipeline (22/09, 3ª).
- **Onde:** `index.html` — `#board2-linha`, `#board2-select`,
  `#board2-cores` (CSS e HTML), `renderLegend2`.
- **Verificação:** 16 testes da legenda (3 novos: alinhamento com borda,
  ausência do "241 países", ícone no lugar do emoji) + 36 login + 12 + 18
  presença.

---

## 2026-09-22 (3ª) — CRM: filtrar o mapa pela cor, lista de países na legenda e % certa

Pedido da Karina (print do Avisos Gerais), aprovado ("mete bala"), com a
correção dela: a porcentagem é sobre os países COM status no pipeline, não
sobre os 241 do mapa.

- **Quadradinho de cor = filtro:** clicar deixa só aquele status colorido
  no mapa (o resto no cinza neutro), com a linha destacada e as outras
  apagadinhas; no Avisos Gerais os números também ficam só nos países que
  aparecem. Clicar de novo volta a tudo; clicar em outra cor troca. Trocar
  de pipeline volta a tudo. Só visual, de cada um.
- **Setinha ▸/▾ depois de "N países":** abre a lista dos países daquele
  status (ordem alfabética); clicar num país seleciona ele no mapa. Na
  última linha (Membro) a divisão Observador/Afiliado — que antes abria
  clicando na linha — foi pra dentro da lista, e cada país mostra o tipo.
- **% da legenda:** sobre a soma dos países com status naquele pipeline
  (ex.: 3 de 6 = 50%), em todos os pipelines. A linha "241 países" em cima
  continua sendo o total do mapa.
- **Onde:** `index.html` (CRM/members2): `legend2Filtro`, `legend2Abertos`
  e `fillFor2` (antes do mapa), filtro dos selos em `renderWorldMap2`,
  `renderLegend2` reescrita (sai `legend2UltimoAberto`), reset em
  `trocarQuadro2`, CSS `legend2-*`.
- **Verificação:** 13 testes no Chromium (% com 6 países, filtro, troca,
  volta, lista com tipo, seleção pelo nome, fechar, troca de quadro) + 36
  login + 12 (21/09) + 18 presença.

---

## 2026-09-22 (2ª) — Robô: "seu" é só seu; o que é da equipe vem com o nome

Pedido da Karina (print: perguntou "tem tarefa minha em deadline/late?" e o
robô respondeu com as 24 atrasadas e o deadline da Isabela como se fossem
dela; depois se corrigiu). Aprovado ("pode fazer"), com um acréscimo: a
apresentação do Carinha pra quem fala pela 1ª vez diz que ele acompanha a
gestão de projetos, e-mails recebidos e transcrições de reuniões.

- **Causa:** o resumo que o admin recebe juntava as linhas de todo mundo sob
  um cabeçalho único ("24 atrasadas…") e o dono ia solto no fim da linha.
- **`resumoAlertas`:** dividido em **SUAS LINHAS (responsável: …)** e **DA
  EQUIPE — NÃO são de Karina; diga sempre de quem é** (contagem por pessoa +
  linhas). Não-admin só recebe o próprio bloco. O que vence hoje/nos
  próximos dias vem antes das atrasadas (antes, com muita coisa atrasada, o
  deadline de hoje ficava fora da lista).
- **`linhaTexto`:** toda linha diz "responsável: …".
- **Regras de conversa (`instrucoes`):** "minha/meu/eu" = só onde a pessoa é
  responsável (buscar com responsavel = nome dela); sem nada dela, dizer
  isso; linha de outra pessoa sempre com o nome; não escrever "WPF" (só a
  empresa quando for outra).
- **Apresentação / 1ª conversa:** o contexto marca "PRIMEIRA CONVERSA" (quem
  nunca mandou mensagem) e diz o que o Carinha acompanha pra pessoa. Gestão
  de projetos pra todos; **e-mails e reuniões só pra quem tem os seus
  ligados** — hoje o Gmail e o Read AI são os da Karina (admin), então pros
  outros ele não promete isso. Trocar = `acompanhaEmailsReunioes` em
  `tratarMensagem`.
- **Avisos pra Karina sobre os outros:** "Da equipe (de Isabela, não seu) —
  Projeto acabou de atrasar…"; entregável com tarefa dela: "Entregável com N
  tarefa(s) sua(s) vence…". O Haiku dos avisos tem regra pra escrever "o
  projeto X, da Isabela…", nunca "seu".
- **Resumo de emergência (Claude fora):** só as linhas da pessoa (antes o
  admin via as da equipe como "seu"); sem "WPF".
- **Verificação:** 24 testes novos com o cenário do print + 41 dos avisos +
  28 dos Workers. A resposta final do Claude real só dá pra conferir no
  WhatsApp (a chave fica no Cloudflare).

---

## 2026-09-22 — Tasks: botão de contexto antes da setinha

Pedido da Karina (print), aprovado ("pode").

- **O que mudou:** nas linhas de Meta e Projeto a ordem ficou 📄 contexto →
  setinha ▶ → ícone da categoria → nome (em 21/09 tinha ido pra depois do
  ícone; ela queria antes da setinha).
- **Onde:** `index.html`, `renderTaskRow` (Tasks 2): `contextoBtnMarkup(t)`
  antes do `.tasks2-toggle`.
- **Verificação:** teste de ordem atualizado (12/12) + presença (18) +
  login (36).

---

## 2026-09-21 (14ª) — Presença: quem está na Dash e onde

Pedido da Karina ("como nas planilhas do Sheets"), aprovado com as duas
partes ("faz ambos").

- **Bolinhas:** cada pessoa com a Dash aberta aparece como bolinha com as
  iniciais e cor fixa (Karina roxo, Isabela rosa, Leonardo verde, Roberto
  laranja), na **barra lateral, acima do Sair** — no topo ela cobria o
  botão Mapa/Planilha do CRM. No mouse: nome e onde está ("Tasks", "Tasks
  (CBTH)", "CRM › Planilha", "CRM › Mapa", "Slack", "Forms"). Parada há 5
  min ou com a aba em segundo plano: apagadinha "(ausente)". Duas abas da
  mesma pessoa = uma bolinha. Fechou: some. A própria pessoa não se vê.
- **Na tabela:** na Tasks e na planilha do CRM, a célula em que a pessoa
  clicou/está editando ganha borda na cor dela e etiqueta com o nome (só pra
  quem está na mesma empresa). Segue a pessoa e sobrevive aos redesenhos da
  tabela (observador que repinta).
- **Como:** Supabase Realtime **Presence**, canal privado `wpf-presenca`;
  nada é gravado em tabela. Regras em `realtime.messages`
  (`sql/2026-09-21_presenca.sql`): só logado + na lista de acesso entra,
  vê e anuncia. Se o canal falhar, a Dash segue normal (só não mostra).
  `sbCliente` (cliente completo) passou a ficar guardado; `sbAuth` segue
  igual.
- **Onde:** `index.html` — CSS `#presenca-bolhas`, `.presenca-*`; bloco JS
  "PRESENÇA" no fim do script; `iniciarPresenca()` no `concluirLogin`.
- **Verificação:** 18 testes com duas pessoas ao mesmo tempo no Chromium
  (canal simulado): bolinhas, cor, sem a própria, célula certa, borda,
  sobrevive a redesenho, acompanha troca de linha, troca de aba, CRM,
  ausente/volta, duas abas = 1 bolinha, saída + 36 do login + 12 de 21/09.
  O canal real do Supabase não é alcançável daqui: 1ª conferência é com a
  equipe usando.

---

## 2026-09-21 (13ª) — Cancelado em cascata, CRM, menu e robô sem **

Aprovado por Karina ("perfeito / isso / Members 2 vira CRM / de resto pode
fazer"). Daily Digest: cancelado por ela no Google (21/09).

- **Tasks — Cancelled em cascata:** se TODAS as linhas abaixo estão
  Cancelled, a de cima também fica (Objetivo, Meta, Projeto e Entregável
  com linhas). Basta uma não cancelada pra voltar ao cálculo normal. Antes
  aparecia "Not Started". (`STATUS_CALCULADO` ganhou "Cancelled";
  `computeRollupStatus`.)
- **Ícone da Tasks no menu:** o alvo, igual ao ícone de Objetivo.
- **Botão de contexto:** antes do nome da Meta/Projeto (logo depois do
  ícone da categoria), não mais depois.
- **Members → CRM:** tudo o que a aba Members tinha por país foi pra
  planilha do CRM (`sql/2026-09-21_members_para_crm.sql`): colunas novas
  Principais torneios (22 países), Trading (6), Rede social (1), Website
  (0), Mídia ativa (21), Campeão nacional (22), Seleção nacional (3),
  Representante feminina (3) — 48 países com algo. Status já tinham sido
  copiados em 16/09 (conferido: batem com a regra da época; Needed/Not
  Started ficaram de fora de propósito). Social (análise de links) estava
  vazia. Pará (único estado do Brasil com dados) não tem lugar numa planilha
  por país e ficou só no banco.
- **Menu:** Members e Committee saíram (CSS, como em 16/09); dados antigos
  (`federations`, `committee`, estados…) continuam na nuvem como segurança;
  código fica pro item de limpeza. **Members 2 agora se chama CRM** (menu e
  robô). O nome técnico continua `members2`.
- **Robô:** `paraWhats` converte o Markdown do Claude pro WhatsApp em todo
  envio (`**x**` → `*x*`, `### título` → `*título*`, `__x__`, `~~x~~`) —
  sobravam asteriscos na tela. Textos do robô dizem "CRM" (entende "Members
  2" como sinônimo).
- **Verificação:** 12 testes novos no Chromium (menu, ícone, cascata do
  Cancelled, posição do botão, colunas e valores no CRM) + 36 do login + 41
  do robô + 28 dos Workers + 8 casos da conversão de asteriscos.

---

## 2026-09-21 (12ª) — Robô: avisos curtos, só o pertinente, botões que agem

Pedido da Karina depois do 1º aviso real (19h05: mensagem enorme com 27
entregáveis listados, sem dizer a empresa, Deadline sem urgência, botões sem
ação). Proposta aprovada ("de resto tá ótimo"), com um ajuste dela: **não**
escrever [WPF]/[CBTH] — presume-se WPF; só se diz a empresa quando não é.

- **O que vira aviso (`detectarAvisos`):** atraso só quando **acabou de
  acontecer** (fim nos últimos 2 dias úteis; atraso antigo fica pra reunião
  de segunda); entregável só se vence **hoje ou amanhã** com 3+ tarefas
  abertas; Meta/Projeto de outra pessoa (admin) só se acabou de atrasar, ou
  vence hoje/amanhã com 3+ abertas; o que está dentro de um assunto já
  avisado não vira outro assunto (projeto atrasado = 1 aviso com a contagem).
  Linha nova atribuída continua.
- **Segunda-feira:** assuntos da Dash não viram aviso (marcados `via =
  'segunda'`, não acumulam pra terça). E-mail, reunião, sistema e recado vão.
- **Formato (`mandarAvisos`, `escreverAvisos`):** 1 assunto por mensagem,
  até 3 linhas, no máximo 2 por rodada (o resto espera, se ainda valer);
  várias linhas da pessoa no mesmo entregável viram 1 assunto; ordem:
  sistema › recado › e-mail urgente › vence hoje/amanhã › acabou de atrasar
  › linha nova › e-mail › reunião. Empresa só quando não é WPF ("na CBTH").
  O Haiku escreve só o texto; os botões são do código.
- **Botões (amarrados à mensagem tocada, coluna nova `aviso_chave`):**
  linha de outra pessoa → **Ver detalhes · Falar com X · Já vi, deixa
  comigo** (vários donos: "Avisar responsáveis"; só admin fala com outros);
  linha da própria pessoa → **Ver detalhes · Mudar prazo · Já vi**.
  Ver detalhes = lista sem Claude (atrasadas primeiro, até 12). Falar com X =
  rascunho (Haiku) + [Enviar] [Cancelar]; se a Karina escrever outro texto,
  ele vira o recado; só sai depois do Enviar. Chega como "📌 Recado de
  Karina: …" com Ver detalhes / Já vi; conversa fechada → modelo aprovado
  (`aviso_dash`) e o recado entra no "Ver agora". Já vi, deixa comigo =
  aquele assunto não volta, nem piorando. Mudar prazo = vai pra conversa
  normal com o pedido pronto.
- **Onde:** `worker/whatsapp-bridge.js` (bloco "Avisos (regras revistas em
  21/09)" e botões em `tratarMensagem`); `sql/2026-09-21_robo_aviso_chave.sql`.
- **Verificação:** 41 testes de ponta a ponta com banco, WhatsApp e Claude
  simulados (regras, agrupamento, limite de 2, botões, recado com janela
  aberta e fechada, Ver agora, Já vi, Mudar prazo, segunda) + 28 dos
  Workers. Um bug achado e corrigido nos testes (recado reescrito).

---

## 2026-09-21 (11ª) — Login de verdade na Dash + fechar o que estava aberto

Aprovado por Karina (plano de segurança completo, "aprovo"; troca "agora";
passo sem volta depois de testar: "testei tudo e está ótimo").

- **Pente-fino (só leitura):** Supabase (políticas, logs), os 5 Workers da
  conta Cloudflare, `index.html` e todo o histórico do repo. Nenhum segredo
  vazado no git. Abertos: Dash (anon lia/gravava tudo, senhas em texto puro
  em `users` **e** nos retratos de `historicoGeral`), `wpf_forms`,
  `wpf_form_responses`, `wpf_slack_messages` sem RLS; Worker
  `yellow-smoke-f7d6` (atalho aberto pra API da Anthropic); Worker antigo
  `wpf-whatsapp-webhook` (`/send` aberto, webhook sem assinatura); rotas da
  Dash no `wpf-slack-bridge` abertas; Daily Digest (Apps Script "qualquer
  pessoa") lendo a Dash com a chave anon.
- **Dash (commit `da89060`):** login por e-mail/senha pelo Supabase Auth
  (supabase-js 2.116.0 via jsdelivr, só pro login); troca obrigatória no 1º
  acesso (mín. 8); sessão fica ao recarregar; nada é lido antes do login;
  sessão antiga (`wpf_auth_session`) não vale mais. Toda chamada ao banco e
  aos Workers vai com o token de quem entrou (`tokenFresco`,
  `headersLogado`, `headersWorker`). Senhas nunca mais: `ensureUserDefaults`
  e toda gravação de usuários tiram `password`; retratos do histórico
  também; a rotina `migrateOrphanAssigneesToUsers` criava usuários com
  "wpf2026" — tirado.
- **Banco (`sql/2026-09-21_login_1_regras.sql`):** tabela `wpf_acesso`
  (e-mail, login, nome, papel, `precisa_trocar_senha`) com os 4; funções
  `wpf_tem_acesso`, `wpf_meu_acesso`, `wpf_senha_trocada` (security
  definer, só `authenticated`). `wpf_dashboard_data` e `wpf_slack_messages`
  só pra equipe logada; formulários: público vê só publicado e só **envia**
  resposta (pra formulário publicado); equipe faz tudo. Conferido com papéis
  simulados: anônimo não lê/grava; logado fora da lista não lê; Karina lê as
  22 seções. Os 3 erros do advisor sumiram.
- **Senhas antigas apagadas** (`sql/2026-09-21_login_2_apagar_senhas.sql`),
  depois do OK da Karina: 0 de 22 seções com `password`.
- **Workers:** `wpf-slack-bridge` agora está no repo (`worker-slack/`,
  publicado pelo Actions); `/notify`, `/backfill`, `/channels`, `/users`
  exigem login (confere o token com `wpf_tem_acesso`); `/events` segue só
  com a assinatura do Slack. Robô: rota `/enviar` removida (ninguém usava).
  Karina apagou `wpf-whatsapp-webhook` e `yellow-smoke-f7d6`.
- **IA da Social desligada** (pedido da Karina): `IA_SOCIAL_LIGADA = false`;
  o painel mostra o nível já salvo e o botão virou "Salvar" (guarda só os
  links, rede pelo endereço, sem mexer nos números).
- **Leonardo:** "Leonardo Martins" → "Leonardo Cavarge" em toda a Dash (488
  ocorrências, inclusive históricos), igual ao robô
  (`sql/2026-09-21_leonardo_cavarge.sql`).
- **Verificação:** 36 testes da Dash no Chromium (Supabase e Workers
  simulados) + 28 dos Workers; `index.html` no ar = testado (sha256
  `55042335…`), Pages `built`, deploys dos 2 Workers `success`.
- **Volta (só servia antes do passo 2):** `sql/2026-09-21_login_volta.sql`.

---

## 2026-09-21 (10ª) — Auditoria de segurança + robô vira "Carinha"

Pedido da Karina: "verifica tudo e arruma o que precisar"; nome "Carinha",
masculino.

- **Achados críticos:**
  1. **Dash aberta:** `wpf_dashboard_data` tem políticas "qualquer um lê,
     insere e atualiza" pra anon; a chave anon está no site e o repo é
     **público**. Seção `users` guarda as **senhas dos 4 em texto puro**.
     `wpf_slack_messages`, `wpf_forms`, `wpf_form_responses` estão **sem
     RLS**. → Correção = login de verdade (Supabase Auth), aprovada; fica
     pra sessão dedicada (ver Prox Passos).
  2. **Webhook do WhatsApp sem assinatura:** qualquer um com o endereço do
     robô podia se passar por alguém da equipe e mandar "sim". → Corrigido:
     o robô confere `X-Hub-Signature-256` com `META_APP_SECRET` (segredo
     criado pela Karina no Cloudflare). Sem o segredo, recusa tudo.
  3. **Token do GitHub** nas instruções do projeto → Karina gerou um novo
     (fine-grained, só `karinabupp/wpf`, Contents + Workflows) e revogou o
     antigo em 21/09. Sessões novas usam o novo.
- **Corrigido agora:** política de leitura anon de
  `wpf_whatsapp_statuses` apagada (RLS ligado); telefone da Karina saiu do
  código público (agora `wpf_agente_config.gmail_dono`); textos que o robô
  grava na Dash (nome, contexto, partner, colunas) sem `<` `>`.
- **Carinha:** se apresenta como Carinha, masculino, e diz que "cuida da
  gestão do trabalho pra você poder ficar tranquila/o", sem falar de abas.
- **Publicação:** com o token antigo revogado, esta sessão não conseguiu
  dar push; a Karina subiu `worker/whatsapp-bridge.js` pela interface do
  GitHub (commit "Robô: assinatura da Meta e Carinha") e o robô respondeu
  como Carinha às 18h04 → assinatura funcionando. A versão com a
  apresentação nova também foi subida por ela junto com estes docs.
- **Verificação:** 209 testes (webhook sem assinatura/errada/sem segredo
  recusado; HTML removido; Carinha; e-mail sem dono configurado não avisa
  ninguém).

---

## 2026-09-21 (9ª) — Script do Gmail funcionando

- **Diagnóstico:** a caixa da Karina não usa abas → `category:primary`
  voltava vazio. Script passou a buscar `in:inbox` (filtros de newsletter/
  automático mantidos). Commit `853aca0`.
- **Formulário do site** (`info@worldpokerfederation.org`) liberado
  (`SEMPRE_PASSA`), a pedido da Karina — antes era barrado como automático.
  Commit `80e64df`.
- **Verificação real:** e-mail "teste 2 - certo" chegou ao robô às 15h51
  e foi classificado corretamente como "não importante" (sem aviso).
- Karina precisa aplicar as duas mudanças no script dela (repo tem a
  versão atual, sem o token).

---

## 2026-09-21 (8ª) — Avisos de e-mail trancados só pra Karina

Pedido da Karina ("tranca isso no código").

- **O que mudou (Worker, commit `a1313da`):** aviso de e-mail é criado
  **só** pro número da Karina (`DONO_GMAIL_TEL`), sem exceção — não depende
  mais de "admin" nem do campo "todos" (removido da triagem). A mensagem
  pode citar quem da equipe também está no Para/Cc, deixando claro que não
  foram avisados. "Muito importante" imediato também só pra ela.
- **Substitui** a regra da entrada (7ª) de avisar outros no Para/Cc.
- **Verificação:** 202 testes (inclui: equipe no Para/Cc não recebe nada;
  outro admin não recebe; nenhuma mensagem sai pra outro número).
- Script do Gmail reinstalado pela Karina na conta do trabalho (21/09).

---

## 2026-09-21 (7ª) — Robô faz triagem do Gmail da Karina

Aprovado por Karina ("pode"), com as regras dela (ver Prox Passos de 21/09).

- **Worker (commit `5cb3d28`):** rota `POST /gmail` (header
  `x-gmail-token` = `wpf_agente_config.gmail_token`). Guarda cada e-mail em
  `wpf_agente_emails` (trecho de 600 caracteres), Haiku classifica em lote
  (até 15): `muito` / `sim` / `nao` + `todos` + resumo, com candidatos da
  Tasks de contexto; conteúdo tratado só como dado. `sim`/`muito` → aviso
  `email|<id>` (ou `email|sem_resposta|<thread>`) pra Karina; se `todos` e a
  Karina está no Para/Cc, também pra quem da equipe está no Para/Cc, dizendo
  quem mais recebeu (Karina em Cco → só ela). `muito` vai na hora (janela
  aberta, 7h–22h), fora do limite de 3.
- **Script do Google:** `worker/gmail-script.gs` (no repo sem o token).
  De hora em hora: e-mails novos da caixa Principal desde a instalação,
  sem newsletter/automático/no-reply/Read AI; conversas paradas sem
  resposta há 3 dias úteis (uma vez cada). Se o robô falhar, não avança e
  tenta de novo.
- **Verificação:** 202 testes no robô + 8 do script com Gmail simulado.
- **Pendente:** Karina instalar o script em script.google.com.

---

## 2026-09-21 (6ª) — Robô lê as reuniões do Read AI

Aprovado por Karina (caminho grátis; "3 dias funciona"; "o que fazemos agora").

- **Descoberta:** webhook do Read AI é só no plano pago, mas a **API pública
  (open beta) vale pra todos os planos**. OAuth 2.1, access token de 10 min,
  refresh token que gira a cada uso. Plano Free: 5 relatórios/mês, 1h/reunião.
- **O que mudou (Worker, commit `6c7be64`):**
  - Página `/readai/conectar?c=<convite>`: registra o cliente OAuth (1 vez),
    mostra Client ID/Secret e o passo a passo em `api.read.ai/oauth/ui`;
    a Karina cola o "Copy Command" e o robô troca por tokens. Convite de uso
    único, guardado em `wpf_agente_config` (`readai_convite`).
  - De hora em hora (cron `5 * * * *`, antes da rodada proativa): renova o
    token, busca reuniões que começaram **depois da conexão**
    (`readai_desde`), com `summary` e `action_items`. Espera até 6h pelo
    relatório; depois marca `sem_relatorio`.
  - Compara os itens de ação com a Tasks: o código acha até 3 candidatos por
    item; o Haiku decide o que falta (ignora trivial) e devolve JSON. O que
    falta vira aviso `reuniao|<id>|<n>` só pra admin, com lugar provável;
    entregue no check-in/aviso com [Criar tarefa] [Já existe] [Ignorar].
  - Ferramenta `buscar_reunioes` na conversa (quem não participou não vê).
  - Se a cadeia de tokens quebrar: avisa a Karina com link novo.
- **Supabase:** `wpf_agente_config`, `wpf_agente_reunioes`, coluna `email`
  em `wpf_agente_pessoas` (preenchida pros 4).
- **Verificação:** 188 testes (troca de código, renovação girando o token,
  só reuniões novas, espera relatório, comparação, aviso só admin, não
  reprocessa, entrega com opções, busca por participante, reconexão).
- **Pendente:** Karina abrir o link de conexão (convite vale 2 dias);
  depois, a parte do Gmail (script do Google).

---

## 2026-09-21 (5ª) — Robô mantém a conversa viva (check-in diário)

Aprovado por Karina (ligar pra todos; até 3 avisos/dia fora o check-in;
sem nada no fim de semana). Substitui a lógica de envio da entrada (4ª).

- **Ideia (dela):** todo mundo manda um "oi" pro robô uma vez; depois o
  robô mantém a janela de 24h aberta (mensagem livre e grátis). Só a
  resposta da pessoa renova a janela, então o check-in pede um toque.
- **O que mudou (Worker, commit `6c11ccf`):**
  - **Check-in 9h25 (dias úteis):** com assunto, o Haiku escreve; sem
    nada, o código manda "Bom dia, X! Nada em aberto hoje pra você. Do seu
    lado, tem algo?" com [Tudo certo] [Tenho algo] — custo zero. Tocar
    *Tudo certo* → 👍 do código; *Tenho algo* → "Manda aí 🙂" (sem Claude).
  - **Durante o dia** (de hora em hora, 9h30–21h, dias úteis): assunto
    novo com janela aberta é avisado na hora; máx. 3 por dia.
  - **Resgate:** janela fechando em até 75 min e nada nas últimas 3h →
    check-in antes de fechar (saudação conforme a hora). Máx. 2 check-ins/dia.
  - **Janela fechada** (ex. segunda): com assunto → template `aviso_dash`
    (1/dia) + *Ver agora*; sem assunto → não manda.
  - **Fim de semana:** nada.
  - Coluna nova `tipo_proativa` (checkin / aviso / template /
    aviso_detalhe) em `wpf_whatsapp_messages`.
  - `proativo = true` pra Karina, Isabela, Leonardo e Roberto.
- **Template:** Karina enviou `aviso_dash` pra análise da Meta em 21/09
  (Utility, pt_BR, "Oi {{1}}! Separei {{2}} da Dash pra você dar uma
  olhada." + quick reply "Ver agora").
- **Verificação:** 167 testes (check-in vazio e com assunto, 1 por dia,
  respostas de um toque sem Claude, aviso na hora, espera o check-in antes
  das 9h30, limite de 3, resgate, template/Ver agora/recusado, madrugada,
  fim de semana, régua de 3 tarefas).

---

## 2026-09-21 (4ª) — Robô avisa por conta própria

Aprovado por Karina (regras: sem mensagem diária, só quando precisa;
9h25; régua de 3 tarefas abertas; várias mensagens só se necessário;
se precisar em dias seguidos, tentar dentro da janela de 24h).

- **O que mudou (Worker, commit `5cc4591`):**
  - **Agendamento** (`wrangler.toml` `[triggers]`): `25 12 * * 1-5`
    (9h25 SP, dias úteis) e `5 * * * *` (de hora em hora, resgate).
  - **O que vira aviso** (decidido em código, sem Claude): linha da pessoa
    que virou Late; entregável vencendo em até 3 dias com **3+ tarefas
    abertas** (avisa quem tem tarefa aberta dentro, e a Karina); linha
    nova atribuída; pra Karina, Entregável/Projeto/Meta de outra pessoa em
    Late ou Deadline. Cada assunto uma vez (volta só se piorar, ex.
    Deadline → Late). Na 1ª rodada de cada pessoa tudo o que já existe
    vira "base" — conta a partir de agora. Pendente que se resolve antes
    do aviso sai da fila.
  - **Como manda:** às 9h25, janela aberta → Haiku escreve (1 mensagem;
    até 3 se for muito/complexo), com opções clicáveis; janela fechada →
    template `aviso_dash` ("Oi {{1}}, tenho {{2}} da Dash…" + botão *Ver
    agora*), 1 por dia; tocar *Ver agora* manda o detalhe. De hora em hora
    (8h–21h SP): se há pendente e a janela vai fechar em até 75 min, manda
    antes de fechar. Máx. 2 mensagens por conta própria por dia. Se a
    pessoa conversar antes, os pendentes entram na resposta e saem da fila.
  - **Quem recebe:** coluna nova `proativo` em `wpf_agente_pessoas` (só a
    Karina ligada por enquanto) + `recebe_avisos` (SAIR/VOLTAR).
- **Supabase:** tabela `wpf_agente_avisos` (RLS, sem política); colunas
  `proativo` (pessoas) e `proativa` (mensagens).
- **Pendente da Karina:** criar o template `aviso_dash` no WhatsApp
  Manager. Até ser aprovado, com a janela fechada o aviso fica esperando
  (o envio recusado é só registrado no log).
- **Verificação:** 162 testes (base silenciosa, janela aberta/fechada,
  template e parâmetros, Ver agora, template recusado, resolvido some,
  resgate, madrugada, régua de 3, 2 mensagens, limite de 2/dia, conversa
  zera pendente, sem Claude manda lista crua).

---

## 2026-09-21 (3ª) — Robô: respostas como opções clicáveis

Aprovado por Karina ("pode").

- **O que mudou (Worker, commit `d9a4451`):**
  - **Confirmações** vêm com botões *Sim* / *Não* (montados pelo código).
    Tocar chega como "Sim" e grava igual a digitar.
  - **Perguntas do robô** trazem as respostas prováveis como opções: o
    Claude termina com `[[opções: A | B | C]]` e o código transforma em
    **botões** (até 3, ≤ 20 caracteres), **lista** "Ver opções" (até 10,
    ≤ 24) ou, se não couber (texto > 1.024 ou opção longa), **texto com
    opções numeradas** — responder "2" vira o texto da opção 2. Se a Meta
    recusar o formato interativo, cai no numerado.
  - Opções oferecidas ficam na coluna nova `opcoes` (jsonb) de
    `wpf_whatsapp_messages` e no corpo gravado (`[opções: …]`), pro
    Claude ver o que ofereceu.
- **Custo:** grátis no WhatsApp (dentro da janela de 24h, como texto). No
  Claude, ~130 tokens a mais de instrução por mensagem + as opções na
  saída (~0,02 centavo). Mensagem comum medida: ~2,5 mil tokens.
- **Verificação:** 134 testes (formato de botão e lista da Meta, toque no
  botão e na lista, número, plano B quando a Meta recusa, texto longo,
  sem pergunta = sem botões).

---

## 2026-09-21 (2ª) — Contexto em Meta/Projeto + robô só com o que pede ação

Aprovado por Karina (regras 1–4 "ok", contexto "ok", robô escrever no
contexto "ok, mas robô também pode propor").

### Dash — aba Tasks (WPF e CBTH, mesmo código)
- **O que mudou:** ícone discreto (nota, opacidade 0,16; 0,38 quando já
  tem texto) logo depois do nome, **só em Meta e Projeto**. Clicar abre uma
  caixinha pra escrever o contexto; salva sozinho ao fechar (clicar fora,
  ×, Esc). Guarda em `t.contexto`, sobe pra nuvem como qualquer edição.
  Texto vazio remove o campo. Se a linha deixar de ser Meta/Projeto, o
  texto fica guardado e só some da tela.
- **Onde:** `index.html`, só dentro do bloco Tasks: CSS
  `tasks2-contexto-*` e `#tasks2-contexto-painel`; `contextoBtnMarkup`,
  `abrirContextoPainel`, `fecharContextoPainel` (antes de
  `contarMetasEProjetos`); botão no `renderTaskRow` depois de
  `metaProgressoMarkup`; listener junto do da pontuação; clique fora no
  mesmo `document` click do painel de pontuação. 117 linhas inseridas,
  nenhuma removida.
- **Verificação:** JS válido, CSS 1240/1240. 35 testes no Chromium
  headless (WPF e CBTH): ícone só em Meta/Projeto, discreto, abre, foca,
  salva ao clicar fora, Backspace não mexe na tabela, Esc salva, clicar de
  novo fecha, abrir sem escrever não cria campo, apagar remove, sem
  seleção azul, sem erro de página, trocar categoria esconde sem apagar.

### Robô (Worker)
- **Novidades só com ação:** cada mensagem leva só o que pede ação de quem
  fala (linha dela criada/atribuída/mudou/virou Late ou Deadline), desde a
  conversa anterior, uma vez cada. Pra Karina também: Entregável, Projeto
  ou Meta de qualquer pessoa que acabou de virar Late ou Deadline. Mudanças
  alheias e Members 2 não entram. Filtro em código (`mudancasDesde`).
- **Panorama só quando pedem:** saiu o resumo automático da 1ª mensagem
  do dia; virou a ferramenta `resumo_alertas`.
- **Contexto:** busca mostra o contexto de Meta/Projeto (200 caracteres);
  olhar uma linha traz o contexto dela e das Metas/Projetos acima; análise
  geral traz todos (400). Ferramenta nova `propor_contexto` (acrescentar
  ou substituir) — o robô usa quando pedem e também **oferece sozinho**
  quando a pessoa conta algo relevante. Mesmo fluxo: propõe → "sim" →
  grava → auditoria (`acao = contexto`).
- **Correção:** o robô escrevia "Pronto!" antes do "sim" (só a palavra;
  nada era gravado antes). Instrução reforçada e o código tira
  "pronto/feito/atualizei…" do começo de qualquer proposta.
- **Verificação:** 102 testes. Tamanho com Dash de 1.000 linhas: mensagem
  comum ~2,4 mil tokens; panorama pedido ~4,5 mil; análise geral ~37,6 mil.
- **Consumo real do 1º teste (21/09, antes desta mudança):** 4,9 mil,
  7,9 mil e 10,1 mil tokens de entrada no Haiku.

**Publicação:** commit `08cde78` (Dash + Worker). Worker publicado pelo
robô; sha256 do `index.html` no repo = `cfa30819fe5e588a…`.

---

## 2026-09-21 — Agente de Gestão: modo conversacional econômico no ar

Aprovado por Karina ("pode subir tudo"), com as decisões dela sobre custo.

- **O que mudou (Worker `wpf-whatsapp-bridge`, publicado pelo robô,
  commit `8c503b5`):** o eco saiu; entrou o agente conversacional.
  - **Escopo:** só a aba **Tasks** (seções `tasks2*`) e a **Members 2**
    (`members2*`), de todas as empresas (WPF, CBTH e as que entrarem).
    Nenhuma outra aba é lida.
  - **Economia:** o Claude não recebe a Dash inteira. A cada mensagem vão
    só as **últimas modificações** desde a mensagem anterior da pessoa
    (retrato em `wpf_agente_snapshot`), o **resumo de alertas** só na 1ª
    mensagem do dia, as últimas **6** mensagens e as instruções. O resto
    ele busca com as ferramentas `buscar` / `buscar_members`.
  - **Modelos:** **Haiku 4.5** atende; ele pode subir pro **Sonnet 5**
    (`chamar_sonnet`) em tarefa que precise — limite 10/dia por pessoa.
    **Análise geral** (Dash inteira, `analise_geral`) só no Sonnet,
    **1 por dia por pessoa**. Respostas curtas a médias (max 500 tokens).
  - **Edição:** Tasks (status, datas, nome, criar linha) e **Members 2**
    (status por quadro, tipo Observador/Afiliado, partner, colunas da
    planilha; Avisos Gerais protegido). Sempre: propõe → "sim" → código
    grava com `updated_at` novo e conflito resolvido relendo → auditoria.
    Members 2 só pra admin.
  - **Consumo:** cada resposta grava `modelo`, `tokens_entrada`,
    `tokens_saida`, `tokens_cache` e `analise_geral` em
    `wpf_whatsapp_messages`.
- **Supabase:** tabela nova `wpf_agente_snapshot` (RLS, sem política);
  colunas de consumo em `wpf_whatsapp_messages`.
- **Versão intermediária (não usada):** às 12:20 foi publicada uma versão
  que mandava a Dash inteira (e outras abas) a cada mensagem; nenhuma
  mensagem passou por ela. Substituída às 12:39 por esta.
- **Verificação:** 85 testes com Meta/Supabase/Claude simulados. Tamanho
  medido com Dash de 1.000 linhas + 250 países: mensagem comum **~1,9 mil
  tokens** (~2 mil com 5 mudanças), 1ª do dia **~4 mil**, análise geral
  **~37 mil**. Parte fixa ~1,8 mil tokens — abaixo do mínimo de cache do
  Haiku, então o cache só deve atuar no Sonnet.
- **Por quê:** Karina achou a versão que lia tudo cara demais.

---

## 2026-09-18 (2ª) — Worker do WhatsApp no repo + publicação automática

Aprovado por Karina ("robo deploy: pode"; "pode apagar essa regra").

- **O que mudou:**
  1. **Código do Worker no repo:** `worker/whatsapp-bridge.js` (o mesmo eco
     que já estava no ar) e `worker/wrangler.toml` (`name =
     "wpf-whatsapp-bridge"`, `keep_vars = true`).
  2. **Publicação automática:** `.github/workflows/deploy-worker.yml`
     (GitHub Actions, `cloudflare/wrangler-action@v3` com Wrangler 4).
     Roda a cada push que mexa em `worker/**` e também manualmente
     (workflow_dispatch). Usa os segredos do repo `CLOUDFLARE_API_TOKEN`
     (modelo "Edit Cloudflare Workers") e `CLOUDFLARE_ACCOUNT_ID`, criados
     pela Karina. Os segredos do Worker (WhatsApp, Supabase, Anthropic)
     ficam no Cloudflare e não são tocados pelo deploy.
  3. **Supabase:** apagada a política "Allow read for anon" de
     `wpf_whatsapp_messages`, que deixava qualquer um com a chave pública
     (a do `index.html`) ler todas as mensagens. A Dash não lê essa tabela;
     o Worker usa a secret key.
- **Onde:** repo `karinabupp/wpf` (`worker/`, `.github/workflows/`);
  Supabase "operation dashboard".
- **Por quê:** o conector do Cloudflare só lê; com o robô, o Claude publica
  o Worker sozinho (com OK da Karina) e o código fica versionado.
- **Pedras no caminho, pra não repetir:** 1ª falha = segredo ainda não
  criado ("necessary to set a CLOUDFLARE_API_TOKEN"); 2ª = Account ID
  errado (erro **7003** "Could not route… object identifier is invalid").
  O Account ID certo é o trecho logo depois de `dash.cloudflare.com/` na
  barra de endereço. "Re-run" repete o commit antigo; pra pegar o arquivo
  do robô atualizado, disparar execução nova. O log do Actions não abre de
  dentro da sessão (host de logs bloqueado) — pedir print à Karina,
  expandindo "Running Wrangler Commands".
- **Verificação:** execução `35386099511` com sucesso; código lido de volta
  pelo conector do Cloudflare = o do repo; "oi" pelo WhatsApp → gravado
  `in` e `out` no Supabase às 16:36 (segredos intactos).

---

## 2026-09-18 — Agente de Gestão: tabelas de pendência e auditoria

Aprovado por Karina ("pode"), dentro do desenho do modo conversacional.

- **O que mudou (Supabase, "operation dashboard"):**
  1. `wpf_agente_pessoas` ganhou a coluna `admin` (boolean, padrão false);
     só a Karina está marcada como admin.
  2. Tabela nova `wpf_agente_pendencias`: mudança proposta pelo agente
     esperando o "sim" (`acao` jsonb, `resumo`, `status` aguardando /
     confirmada / cancelada / expirada / falhou, `expira_em` = +2h).
  3. Tabela nova `wpf_agente_auditoria`: quem pediu, seção, linha, ação,
     `antes`/`depois`, ligação com a pendência.
  Ambas com RLS ligado e sem política (só o Worker, com a secret key,
  acessa). Migração `agente_pendencias_auditoria_admin`, só acrescenta.
- **Changelog de 17/09 corrigido:** o Worker no ar é o de eco, não o de
  palavra-chave (ver a entrada de 17/09).
- **Por quê:** base do modo conversacional — o agente propõe, o "sim" da
  pessoa executa, e toda mudança fica registrada.
- **Decisões da Karina (18/09):** o agente lê **todas** as empresas da Dash
  (toda seção `tasks2*`: WPF, CBTH e a terceira que vai entrar); modelo
  **Sonnet**; código do Worker vai ser guardado no repo em
  `worker/whatsapp-bridge.js`.
- **Verificação:** colunas e RLS conferidos por consulta; Karina é a única
  com `admin = true`.

---

## 2026-09-17 (2ª) — Agente de Gestão no WhatsApp: infraestrutura de pé

Sessão de montagem do agente que conversa pelo WhatsApp e age sobre a Dash.
Nada do dashboard (`index.html`) foi alterado, fora a página de privacidade.

- **O que foi criado:**
  1. **App na Meta:** "Agente Gestão", App ID `1138081025211466`, publicado
     (sai do modo desenvolvimento, senão só chegam webhooks de teste).
  2. **Número do robô:** `+55 11 97261-7434` (eSIM dedicado, não usar no app
     do WhatsApp), Phone Number ID `1414890888363584`, WhatsApp Business
     Account ID `1758272028835115`. Token **permanente** gerado e guardado
     pela Karina; PIN de 6 dígitos do registro também.
  3. **Worker no Cloudflare:** `wpf-whatsapp-bridge`, em
     `https://wpf-whatsapp-bridge.worldpokerfederation.workers.dev`.
     Rotas: `GET /webhook` (verificação da Meta), `POST /webhook` (mensagem
     recebida: grava e responde), `POST /enviar` (envio, protegido pelo
     header `x-agente-token`). Segredos: `WHATSAPP_VERIFY_TOKEN`,
     `WHATSAPP_TOKEN`, `WHATSAPP_PHONE_ID`, `SUPABASE_URL`,
     `SUPABASE_SERVICE_KEY`, `ANTHROPIC_API_KEY`.
  4. **Supabase** (mesmo projeto da Dash, "operation dashboard"):
     `wpf_whatsapp_messages` (já existia; ganhou índice único parcial em
     `wa_message_id`) e `wpf_agente_pessoas` (nova: telefone → nome exato na
     Tasks, apelidos, `recebe_avisos`), ambas com RLS e sem política
     pública — só o Worker, com a secret key, acessa.
  5. **`privacy.html`** no repo `karinabupp/wpf` (commit `bcaf686`), exigida
     pela Meta pra publicar o app:
     `https://karinabupp.github.io/wpf/privacy.html`. Responsável é o
     "Agente de Gestão", sem citar empresa (decisão da Karina); bilíngue;
     contato `karinabupp@gmail.com`; opt-out por "SAIR".
- **Estado do agente hoje:** ~~responde por palavra-chave…~~ **Corrigido em
  18/09:** o que ficou publicado no Cloudflare é o Worker de **eco** (grava a
  mensagem e responde "Recebi: …"), conferido lendo o código direto do
  Cloudflare. A versão por palavra-chave (minhas tarefas, atrasadas,
  vencendo, o time, SAIR/VOLTAR, Claude reescrevendo o texto) foi escrita
  na conversa mas **nunca foi publicada**.
- **Pedras no caminho, pra não repetir:**
  - **Número de teste da Meta não serve**: é sempre +1 (EUA) e a Meta bloqueia
    mensagens entre países envolvendo o Brasil (erro **130497**). Só número
    +55 próprio funciona pra falar com a equipe no Brasil.
  - Mensagem real só chega no webhook com o app **publicado**, com o campo
    **messages** assinado em Webhook fields → Whatsapp Business Account, e
    com **Subscribe webhooks** ligado no card do número.
  - No Supabase a antiga `service_role` agora se chama **secret key**
    (`sb_secret_...`); a publishable não grava (RLS).
  - Erro 401 `code:190` no envio = token do WhatsApp vencido (os do painel
    duram 24h) — usar o permanente, via usuário do sistema.
- **Por quê:** pedido da Karina — um agente que acompanhe as tarefas por
  WhatsApp e atualize a Dash a partir da conversa.
- **Verificação:** mensagem enviada do celular chegou no Worker, foi gravada
  no Supabase (`in`) e respondida (`out`), com as duas linhas conferidas na
  tabela.
- **Publicação:** só `privacy.html` foi ao repo (`52bd13e..bcaf686`). O
  código do Worker vive no Cloudflare, não no GitHub.

---

## 2026-09-17 — Members 2: Lead do Membros - Federações volta ao amarelo claro

Aprovado por Karina ("pode", incluindo publicar).

- **O que mudou:** o Lead do quadro Membros - Federações voltou de
  `#eeb98f` (laranja queimado clarinho, de 16/09) para o amarelo claro
  anterior `#e7d09d`. Aplicado uma vez, com marca nova
  `migracaoCorLead: "2026-09-17-lead-amarelo"` (substitui a do laranja);
  `PALETA_AZUL` atualizada. Membro, Negociação, Abertura, selos e pop-up
  iguais.
- **Onde:** `index.html`, Members 2: `PALETA_AZUL`, `MIGRACAO_LEAD_ID` e
  `migrarCorLead`.
- **Por quê:** Karina preferiu o amarelinho anterior.
- **Verificação:** 5 testes (quadro no estado publicado com a marca do
  laranja volta pro amarelo; outras cores iguais; mapa pinta Lead de
  amarelo claro; roda uma vez só; sem erro). Regressão: pop-up 25/25, avisos
  22/22, cópia de status 22/22, menu 10/10, filtro 14/14, sync 38/38,
  fumaça nas 7 abas.
- **Publicação:** push direto `ec0bd99..52bd13e` em `main`. sha256 num
  clone novo = `2dcf32a2…2ab2b6`, igual ao testado; GitHub Pages `built` em
  `52bd13e` (17:27 UTC).

---

## 2026-09-16 (6ª) — Members 2: selo clicável com pop-up editável das tarefas + Lead laranja

Aprovado por Karina: pop-up mostra só as tarefas do número; não precisa levar
até a Tasks, mas precisa permitir editar.

- **O que mudou:**
  1. **Número virou selo** tipo "mensagem não lida": retângulo branco de
     cantos arredondados, número preto, sombra leve; alarga com 2+ dígitos.
  2. **Clicar no selo abre um pop-up** (clicar no país continua abrindo o
     painel). Título com país e status; só as tarefas do número (Urgência:
     Late + Deadline; Atenção: Deadline), Late primeiro, depois por Fim;
     caminho da tarefa em cinza. **Editável:** nome (Enter ou sair do campo
     grava), status, início, fim, adicionar/remover responsáveis. A lista é
     fixada ao abrir: tarefa que deixa de contar fica, esmaecida e marcada
     "resolvida", até fechar. Título, mapa, número e legenda acompanham na
     hora. Fecha no ×, Esc ou clicando fora.
  3. **Regras iguais às da tabela** via `tasks2Bridge.editar`: status à mão
     apaga a memória do Deadline automático (Deadline à mão fica); datas
     recalculam `autoSyncLateStatuses` e `syncStatusCalculados` (níveis de
     cima); grava por `saveTasksData` (nuvem + Avisos Gerais). Como na
     tabela, **Late não sai sozinho de Late ao adiar a data** — é preciso
     trocar o status.
  4. **Lead do Membros - Federações** em `#eeb98f` (laranja queimado
     clarinho), uma vez só com marca `migracaoCorLead`; `PALETA_AZUL`
     atualizada. Demais cores iguais.
- **Onde:** `index.html`. Tasks 2: `tasks2Bridge` ganhou `statusOptions`,
  `usuarios`, `tarefa`, `caminho`, `editar`. Members 2: `avisosDasTasks2`
  guarda `lateIds`/`deadlineIds`; selos em `renderWorldMap2`; bloco
  "Pop-up das tarefas do numero" (`abrirPopupAvisos2`, `renderPopupAvisos2`,
  `montarPopupAvisos2`) logo depois de `atualizarAvisos2`, que também
  refaz o pop-up aberto (menos com um campo dele em foco); `migrarCorLead`;
  CSS `.avisos2-selo*` e `#avisos2-popup*`.
- **Por quê:** pedido da Karina — agir nas tarefas direto do mapa.
- **Verificação:** JS válido, CSS 1230/1230. 25 testes pela interface:
  selo branco/preto arredondado; clique abre o pop-up e não o painel;
  título e só as tarefas do número, Late primeiro; caminho; editar nome;
  adicionar e remover responsáveis; adiar Fim grava e mantém Late (regra da
  tabela); trocar status tira de Late; "resolvida" continua na lista; mapa,
  número e título acompanham; Done deixa o país OK sem número; Deadline à
  mão fica; tudo na nuvem; entregável de cima recalculado; Esc, clique fora
  e × fecham; aba Tasks mostra a edição; Lead `#eeb98f` e demais cores
  iguais; sem erro de página. Regressão: avisos 22/22, cópia de status
  22/22, menu 10/10, filtro 14/14, sync 38/38, fumaça nas 7 abas.
- **Publicação:** aprovada por Karina ("pode"). Push direto:
  `3fb542b..ec0bd99` em `main`. sha256 num clone novo = `8676afc5…b23b`,
  igual ao testado; GitHub Pages `built` em `ec0bd99` (17/09, 17:21 UTC).

---

## 2026-09-16 (5ª) — Members 2: Avisos Gerais automático pela Tasks + cores do Membros - Federações

Aprovado por Karina: (a) Membro fica verde como o OK; (b) país só com
tarefas Done fica verde; (c) vale também pra CBTH.

- **O que mudou:**
  1. **Avisos Gerais calculado da Tasks** (WPF e CBTH): **Urgência**
     (laranja) se o país tem tarefa Late; **Atenção** (amarelo) se não tem
     Late mas tem Deadline; **OK** (verde) se tem tarefa e nenhuma em
     Deadline/Late (só Done também é OK); sem tarefa, sem cor. Conta só
     linhas **sem nada embaixo** (o status dos níveis de cima só repete o
     de baixo); país da própria linha ou da linha de cima mais próxima que
     tiver; **Cancelled** não conta. Status escolhidos à mão continuam no
     dado, só não aparecem.
  2. **Número em cima do país**: Atenção mostra as Deadline; Urgência
     mostra Late + Deadline; OK não mostra. Fica no meio da maior parte do
     território (país com mais de uma parte).
  3. **Só leitura** no quadro Avisos Gerais: seletor do painel e coluna da
     planilha desabilitados, com dica "Calculado a partir das tarefas da
     aba Tasks"; salvar o painel não grava o calculado por cima. Legenda
     conta pelo calculado.
  4. **Atualiza sozinho**: ao abrir a Members 2, quando a Tasks salva e
     quando tarefas chegam de outro PC (`membros2Bridge.atualizarAvisos`,
     chamado de `saveTasksData` e de `tasks2Bridge.apply`).
  5. **Cores do Membros - Federações (WPF)**: Membro = cor do OK do Avisos
     Gerais, Negociação = cor da Atenção, Lead = essa cor 45% mais clara
     (`#e7d09d` com as cores atuais), Abertura igual. Aplicado uma vez
     (marca `migracaoCores` no quadro, que passa a `coresCustom`), lendo as
     cores atuais do Avisos Gerais; `PALETA_AZUL` atualizada pra navegador
     novo. Quadro de federações da CBTH e os outros quadros não mudaram.
- **Onde:** `index.html`, bloco Members 2: `PALETA_AZUL`; bloco "Avisos
  Gerais automatico" logo depois de `fillFor2` (`avisosDasTasks2`,
  `statusExibido2`, `atualizarAvisos2`); números em `renderWorldMap2`;
  `renderLegend2`; `selectCountry2` e botão Salvar; `valorDaCelula` e
  `celulaMarkup` da planilha; `membros2Bridge.atualizarAvisos`;
  `migrarCoresFederacoes` (roda depois da cópia de status); CSS
  `.avisos2-numero`. Bloco Tasks 2: `saveTasksData` e `tasks2Bridge.apply`
  avisam a Members 2.
- **Por quê:** pedido da Karina — Avisos Gerais refletir as tarefas e as
  cores dos pipelines conversarem.
- **Verificação:** JS válido. 22 testes (WPF e CBTH): Late+Deadline →
  Urgência com número 2; 2 Deadline → Atenção 2; tarefa com país próprio
  dentro de entregável de outro país conta pro próprio; em dia e só Done →
  OK sem número; só Cancelled → sem cor; status manual some; números em cima
  do próprio país, inclusive Angola (2 partes); legenda; painel e planilha
  só leitura e sem gravar por cima; cores novas e outros quadros intactos;
  tarefa resolvida em outro PC atualiza ao vivo; prazo vencido na Tasks
  aparece ao abrir a Members 2; CBTH por estado e sem troca de cor no quadro
  dela; sem erro de página. Regressão: cópia de status 22/22, menu 10/10,
  filtro 14/14, sync 38/38, fumaça nas 7 abas.
- **Publicação:** aprovada por Karina ("pode"). Push direto:
  `27b6ea2..3fb542b` em `main`. sha256 num clone novo = `4d9a0610…41b8`,
  igual ao testado; GitHub Pages `built` em `3fb542b` (22:00 UTC).

---

## 2026-09-16 (4ª) — Members 2: status "Abertura" e cópia dos status da Members

Aprovado por Karina, com a decisão (a): sobrescrever o que já houvesse na
Members 2 com o status vindo da Members.

- **O que mudou:**
  1. **Status novo "Abertura"** no quadro **Membros - Federações**, na ordem
     Lead → Negociação → Abertura → Membro (Membro precisa ser o último:
     é ele que libera "Tipo de membro"). Cor `#4a8ad0`, entre a da
     Negociação e a do Membro. `garantirAbertura()` coloca o status no
     load e sempre que os quadros chegam da nuvem.
  2. **Cópia única dos status** da Members (`countryData`) pro quadro
     Membros - Federações: Contacting → Lead, Negotiation → Negociação,
     Opening → Abertura, Member → Membro, e **Ireland** (Documents) →
     Abertura. Sobrescreve o status que já existisse na Members 2 pros
     países cobertos. Parceiro da Members 2 fica; parceiro da Members não é
     copiado; "Tipo de membro" é mantido em quem continua Membro e zerado em
     quem sai de Membro. Não mexe em países em Not Started, Needed ou
     Documents (fora a Ireland), nem em países que só existem na Members 2,
     nem nos outros quadros. **A Members não muda.**
  - **Como roda:** a sessão não alcança o Supabase, então a cópia está no
    código. Roda **uma vez no total**: no primeiro navegador que abrir
    depois da publicação, só depois de a nuvem carregar de verdade
    (`cloudCarregou`). Grava a marca `migracaoMembers: "2026-09-16"` no
    quadro, que sobe pra nuvem com os status; nenhum outro computador ou
    refresh repete. Ao terminar, mostra um aviso no canto com quantos
    países foram pra cada status. O histórico geral guarda uma versão antes
    de enviar.
- **Onde:** `index.html`, bloco Members 2: `PALETA_AZUL`,
  `DEFAULT_BOARDS_WPF` (quadro federacoes), `garantirAbertura` antes de
  `saveBoards2()` inicial, `membros2Bridge.apply`, bloco novo
  `migrarStatusDaMembers`/`avisarMigracao` antes do logo da Members 2.
- **Por quê:** pedido da Karina — levar o pipeline da Members pro da
  Members 2.
- **Verificação:** JS válido. 22 testes: Abertura na posição certa, com
  cor; os 4 mapeamentos; Ireland; Documents/Needed/Not Started de fora;
  sobrescreve mantendo parceiro; país só da Members 2 intacto; Tipo de
  membro mantido; outros quadros e a Members intactos; marca gravada; aviso
  com o resumo; seletor e legenda mostram Abertura (inclusive com o quadro
  já aberto na hora da cópia); "Tipo de membro" só em Membro; outro
  computador e refresh não repetem mesmo com a Members mudando depois; sem
  erro de página. Regressão: menu 10/10, filtro 14/14, sync 38/38, fumaça
  nas 7 abas.
- **Publicação:** aprovada por Karina ("pode"). Push direto:
  `e1944c4..27b6ea2` em `main`. sha256 num clone novo = `3361c473…7548`,
  igual ao testado; GitHub Pages `built` em `27b6ea2` (21:22 UTC). A cópia
  roda no primeiro navegador que abrir depois do F5.

---

## 2026-09-16 (3ª) — Menu enxuto: Tasks 2 vira "Tasks"; Geral, Goals, Tasks original e Settings saem

Aprovado por Karina com as decisões dela: (a) ocultar em vez de apagar o
código; (b) Settings some de vez, sem atalho; (c) remover o "criar task"
do Slack; (d) tirar "(rascunho)" da Members 2.

- **O que mudou:**
  1. **Menu** só com Tasks, Members, Members 2, Committee, Slack, Forms (e
     Sair). `#nav-geral`, `#nav-goals`, `#nav-tasks` e `#nav-settings`
     escondidos por CSS, como já era o `#nav-marketing`. **Views, código e
     dados continuam** no arquivo e na nuvem — as metas automáticas da Tasks
     leem os KPIs de Marketing em `goalsData`. Voltar uma aba = tirar o id
     da regra CSS.
  2. **Tasks 2 agora se chama "Tasks"** no menu; Members 2 perdeu o
     "(rascunho)". Só os rótulos mudaram: ids, chaves de localStorage e
     seções da nuvem (`tasks2`, `members2`) são os mesmos.
  3. **A Dash abre na Tasks** (antes Geral). A view já vem visível e o botão
     ativo; semear/desenhar espera a primeira carga da nuvem
     (`initialCloudLoadPromise`), pra não semear de dado de exemplo.
     Colab que caísse em Settings agora vai pra Tasks (antes Goals).
  4. **Slack:** o card "Tasks do Slack" (formulário + lista, que gravava na
     Tasks original) foi escondido inteiro, não só o botão — sem a Tasks
     original, o formulário e a lista não serviam pra nada. Código mantido.
  5. **Rodapé com a nuvem fora do ar:** mostrava "Salvando na nuvem…" pra
     sempre, porque a Tasks agora salva ajustes ao desenhar na abertura.
     Enquanto a primeira carga não deu certo, mostra "Carregando" ou "Não
     foi possível sincronizar" (`cloudCargaFalhou`). Nada é enviado nesse
     estado, como antes.
- **Onde:** `index.html`: CSS ao lado de `#nav-marketing`; tooltips de
  `#nav-tasks2`/`#nav-members2`; classes `active`/`hidden` de `nav-geral`,
  `nav-tasks2`, `geral-view`, `tasks2-view`; bounce do colab em
  `applyRolePermissions`; bloco novo no fim da IIFE da Tasks 2 (antes do
  reset); `enviarAgora`/`loadFromCloud` (rodapé).
- **Consequências a saber:** sem Settings, não há tela pra criar/editar
  usuários e senhas, baixar/restaurar backup ou mudar a URL do Daily Digest.
  Sem Goals, ninguém atualiza os números de Marketing que as metas
  automáticas usam — elas ficam no último valor. Ambos no Prox Passos.
- **Por quê:** pedido da Karina — deixar só as abas em uso.
- **Verificação:** JS válido. 10 testes novos (menu exato; nomes; abre na
  Tasks com dados da nuvem mesmo com a nuvem lenta; meta automática ainda
  lê o KPI da Goals — 12345/20000; percorrer todas as abas e voltar; Slack
  sem o card; Settings invisível; navegador novo abre direto na Tasks; sem
  erro de página). Filtro 14/14, sync 38/38 (três testes do sync usavam
  dados inválidos — linha de topo sem tipo com status "Done" — que o
  desenho da Tasks, agora visível, corrige; ajustados pra dados válidos. A
  versão publicada também passa 38/38 com os testes ajustados), junta 12/12,
  fumaça nas 7 abas sem erro.
- **Publicação:** aprovada por Karina ("pode"). Push direto:
  `53fb32c..e1944c4` em `main`. sha256 num clone novo = `33f8fdee…8607`,
  igual ao testado; GitHub Pages `built` em `e1944c4` (20:28 UTC).

---

## 2026-09-16 (2ª) — Tasks 2: filtro mostra as linhas fechadas

Aprovado por Karina ("pode").

- **O que mudou:** ao aplicar, trocar ou adicionar um filtro, **todas as
  linhas começam fechadas** (antes abria tudo o que o filtro achou). Aparecem
  só as linhas do topo que têm resultado dentro; a pessoa abre nível por
  nível, e ao abrir só aparecem os filhos que batem com o filtro. Continua
  igual: abrir/fechar com filtro, edição e atualização de outro PC não mexem
  no aberto/fechado, limpar filtro volta ao estado anterior, @menção e "+"
  abrem o caminho.
- **Onde:** `index.html`, Tasks 2, `renderTasksTable`:
  `tasksExpandedFiltro = new Set()` no lugar de `new Set(idsFiltrados)`, e o
  comentário acima de `tasksExpandedFiltro`.
- **Por quê:** pedido da Karina — filtrar sem expandir tudo.
- **Verificação:** JS válido. Testes do filtro reescritos pro comportamento
  novo (14/14 pela interface: começa fechado, abrir mostra só o que bate,
  abre até as tarefas, fecha, edição e atualização de outro PC não mexem,
  limpar volta, refiltrar e mudar filtro fecham de novo, duas áreas). Sync
  38/38.
- **Publicação:** aprovada por Karina ("pode publicar"). Push direto:
  `06e64b8..53fb32c` em `main`. sha256 num clone novo = `40420d9f…ac3e`,
  igual ao testado; GitHub Pages `built` em `53fb32c` (19:18 UTC).

---

## 2026-09-16 — Tasks 2: abrir e fechar linhas com filtro ativo

Aprovado por Karina ("pode seguir") depois de ver o diagnóstico.

- **Problema relatado:** ao filtrar (principalmente por Área), as linhas
  apareciam todas abertas e a setinha não fechava.
- **Causa:** em `renderTaskRow`, com filtro ativo, toda linha com filhos era
  adicionada a `tasksExpanded` **a cada redesenho**. Clicar na setinha
  fechava, redesenhava e reabria na hora. Efeito colateral: essas aberturas
  ficavam gravadas, então ao limpar o filtro a tabela continuava toda aberta.
- **O que mudou:** com filtro ativo, o abrir/fechar usa uma lista própria
  (`tasksExpandedFiltro`). Ela é preenchida com tudo o que o filtro achou
  **só quando o filtro muda** (comparando `assinaturaDosFiltros()`); depois
  a setinha abre e fecha normalmente, e redesenhos (edição, atualização
  vinda de outro PC) não reabrem nada. Ao limpar o filtro, volta a lista de
  antes (`tasksExpanded`), intacta. Trocar ou adicionar um filtro abre tudo
  de novo. Setinha, ir para linha mencionada, soltar linha dentro de outra
  e "+" de nova linha passam por `linhasAbertas()`, que devolve a lista que
  vale no momento. Vale para todos os filtros.
- **Onde:** `index.html`, só dentro do bloco Tasks 2: logo depois de
  `let idsFiltrados`, início do `renderTasksTable`, `renderTaskRow`,
  handler de `.tasks2-toggle`, `irParaLinhaMencionada`, drop de arraste e
  botão "add". Verificado: tudo fora do bloco Tasks 2 é idêntico ao `main`.
  O bug do "Colar aqui" (`tasksExpanded[alvo.id] = true`) não foi mexido.
- **Por quê:** pedido da Karina — precisa conseguir abrir e fechar com
  filtro.
- **Verificação:** JS válido. 14 testes pela interface (menu de Área de
  verdade, cliques nas setinhas): filtro abre tudo; setinha fecha em dois
  níveis e reabre mantendo o filho fechado; editar nome com filtro não
  reabre; atualização de outro PC não reabre; limpar filtro volta ao estado
  anterior; filtrar de novo e adicionar área reabrem; aba Tasks original ok;
  sem erro de página. **Contraprova:** o mesmo teste contra o `main` falha
  em 6 itens. Os 38 testes do sync de 15/09 continuam passando.
- **Publicação:** aprovada por Karina ("pode publicar"). Push direto:
  `1aacd4c..06e64b8` em `main`. sha256 num clone novo = `d8eba116…7698`,
  igual ao testado; GitHub Pages `built` em `06e64b8` (18:15 UTC).
  **Não confirmado** se `operations.worldpokerfederation.workers.dev`
  recebe essa atualização (ver Prox Passos).

---

## 2026-09-15 — Sincronização entre computadores (atualização ao vivo e fim da perda no refresh)

Aprovado por Karina ("segue com os itens de 1 a 4") depois de ver o
diagnóstico.

- **Problema relatado:** o que uma pessoa escrevia num PC demorava (ou não
  chegava) no outro; e editar, dar refresh e ver a informação sumir.
- **Causas encontradas:**
  1. A dash lia a nuvem **só ao abrir a página** (`loadFromCloud` uma vez).
  2. Quem ganhava era decidido por `wpf_data_revision`, um **contador de
     cada navegador**. Um PC com contador alto (ex. 500) ignorava a edição
     de um PC com contador baixo (ex. 41) no refresh e ainda reenviava os
     dados velhos por cima — era isso que apagava as informações.
  3. Todo envio mandava o **dashboard inteiro**, então uma edição num PC
     desatualizado sobrescrevia o que os outros tinham feito em qualquer aba.
- **O que mudou:**
  1. **Atualização automática:** a cada 15s, ao voltar pra janela e ao sair
     de um campo, a dash consulta só `section,updated_at` e baixa apenas as
     seções que mudaram. Não aplica enquanto a pessoa está com um campo em
     foco ou com o mouse apertado (arrastando/selecionando); aplica assim
     que ela sai. Históricos não entram na atualização ao vivo.
  2. **Refresh:** o contador deixou de decidir. Editar marca "pendente"
     (`wpf_cloud_pending_v1`); a nuvem confirma e desmarca. No refresh, as
     seções editadas aqui e não enviadas vão pelo envio (com junta); todo
     o resto vem da nuvem. Sem pendente, a nuvem sempre ganha.
  3. **Só envia as seções que mudaram**, comparando com a "base" (impressão
     digital do que este navegador sabe que está na nuvem, guardada em
     `wpf_cloud_base_v1` + carimbos em `wpf_cloud_stamps_v1`).
  4. **Junta antes de enviar:** se outra pessoa gravou a mesma seção desde
     a última leitura, junta campo a campo, linhas pelo `id` (usuários pelo
     `username`, federações pelo nome do país), inclusive subtasks
     aninhadas. Regras: o lado que mudou em relação à base ganha; mesmo
     campo da mesma linha nos dois lados → fica o deste navegador; linha
     apagada de um lado e editada do outro não some; linha movida aqui e
     editada lá fica uma só, no lugar novo, com as duas edições; a ordem
     vem de quem reordenou. Rodapé mostra "juntado com alterações de outro
     computador".
  - **Proteções extras:** nada é enviado antes de a primeira carga da
    nuvem dar certo (a inicialização chama `scheduleCloudSave` ~5 vezes ao
    semear dados de exemplo — com a nuvem lenta, isso podia subir exemplo
    por cima). Se a carga falhar, tenta de novo a cada 15s. Primeira
    abertura com o código novo: a nuvem ganha, e o estado do navegador vira
    versão em Settings (se ele já tinha edições).
  - **Restaurar versão, restaurar backup e importar arquivo** usam
    `scheduleCloudSave({ forcar: true })`: substituem em vez de juntar.
  - `saveUsersListNow` continua lançando erro quando o envio falha
    (`pushAllSectionsToCloud` virou apelido de `enviarParaNuvem({ lancarErro: true })`).
  - Rodapé: estados novos `merged` e `updated`.
- **Onde:** `index.html`, bloco "SINCRONIZACAO COM A NUVEM" no lugar de
  `pushAllSectionsToCloud` / `loadFromCloud` / `scheduleCloudSave`
  (`arvoreDe`, `juntarSecao`, `juntarNo`, `removerDuplicados`,
  `enviarParaNuvem`/`enviarAgora`, `loadFromCloud`,
  `buscarAtualizacoesDaNuvem`, `usuarioOcupado`, `aplicarDaNuvem`);
  `setCloudStatus`; `restaurarVersaoGeral`, `restaurarBackupArquivo`,
  import de arquivo; `saveUsersListNow`; comentário do `REVISION_KEY`.
  `applyAllData`, `collectAllData` e as pontes da Tasks 2 e Members 2 não
  foram alteradas. Nenhuma mudança de tabela no Supabase.
- **Por quê:** pedido da Karina — dados não aparecendo rápido no outro PC e
  sumindo depois do refresh.
- **Verificação:** JS válido, CSS 1201/1201. 12 testes unitários da junta
  (Node) + 38 testes com **dois navegadores independentes** (localStorage
  separados) contra um Supabase falso, com Chromium e d3/topojson/chart.js
  servidos do `node_modules`: contador 500 × 3 no refresh; atualização sem
  refresh (chamada direta e esperando o relógio de 15s); refresh logo após
  digitar; PC desatualizado editando outra aba não envia federações; linhas
  diferentes, mesma linha com campos diferentes, linha nova + apagada;
  campo em foco não é atropelado; migração com localStorage velho; restaurar
  versão; salvar usuário na hora; Supabase que carimba a hora sozinho (não
  fica rebaixando/reenviando); nuvem lenta na abertura (exemplo não sobe);
  nuvem fora do ar que volta; edição real pela tela da Tasks 2 nos dois PCs
  + refresh. Fumaça nas 11 abas do nav sem erro de página.
- **Publicação:** aprovada por Karina ("pode"). Push direto desta sessão:
  `7b718a8..1aacd4c` em `main`. Conferido: sha256 do `index.html` num clone
  novo = `516c5d37…c6e9`, igual ao testado; GitHub Pages `built` no commit
  `1aacd4c` (19:56 UTC). Todos precisam dar refresh na Dash.
- **Observação:** o commit `7b718a8` ("CPC and AdWords spend become
  automatic metas too", 11/09 22:01 UTC) foi publicado por outra sessão
  sem entrada neste Changelog.

---

## 2026-09-11 (3ª sessão) — Tasks 2: Responsável automático (menos Meta)

Aprovado por Karina: Objetivo mostra a árvore toda; pode substituir o que
estava escolhido à mão.

- **O que mudou:** Objetivo, Projeto e Entregável **com algo dentro** passam
  a mostrar como Responsável todo mundo que é responsável em qualquer linha
  abaixo (árvore inteira, sem repetir, pulando linhas Cancelled e o que
  está dentro delas). **Meta continua escolhida à mão**, e os nomes dela
  contam pro Objetivo acima. Linha sem nada dentro continua editável.
  A célula calculada fica só leitura (sem + e ×), recolhida em "Nome +N"
  com a lista toda no tooltip. Arraste e colar pulam essa célula.
- **Efeito nos dados:** o responsável escolhido à mão nessas linhas foi
  **substituído** pelo calculado (aprovado). A versão anterior fica no
  histórico de versões do Tasks 2.
- **Onde:** `index.html`, bloco Tasks 2: `responsavelIsAuto`,
  `computeRollupResponsaveis` (ao lado de `statusIsAuto`), cálculo no mesmo
  passo de baixo pra cima de `syncStatusCalculados`, `responsavelAutoMarkup`
  (ao lado de `assigneeCellMarkup`), regra nova em `podeReceber`, CSS
  `tasks2-assignee-auto*`.
- **Por quê:** pedido da Karina — o Responsável dos níveis de cima refletir
  o que está embaixo, igual ao status.
- **Verificação:** JS válido, CSS 1201/1201. 11 testes novos (entregável,
  projeto e objetivo calculados; meta manual; linhas vazias editáveis; sem
  + e sem alça na célula calculada; "Karina Bupp +3"; tirar alguém da
  tarefa some do entregável e do objetivo; colar na tarefa recalcula o
  entregável; colar no entregável calculado é ignorado) + as 29 + 35
  anteriores continuam passando.
- **Publicação:** Karina subiu o `index.html` pelo GitHub — commit
  `4edaea3`. Conferido: sha256 no repo = `b0b475d9…28e5`, igual ao
  entregue. As 4 mudanças de 11/09 estão no ar.

---

## 2026-09-11 (2ª sessão) — Tasks 2: status Deadline, On Hold laranja e seleção estilo Notion

Aprovado por Karina ("Pode fazer") depois de ver o plano.

### 1. Status
- **On Hold** passou de amarelo pra **laranja** (fundo `#fde6d2`, texto
  `#8a3b0c`, ícone `#e06b12`).
- **Deadline**, status novo em **amarelo** (as cores antigas do On Hold),
  entre In Progress e Late: Not Started · In Progress · Deadline · Late ·
  Done · On Hold · Cancelled.
- **Automático** em tarefa e entregável quando o Fim está entre **hoje e
  hoje+3** (`DIAS_DEADLINE = 3`), se não estiver Done, Cancelled ou Late. O
  status de antes fica em `t.statusAntesDeadline`: se o Fim for adiado pra
  fora da janela (ou apagado), a linha volta ao status anterior. Quando a
  data passa, vira Late como antes. Escolher status à mão (select, arraste
  ou colar) apaga essa memória, então um Deadline escolhido à mão fica.
- **Rollup:** Objetivo/Meta/Projeto mostram Deadline se houver Deadline em
  qualquer nível abaixo (`temDeadlineAbaixo`), com Late tendo prioridade.

### 2. Selecionar, copiar, colar, apagar e desfazer (como no Notion)
- Apertar numa célula e arrastar até outra deixa o retângulo **azul**
  (`tasks2-cell-faixa`). Shift+clique estende. Clique simples continua
  editando; arrastar dentro do nome continua selecionando texto.
- **Ctrl/Cmd+C** copia a área azul (ou a célula com o cursor) em formato de
  planilha (TSV) — cola também no Excel/Sheets/Notion. Com texto
  selecionado dentro do nome, é cópia de texto normal.
- **Ctrl/Cmd+V** cola na área azul ou na célula com o cursor. Se a área for
  maior que o copiado, repete (1 linha copiada enche 5). Texto vindo de
  fora é lido por coluna (status, datas ISO ou dd/mm/aaaa, usuários, áreas
  e países conhecidos). Cada valor só entra na coluna dele (datas podem
  trocar entre Início e Fim); status/datas calculados são pulados.
- **Delete/Backspace** apaga a área azul (status nunca fica vazio).
- **Ctrl/Cmd+Z** desfaz o último colar, apagar ou arraste (até 20 passos).
  Enquanto digita no nome, Ctrl+Z e Delete continuam sendo do texto.
- Os seletores nativos (Status/Área/País) agora abrem no mouseup via
  `showPicker()`, pra dar pra começar um arraste em cima deles.

- **Onde:** `index.html`, só dentro do bloco Tasks 2: `STATUS_ICON_COLORS`,
  `TASK_STATUS_OPTIONS`, `TASK_STATUS_COLORS`, `STATUS_CALCULADO`,
  `computeRollupStatus`, `autoSyncLateStatuses`, os handlers de troca de
  status; bloco novo "Seleção com o mouse…" logo depois do fill handle;
  `aplicarFaixa()` no fim do `renderTasksTable`; snapshot de desfazer no
  mouseup do arraste; CSS `tasks2-cell-faixa` / `tasks2-selecionando`. A aba
  Tasks original (e o Slack/digest, que usam as tasks originais) não foram
  tocados.
- **Por quê:** pedidos da Karina — cor do On Hold, aviso de prazo curto e
  preencher a tabela copiando e colando como no Notion.
- **Verificação:** JS válido, CSS 1198/1198. 35 testes novos no Chromium
  headless com mouse e teclado de verdade (Deadline automático, limite de 3
  dias, Done ignorado, cores, ordem, rollup, adiar → volta, data passou →
  Late, Deadline manual fica; seleção, Ctrl+C/V com clipboard real, colar 1
  linha em 4, calculado protegido, Delete, Ctrl+Z, Esc, cópia pelo cursor,
  texto selecionado no nome, colar texto externo no nome, arrastar dentro
  do nome, colar de fora, data dd/mm/aaaa, Shift+clique, clique no Status
  ainda abre o seletor) + os 29 da 1ª sessão continuam passando.
- **Publicação:** commit local `fa35e1b` (em cima de `54c0b9a`, que está em
  cima de `a943bd5`). Push segue bloqueado nesta sessão; `index.html`
  (sha256 `3f8c85f0…eb27`) entregue pra upload manual — **substitui** o
  arquivo da 1ª sessão de 11/09 e já contém as mudanças dele.

---

## 2026-09-11 — Tasks 2: arrastar pra baixo (célula, várias células, linha inteira)

Aprovado por Karina, com as decisões dela em cada ponto.

- **O que mudou:**
  1. **Uma célula, em todas as colunas.** O quadradinho aparece ao **passar
     o mouse** em Nome, Status, Início, Fim, Responsável, Área e País. Antes
     só aparecia com o cursor dentro de Nome/Status/datas; em Área e País ele
     existia mas nunca ficava visível, e Responsável não tinha quadradinho.
  2. **Várias células da mesma linha.** **Ctrl/Cmd + clique** marca a célula
     (contorno azul). Arrastar o quadradinho de qualquer célula marcada leva
     todas juntas. Esc ou um clique normal limpa as marcas.
  3. **Linha inteira.** Com **uma** linha marcada no checkbox, aparece um
     quadradinho na célula do checkbox. Arrastar copia Nome, Status, Início,
     Fim, Responsável, Área e País. **Tipo fica de fora** de propósito, porque
     trocar a categoria mexe na hierarquia.
- **Regras:** o arraste sempre **sobrescreve** (não cria linhas; pra isso
  existe o Copiar/Colar). Responsável **substitui**, e cada linha ganha a
  própria cópia da lista. Status e datas calculados (níveis de agrupamento
  com filhos) são pulados. O pré-visual azul usa a mesma regra
  (`podeReceber`), então só pinta o que vai mudar de fato.
- **Mudança de comportamento (aprovada):** Ctrl/Cmd + clique numa **célula**
  deixou de selecionar a linha. Pra selecionar linhas agora é pelo checkbox,
  ou com Ctrl/Cmd + clique na coluna do checkbox ou dos botões + / 🗑.
- **Conflito resolvido:** outra sessão publicou às 16:05 o commit `a943bd5`
  com outra versão do mesmo pedido (clicar no quadradinho marcava a coluna;
  quadradinho de linha fixo na coluna de ações). Karina escolheu publicar
  esta versão por cima. O commit `54c0b9a` substitui a lógica do `a943bd5`
  sem apagar o histórico.
- **Onde:** `index.html`, só dentro do Tasks 2: CSS `tasks2-fill-*`,
  `tasks2-cell-marcada`, `tasks2-fill-handle-linha`; `data-fill-field` nas
  células de `renderTaskRow`; quadradinho novo em Responsável e na célula
  do checkbox; o bloco "Fill handle" reescrito (`CAMPOS_ARRASTAVEIS`,
  `campoEditavel`, `podeReceber`, `celulasMarcadas`, `aplicarMarcasCelulas`);
  o clique com Ctrl/Cmd na linha ignora células com campo. A aba Tasks
  original não foi tocada.
- **Por quê:** pedido da Karina, pra preencher a tabela como numa planilha.
- **Verificação:** JS válido (`node --check`), chaves CSS balanceadas
  (1196/1196), 29 testes no Chromium headless com o mouse de verdade:
  quadradinho visível no hover nas 7 colunas; célula única (País,
  Responsável, Status); 4 células marcadas descendo juntas sem mexer em
  Nome/Status; linhas calculadas ficam fora do pré-visual; linha inteira
  (14 células) inclusive Nome; com 2 linhas marcadas o quadradinho de linha
  some; Ctrl/Cmd + clique no checkbox ainda seleciona a linha; Ctrl/Cmd +
  clique em Responsável não expande a lista; nenhum erro de página.
- **Publicação:** o push **foi bloqueado** nesta sessão (`karinabupp/wpf is
  not in this session's authorized repository set`). O `index.html`
  (sha256 `40478cd1…02bd`) foi entregue pra upload manual. Ver "Prox Passos".

---

## 2026-09-01 — Coluna Projeto: gerenciador (renomear/excluir) e chip cinza

Duas mudanças na coluna **Projeto** da aba **Tasks 2** (rascunho isolado).
Ambas aprovadas por Karina antes da execução.

### 1. Painel "Gerenciar projetos"

- **O que mudou:** até então a coluna Projeto só sabia **criar** (`+ Novo
  projeto…`). Agora o `<select>` tem também `⚙ Gerenciar projetos…` — que
  aparece só quando já existe pelo menos um projeto — e abre um painel
  sobreposto com a lista completa. Em cada linha do painel: nome editável,
  a contagem de uso ("em 7 linhas" / "sem uso") e um botão de excluir.

- **Decisões da Karina:** painel separado em vez de lápis/lixeira dentro da
  lista suspensa (mantém o `<select>` nativo, que funciona melhor no
  celular); e exclusão que **avisa e limpa** as linhas, em vez de bloquear
  enquanto o projeto estiver em uso.

- **Comportamento:**
  - **Renomear** salva no blur e no Enter; Esc cancela a edição. Nome vazio
    ou só espaços **mantém o nome anterior** em vez de gravar "".
  - **Excluir em dois cliques**, mesmo padrão do botão "Recarregar do
    original": o primeiro clique vira `Excluir? · 7 linhas`, o segundo
    confirma. Desarma sozinho em 5s ou ao clicar em qualquer outro ponto do
    painel. **De propósito não usa `window.confirm`** — caixa de diálogo
    nativa trava a página inteira.
  - Excluir limpa `t.projetoLink` em **todas** as linhas que usavam o
    projeto, recursivamente nas subtasks, antes de remover da lista. Sem
    isso a linha ficaria apontando pra um id inexistente e voltaria a herdar
    da linha de cima sem querer.
  - Painel fecha no ×, no Esc e clicando no fundo. Ao fechar, redesenha a
    tabela (nomes e vínculos podem ter mudado).

- **Onde:** `index.html`, repo `karinabupp/wpf`. Cinco pontos de alteração:
  1. Bloco CSS `tasks2-projmodal-*` antes de `</style>` (`z-index: 900`, de
     propósito abaixo do `#login-gate-backdrop`, que é 1000).
  2. `const GERENCIAR_PROJETOS = "__gerenciar__";` ao lado de
     `NOVO_PROJETO`.
  3. Nova `<option>` condicional em `projetoCellMarkup`.
  4. Ramo novo no handler de `change` do `.tasks2-proj-select`, **antes** do
     `findTaskById` — "gerenciar" não é um projeto, então abre o painel e
     devolve o select ao valor anterior via `renderTasksTable()`.
  5. Bloco JS "Gerenciador de projetos" no fim da IIFE, antes do reset:
     `contarUsosProjeto`, `renomearProjeto`, `excluirProjeto`,
     `montarGerenciadorProjetos`, `abrirGerenciadorProjetos`,
     `fecharGerenciadorProjetos`, `desarmarExclusaoProjeto`.

### 2. Chip do projeto em cinza único

- **O que mudou:** `tomDoProjeto()` passou a devolver sempre
  `PROJETO_CINZA = { bg: "#e8e6dc", text: "#5d5c55" }` em vez de puxar da
  fila `PROJETO_TONS` (8 tons de roxo). Todos os projetos saem no mesmo
  cinza; a distinção entre eles fica só pelo nome.
- **`PROJETO_TONS` e o campo `p.tom` foram mantidos** de propósito: os
  projetos já gravados têm esse campo, e manter a fila deixa a volta para as
  cores a um replace de distância.
- Como a cor deixou de distinguir projeto, a bolinha de tom que existia no
  painel foi removida antes de chegar ao ar.
- **Por quê:** pedido da Karina — o roxo por projeto poluía a tabela.

### Isolamento (segue valendo)

Tudo dentro da IIFE do Tasks 2, gravando só em `wpf_tasks2_projetos` e
`wpf_tasks2_data`. **Nenhuma chamada a `scheduleCloudSave()`** no código
novo (verificado no diff — a única ocorrência é dentro de um comentário).
Não encosta na aba Tasks original, no Supabase, no Geral, no Goals nem no
Slack.

### Verificação

- `diff` contra o HEAD: **275 linhas inseridas, 1 removida** (a linha do
  corpo antigo de `tomDoProjeto`). Nenhuma outra linha existente foi tocada.
- Sintaxe JS válida (`node --check`), chaves CSS balanceadas (1004/1004).
- 17 testes em Chromium headless, logada como adm, com d3/topojson/chart.js
  servidos do `node_modules` (a CDN não é alcançável do ambiente — sem isso
  o `d3 is not defined` mata o bloco Tasks 2, que fica no fim do script):
  menu lista as duas novas opções; painel abre com as 3 linhas e a contagem
  certa; renomear grava; nome vazio mantém o anterior; 1º clique só arma;
  clicar fora desarma; exclusão remove o projeto **e** limpa o vínculo da
  linha; Esc e clique no fundo fecham; **`wpf_tasks_data` byte a byte
  idêntico ao do início**; aba Tasks original renderiza normal e não ganhou
  coluna Projeto.

### Publicação

Push direto **continua bloqueado** pelo proxy de git da sessão
(`karinabupp/wpf is not in this session's authorized repository set`). O
`index.html` foi entregue como arquivo para upload manual no GitHub. Ver
"Prox Passos".

---

## 2026-08-31 — Aba "Tasks 2" (rascunho isolado da aba Tasks)

- **O que mudou:** Criada a aba **Tasks 2**, cópia integral da aba Tasks
  (view, CSS e lógica) para servir de rascunho. Aprovado por Karina com três
  decisões: dados em cópia isolada, duplicação total de código, visível só
  para Adm.

- **Onde:** `index.html`, repo `karinabupp/wpf`. **1.382 linhas inseridas,
  nenhuma linha existente alterada ou removida** (verificado com `diff` contra
  o HEAD). Cinco pontos de inserção:
  1. Bloco CSS `tasks2-*` antes de `</style>` — cópia das regras da aba Tasks
     (chrome, tabela, responsivo), mais o selo de rascunho, o botão de reset e
     `body.role-colab #nav-tasks2 { display: none }`.
  2. Botão `#nav-tasks2` no nav rail, depois de `#nav-tasks`.
  3. `<div id="tasks2-view">` depois de `#tasks-view`.
  4. Entrada `"nav-tasks2": "tasks2-view"` no objeto `NAV_VIEWS`.
  5. Bloco JS "TASKS 2" no fim do `<script>`.

- **Como o isolamento funciona (importante para as próximas sessões):**
  - Todo o JS do Tasks 2 roda dentro de uma **IIFE**. Os nomes lá dentro
    (`tasksData`, `renderTasksTable`, `findTaskById`, `tasksExpanded`,
    `ensureTaskDefaults`…) são cópias locais que **sombreiam** as globais da
    aba Tasks original. Mexer neles no rascunho não alcança a aba original.
  - O `saveTasksData()` de dentro da IIFE grava só em
    `localStorage["wpf_tasks2_data"]` e **não chama `scheduleCloudSave()`**.
    É isso que mantém o rascunho fora do payload do Supabase e longe das
    tasks reais, do Geral, do Goals e do Slack.
  - A IIFE recebe `(() => tasksData)` como getter — não a referência ao array
    — para pegar sempre a versão atual das tasks reais mesmo depois de a
    nuvem sobrescrever.
  - Todas as chamadas cross-tab (`renderGoalsGrid()`) foram removidas da
    cópia: o rascunho não dispara render de outra aba.

- **Comportamento:** o rascunho copia as tasks reais na **primeira abertura
  da aba** (não no load da página, pra pegar os dados já sincronizados da
  nuvem) e depois vive por conta própria. Selo "Rascunho · dados isolados" no
  topo e botão "↺ Recarregar do original" no rodapé (dois cliques) para
  refazer a cópia do zero.

- **Testes rodados** (browser headless, logado como adm): Tasks 2 abre com as
  tasks copiadas; edição no rascunho persiste no rascunho; `wpf_tasks_data`
  byte a byte idêntico depois da edição; aba Tasks original intacta; reset
  restaura; colab não enxerga o botão; sintaxe JS válida e chaves CSS
  balanceadas.

- **Por quê:** ter um sandbox da aba Tasks onde dá pra experimentar mudanças
  sem risco nenhum pro dashboard em produção.

- **Publicação:** o push direto pelo Claude foi **bloqueado pelo proxy de git
  da sessão** (o repo não está na lista de fontes autorizadas). O
  `index.html` foi entregue como arquivo para upload manual no GitHub. Ver
  "Prox Passos".

---

## 2026-08-31

- **O que mudou:** Criação da estrutura de governança do projeto (docs
  "Changelog" e "Prox Passos") e definição das regras de trabalho nas
  instruções do projeto.
- **Onde:** Projeto WPF Dash (docs, não o dashboard em si).
- **Por quê:** Estabelecer o projeto como HQ da Dash, com rastreabilidade de
  alterações entre sessões e aprovação obrigatória antes de qualquer mudança.

---

<!-- Entradas novas vão ACIMA desta linha, da mais recente para a mais antiga. -->
