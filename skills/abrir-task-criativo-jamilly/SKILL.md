---
name: abrir-task-criativo-jamilly
description: Use quando a Jamilly precisar montar o brief e abrir a task de criativos (estáticos/carrossel) no Ekyte para qualquer cliente da carteira dela (Falcon). Cobre Eletromegaluz, HF Empreendimentos/Grupo Franco, Instituto Lucas Naves, Italínea (todas as unidades e representantes), Criare, Perfil CG, Verasol e Le Boutique.
---

# Abrir task de criativo — carteira da Jamilly (Falcon)

Objetivo: entregar o brief pronto para aprovação e abrir a task correta na primeira tentativa, sem a Jamilly montar briefing na mão.

Login/identidade: Jamilly Barros da Silva · jamilly@v4company.com · Designer · Squad Falcon · gestor Filipe Gasparetto. Para a carteira sempre usar `consultar_pessoa` com `jamilly@v4company.com` (Looply). Ekyte: o executor dela nas tasks é "Jamilly Barros da silva", normalmente na etapa **Design**.

Se o MCP do Ekyte não estiver autorizado, avisar na hora (autorizar em /mcp) e parar. Para leitura de tasks existe o espelho do Looply (`consultar_tarefas_ekyte`).

## Passo 0 — Identificar o cliente e carregar a tabela

1. Identificar o cliente pela demanda. Italínea tem muitas unidades parecidas (Asa Norte, São Gonçalo, Carpina, Manaíra, Criare, Fernando, Guimarães): se houver dúvida, perguntar antes.
2. Pegar dados na tabela abaixo. Não consultar de novo o que já está nela.
3. Campos "descobrir" (workspace e projeto do Ekyte): buscar uma vez na task de referência, usar, e registrar aqui.

### Tabela de clientes (carteira ativa em 30/10/2026)

| Cliente | id Looply (cliente / projeto) | Account provável | Conta Meta Ads | Kommo/CRM | Task de referência [EST]/[SMM] (Ekyte) |
|---|---|---|---|---|---|
| Eletromegaluz | 382 / 289 | Alan Alves | CA01 - Eletromegaluz | sem CRM conectado | SMM 10607721 |
| HF Empreendimentos (Grupo Franco) | 381 / 281 | Ricardo Wesley Londre (SMM: Cleiton Novais) | HF Empreendimentos (sem dado) | grupofranco.kommo.com | SMM 10704487 |
| Instituto Lucas Naves | 107 / 335 | Vinícius Alves Gasparetto | Instituto Lucas Naves | lucasnaveshotmailcom.kommo.com | EST 10651580 · LP 10906813 |
| ITALINEA ASA NORTE (Casa Vitta) | 71 / 443 | Ricardo | CA 01 - Italinea Asa Norte Casa Vitta | casavittaitalinea.kommo.com | EST 10861499 |
| ITALINEA SÃO GONÇALO (Pétala) | 98 / 431 | Ricardo | Italínea Pétala | italineapetala.kommo.com | EST 10861502 · 10875585 |
| Italínea Carpina (Casa Forte) | 264 / 437 | Ricardo | Italínea Carpina (sem dado) | sem CRM conectado | EST 10861503 |
| Italínea Manaíra João Pessoa | 23 / 279 | confirmar | Italinea - Manaira | manairaitalinea.kommo.com | achar via consultar_tarefas_ekyte |
| ITALINEA/CRIARE INDUSTRIA | 263 / 293 e 653 | Filipe Gasparetto (Vinícius em tickets) | CRIARE INDUSTRIA · 735426003657795 (sem dado) | sem CRM conectado | tickets [TICKET] 10568132 |
| Fernando - Representante Italínea | 441 / 654 | confirmar | não conectada | — | — |
| Guimarães - Representante Italínea | 442 / 652 | confirmar | não conectada | — | — |
| PERFIL CG | 276 / 315 | Ricardo | CA01 - Perfil CG | sem CRM conectado | EST 10861016 · 10787963 |
| VERASOL - Energia Solar | 33 / 438 | Ricardo | Verasol Energia Solar | verasolenergiasolar.kommo.com | EST 10860906 |
| Le Boutique Hotel Gramado | 198 / 449 | Ricardo | Le Boutique Hotel | sem CRM conectado | EST 10861052 |

Workspace e projeto do trimestre no Ekyte: **descobrir** na task de referência (campo projeto) e confirmar com a listagem do workspace (maior número ativo). Anotar aqui quando descobrir.

Regras da tabela:
- Account provável vem das tasks abertas; a task de referência manda. Se divergir, seguir a task e avisar.
- Identidade visual do cliente: consultar `consultar_identidade_visual` (Looply) e as memórias de cada cliente antes de pensar em layout.
- Cliente fora da tabela: descobrir uma vez e avisar para atualizar a tabela.

## Regras fixas

- Sempre criar task nova. Nunca duplicar.
- Título: `[EST] [NN] JO&CO | <descrição>` (NN = nº de criativos, 2 dígitos). Sigla da carteira: **JO&CO**.
- Etapa inicial: **Briefing - AM** com o account do cliente como executor.
- Formulário de briefing preenchido por completo com dados novos desta demanda.
- Inteligência de Dados: criativo campeão dos últimos 30 dias (link permanente, métricas, o que funcionou), com fonte e período.
- Formatos: validar na demanda; senão sugerir (feed 4:5 1080x1350; stories/reels 9:16 1080x1920) e pedir aprovação antes de criar.
- Aprovação: mostrar o brief e o que será criado; só criar depois do OK.
- Imagens: foto real do produto/serviço como base; IA só para tratar a foto, aspecto 100% real. Conferir se cada imagem bate com o anunciado.
- Idioma: o do público do cliente.
- Design: texto sobre foto sempre com overlay de contraste; em stories 9:16 título nunca abaixo de 100px; sem emoji; CTA verde nas peças de LP/anúncio quando o cliente não definir outra cor.

## Ordem das fontes

1. **Memória/Second Brain da Jamilly**: ler a memória do cliente (Eletromegaluz, Grupo Franco, Italínea/Criare, Verasol, Lucas Naves, Perfil CG, Le Boutique) e `consultar_contexto`/`consultar_identidade_visual`.
2. **Último check-in**: só o resumo (`consultar_checkins`), ignorar com mais de 30 dias.
3. **Task de referência** (só leitura): última task de criativo do mesmo cliente, para título, projeto, executores, idioma, formatos e estilo.
4. **Dados (30 dias)**, cascata: Looply/GWE (`preparar_consulta_gwe` → `consultar_criativos`/`consultar_midia`/`consultar_funil` → `concluir_consulta_gwe`) → Meta/Google direto → CRM. Declarar fonte e período; toda conta escrita.
5. Conferir status real da campanha (ativa/pausada) antes de apontar conflito.

Atenção: Carpina, Criare e Eletromegaluz estão sem dado recente no GWE. Avisar e buscar direto no Meta.

## Brief para aprovação

- Estratégia em 1 linha + por quê.
- Inteligência de Dados (com fonte).
- Tabela das peças: nome, gancho, produtos/serviços e preços como recebidos.
- Formatos (da demanda ou "aguardando aprovação").
- No máximo 2 perguntas, só as que bloqueiam.
- Proposta da task: título com NN, workspace/projeto, fluxo com executores, datas, prioridade.

## Prazos e prioridade

De trás para frente a partir da estreia, em dias úteis: Briefing no dia da abertura; Copy 1 dia útil; Design 1 dia útil a cada 2 carrosséis (~12 peças); publicação/aprovação interna até o dia útil anterior. Prioridade Alta se estreia em até 7 dias corridos; senão Média. Lembrar que o Design é a Jamilly: checar a fila dela (`consultar_tarefas_ekyte` com `executor` = Jamilly) antes de prometer prazo.

## Criação no Ekyte (depois do OK)

Fluxo padrão: Briefing - AM → Copy → Aprovação Copy → Design (Jamilly) → Aprovação interna e com cliente [Design] - AM → Publicação - GT → Aprovação interna - AM.
GT por cliente: Beatriz Marcos da Silva (maioria) e Vinícius Alves Gasparetto (alguns). Copy: Julia Eiko - OG & Co. Copiar tipo de task, workflow, formulário e IDs de etapas da task de referência do cliente (não inventar). Depois listar o formulário e preencher todos os campos.

## Verificação e registro

Ler a task criada: título/NN, projeto, etapa atual = Briefing - AM, prioridade, datas, formulário sem pendência. Registrar na memória do cliente: ID e título, estreia, resumo das peças, criativo de referência (métricas, fonte, período).

## Checklist final

- [ ] Task nova, sem duplicar
- [ ] Cliente, account, conta Meta e CRM conferidos
- [ ] Título JO&CO com NN correto
- [ ] Briefing - AM com o account; Design com Jamilly
- [ ] Formatos validados/aprovados; prazos pela regra
- [ ] Formulário completo; Inteligência de Dados com fonte
- [ ] Diretriz de imagens reais nas restrições
- [ ] Verificação pós-criação e registro feitos
