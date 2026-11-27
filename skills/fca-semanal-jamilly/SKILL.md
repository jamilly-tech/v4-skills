---
name: fca-semanal-jamilly
description: Use quando a Jamilly pedir para trazer, montar, revisar ou publicar o FCA (Fatos, Causas e Ações) semanal no Cockpit do Executar (Looply) dos clientes da carteira dela (Falcon).
---

# FCA semanal — Cockpit do Executar (Looply), carteira da Jamilly

Identidade: Jamilly Barros da Silva · jamilly@v4company.com · Squad Falcon. Carteira: sempre `consultar_pessoa` com `jamilly@v4company.com` (hoje 14 projetos / 13 clientes). Observação: no Looply ela consta como Designer; o Cockpit/FCA pode exigir permissão de account. Se alguma consulta voltar bloqueada (🔒), avisar e seguir só com o que liberar.

## Semana e escopo
- O FCA novo vale para a semana seguinte (segunda-feira) e usa dados do mês até o dia da coleta mais os check-ins da semana corrente. Ex.: preparado em 30/10 → semana de 02/11, dados 01–30/10, check-ins 26–30/10.
- Modelo: o FCA mais recente de cada projeto (`consultar_cockpit` com `id_projetos`, `limite_fcas: 1`). Manter o mesmo formato.
- Projetos (id Looply): Eletromegaluz 289 · Fernando Italínea 654 · Guimarães Italínea 652 · HF Empreendimentos 281 · Instituto Lucas Naves 335 · Italínea Asa Norte 443 · Italínea Carpina 437 · Italínea Manaíra 279 · Italínea São Gonçalo 431 · Italínea/Criare Indústria 293 e 653 · Le Boutique Hotel 449 · Perfil CG 315 · Verasol 438. (Le Boutique está "Em tratativa".) Perguntar à Jamilly se algum cliente deve ficar fora.

## Coleta (tudo antes de redigir)
1. Check-ins da semana: `consultar_checkins` (pessoa Jamilly, período) + Google Calendar para reuniões não vinculadas.
2. **Ler sempre a transcrição completa** de cada check-in no Drive (doc "Anotações do Gemini", aba Transcrição). Nunca só o resumo do Gemini ou a análise do Looply. Sem transcrição: avisar a Jamilly.
3. Mídia e funil: protocolo GWE (`preparar_consulta_gwe` → `consultar_midia` mês e semana, `consultar_funil` → `concluir_consulta_gwe`). Ritmo: `consultar_pace` (pessoa Jamilly).
4. O que não estiver no GWE, buscar direto sem perguntar:
   - Meta Ads direto (contas): Eletromegaluz "CA01 - Eletromegaluz"; Perfil CG "CA01 - Perfil CG"; Le Boutique "Le Boutique Hotel"; Lucas Naves "Instituto Lucas Naves"; São Gonçalo "Italínea Pétala"; Verasol "Verasol Energia Solar"; Asa Norte "CA 01 - Italinea Asa Norte Casa Vitta"; Manaíra "Italinea - Manaira"; Criare "CRIARE INDUSTRIA" e 735426003657795.
   - Sem dado no GWE hoje: HF Empreendimentos, Carpina, Criare (Meta), Perfil CG (Google), representantes Fernando e Guimarães (nada conectado).
   - CRM Kommo (conectado): grupofranco, lucasnaves, italineapetala, verasolenergiasolar, casavittaitalinea, manairaitalinea. Sem CRM no Looply: Eletromegaluz, Perfil CG, Le Boutique, Carpina, Criare. Buscar no Kommo/CRM do cliente pelo Chrome (login da Jamilly), sem salvar alterações de filtro ou lista.
5. Definições de oportunidade/venda por cliente: usar a regra registrada no cockpit anterior do projeto ou `ensinar_gwe`. Se não houver, perguntar uma vez e registrar com `ensinar_gwe`. Moeda padrão R$.

## Redação (por cliente)
- **Fato:** investimento do mês por plataforma e % da meta mensal; números da semana; funil do CRM; o que foi dito no check-in (fonte identificada).
- **Causa:** leitura objetiva da situação atual.
- **Ação:** 3–5 ações no formato `DRI: Nome | Prazo: dd/mm | Evidência: ...`, prazos dentro da semana do FCA.
- Conferir toda conta (somas, %, valores) antes de entregar; não citar nomes que não estejam claros na transcrição.
- Ações de criativo/design da Jamilly entram com DRI Jamilly e prazo realista pela fila do Ekyte (`consultar_tarefas_ekyte` executor Jamilly).

## Proibido no FCA
- Nunca escrever que algo não foi feito, ficou atrasado ou não foi confirmado, nem expor a Jamilly ou a equipe (sem "não executada", "atraso", "desalinhamento", falas do cliente criticando o time). A demanda pendente volta como ação normal com prazo novo.
- Nada de ações internas (ligar transcrição, rotinas da equipe).

## Entrega e publicação
- Entregar o rascunho em arquivo e esperar o OK da Jamilly. Se ela editar, partir da versão dela.
- Só publicar no Cockpit (https://beta.looply.com.br/central/cockpit-executar?aba=fatos, pelo Chrome, onde ela está logada) com aprovação explícita, e conferir cada registro publicado.
