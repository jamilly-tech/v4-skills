---
name: obsidian-segundo-cerebro
description: Monta, conecta ao Claude e mantém atualizado o Obsidian como segundo cérebro da V4 (cofre "V4" em Markdown com clientes, reuniões, feedbacks e skills). Use para "configurar o Obsidian", "conectar o Obsidian ao Claude", "atualizar o Obsidian do dia", "fechamento do dia", "revisar o que foi combinado com o cliente" ou ao criar a nota de um cliente novo.
---

# Obsidian: segundo cérebro da V4

Entregar pronto: criar pastas e notas direto no cofre via filesystem; nunca pedir que a pessoa copie e cole nota por nota.

## Por que existe (não é só contexto para o Claude)
1. **Contexto completo.** IA lê só o resumo da reunião; o cofre guarda a conversa inteira em Markdown, então o Claude enxerga decisões, erros, acertos e feedbacks de verdade.
2. **Revisão.** É o lugar onde a pessoa relê o que foi combinado, confere se a entrega bate com o pedido e vê o histórico do cliente antes de criar. Serve para conferir retrabalho: o que o cliente falou em reunião e não chegou a quem cria (a falha mais comum do fluxo).
3. **Mesmo contexto para o time.** Account, copy e design olham a mesma base, em vez de cada um ter uma IA com meia informação.
4. **Organismo vivo.** Cada reunião, feedback e ajuste entra no dia. Quanto mais atualizado, melhor o planejamento e menos repetição de post.
5. **Dono do dado.** Arquivo local seu, não preso a uma plataforma; funciona sem internet e tem backup na nuvem.

## Tipo de arquivo
Arquivos `.md` (Markdown, texto puro) dentro de uma pasta chamada cofre ("vault"). Abrem em qualquer editor, o Claude lê direto e o Obsidian mostra bonito. Elementos: título `#`, listas, tabelas, `[[links]]` entre notas, `tags` e propriedades no topo (frontmatter `---`).

## Estrutura do cofre "V4"
```
V4/
  1 Clientes/<Cliente>/        nota do cliente, escopo, identidade, feedbacks e ajustes, boas práticas
  2 Reuniões/                  Calls, Kick offs, Looply, log de atualização
  3 Feedbacks/                 por pessoa e "Alterações mais pedidas"
  4 Skills Claude/             índice das skills
  9 Templates/                 nota de cliente, nova call, check-in, pedido de ajuste
  Equipe.md  Início.md
```
Cor por cliente (CSS snippet) deixa cada pasta reconhecível.

## Conectar ao Claude com o filesystem (passo a passo da call de 09/11 com Julia Eiko e Breno Nakata)
1. Instalar o Obsidian e criar o cofre **V4** numa pasta local. Vincular a pasta à nuvem (Google Drive ou similar) para não perder tudo se o computador for formatado.
2. Instalar o app do Claude (desktop).
3. No Claude: **Configurações > Conectores (Extensões)** e instalar o conector **Filesystem** (sistema de arquivos).
4. Em **configurar** do Filesystem, escolher **a pasta do cofre V4** (a pasta certa; se o arquivo criado não aparecer no Obsidian, a pasta selecionada está errada: corrigir o diretório na extensão e avisar o Claude do erro).
5. Instalar os conectores MCP do Looply e do Ekyte (se aparecer "URL já existe na organização", já está disponível: só ativar; falha de autenticação do Ekyte: refazer o login).
6. Ativar a **busca na web** para o Claude pegar referências e capturas com precisão.
7. Um chat por cliente (contexto limpo, sem misturar informação); fixar o chat é por computador.
8. Teste: pedir "usando o filesystem do Obsidian e o Looply, liste meus clientes com e-mail e telefone e salve em 1 Clientes". A nota aparecer no cofre = conectado.

## Modelos (recomendação da mesma call)
Haiku: o mais barato e menos capaz; Opus: caro em créditos, para tarefa complexa como site; Sonnet médio: uso diário em texto e criatividade. Evitar esforço baixo (perde informação); médio equilibra leitura, velocidade e entrega.

## Como atualizar todos os dias (rotina de 10 minutos)
**Manhã (1 min):** abrir o chat do cliente e pedir "leia a nota do cliente em 1 Clientes\<cliente> e os feedbacks antes de começar".
**Durante o dia:** ao terminar uma reunião, pedir para o Claude trazer a transcrição do Looply (`buscar_reunioes`) ou do Google Meet/Gemini e salvar em `2 Reuniões\Calls\AAAA-MM-DD <título>.md` usando o template de Nova call (decisões, próximas etapas, feedback do cliente).
**Quando o cliente ou o Filipe pedir ajuste:** registrar em `<Cliente> - Feedbacks e ajustes.md` (pedido literal, data, status) e, se for padrão que se repete, em `3 Feedbacks\Alterações mais pedidas.md`.
**Fim do dia (5 min):** rodar o prompt de fechamento abaixo.

### Prompt de fechamento do dia
```
/obsidian-segundo-cerebro Fechamento do dia. Pasta do cofre: [caminho do V4].
1) Calendar de hoje + transcrições do Looply/Meet: crie as notas de reunião em 2 Reuniões\Calls com decisões, próximas etapas e feedback do cliente (template Nova call).
2) Atualize a nota de cada cliente tocado hoje: entregue, aprovado, pendente, link da task/Figma/pasta.
3) Registre ajustes pedidos em "Feedbacks e ajustes" do cliente e atualize "Alterações mais pedidas" se for padrão.
4) Atualize 2 Reuniões\Log de atualização.md com data e o que mudou.
5) Liste o que ficou aguardando retorno e o que vence amanhã.
Não apague nada; só acrescente. Mostre o resumo em até 10 linhas.
```

### Prompt de cliente novo
```
/obsidian-segundo-cerebro Cliente novo: [nome]. Crie 1 Clientes\[nome] com: nota principal, escopo contratado, identidade visual e caminhos (logo, cores, fontes, pastas), feedbacks e ajustes, boas práticas. Busque dados no Looply (consultar_cliente, consultar_equipe, consultar_identidade_visual) e preencha e-mails da equipe. Use 9 Templates\Nota de cliente.
```

## Regras
- Só acrescentar; nunca sobrescrever nota existente sem ler antes.
- Nome de arquivo com data ISO nas reuniões; links `[[ ]]` entre cliente, reunião e feedback.
- Nada de senha, token ou dado de cartão no cofre.
- Fonte do dado: reunião, Looply, e-mail ou chat, sempre citada na nota.
- Revisão semanal (sexta): ler "Alterações mais pedidas" e o log da semana, e levar o aprendizado para as skills.
