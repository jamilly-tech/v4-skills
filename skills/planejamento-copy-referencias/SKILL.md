---
name: planejamento-copy-referencias
description: Planeje conteúdo para redes sociais com copy original, pesquisa de referências visuais e briefing completo para o designer. Use para planejamentos editoriais, posts, carrosséis, stories, reels, campanhas e criativos que precisem conectar texto e direção visual, inclusive para refazer conteúdos reprovados pelo cliente. Tem regras específicas por cliente em references/clientes (ex.: Trac-Vel).
---

# Planejamento, copy e referências visuais

Crie planejamento editorial e briefing pronto para o designer, com texto e referências que façam sentido entre si. Siga as instruções editoriais de [Copy com Sentido](references/copy-com-sentido.md). As instruções explícitas mais recentes da usuária prevalecem.

## Antes de escrever: regras do cliente

1. Procure o arquivo do cliente em `references/clientes/`. Se existir, ele manda mais que este arquivo e mais que o manual de copy do cliente. Exemplo: [Trac-Vel](references/clientes/trac-vel.md).
2. Leia o histórico no segundo cérebro (Obsidian `G:\Meu Drive\V4\1 Clientes\<cliente>`): preferências, feedbacks literais, crises, materiais e links. Onde o manual divergir de um comentário posterior do cliente, vale o comentário.
3. Leia a task do Ekyte (descrição e comentários) e a reprovação anterior, se houver. Liste o que foi reprovado e por quê antes de propor qualquer coisa.
4. Se o cliente não tiver arquivo próprio e o trabalho for recorrente, crie um em `references/clientes/` com o mesmo formato do da Trac-Vel.

## Fluxo

1. Entenda cliente, identidade, público, objetivo, oferta, canal e formato a partir do briefing e materiais disponíveis. Diferencie fatos, hipóteses e informações ausentes. Não misture informações de clientes.
2. Pesquise referências reais relevantes ao tema e ao público: Pinterest, Behance, Instagram e Biblioteca de Anúncios da Meta quando forem pertinentes e acessíveis. Pesquise também concorrentes e fontes da própria marca. Analise as peças acessíveis, não apenas trechos de busca. Registre link direto, fonte e o que foi observado. Não invente links, métricas, anúncios ativos ou conclusões de desempenho. Se uma fonte estiver inacessível, informe.
3. Se uma ferramenta exigir Bright Data, ScrapeCreators ou outra integração, verifique disponibilidade antes de usá-la. Não suponha credencial configurada. Sem acesso, descreva a limitação.
4. Defina ideia central e ângulo de cada peça. Escreva copy específica, natural e verificável. Não copie textos nem layouts protegidos. Preserve literalmente a copy fornecida quando a usuária exigir.
5. Entregue o briefing em dois blocos separados por peça: **Copy** e **Designer** (abaixo).
6. Em planejamento de várias peças, cumpra o calendário e a quantidade contratada e aplique a regra de variedade.

## Bloco do Copy (por peça)

- Ângulo da peça, escolhido da lista de ângulos do cliente, sem repetir o ângulo da peça anterior.
- Texto exato da arte: título, destaque, apoio, código/selo, CTA. Para story e reels, também o texto de cada tela ou take.
- Legenda: primeira linha diferente das outras peças do mês, desenvolvimento curto, fecho aprovado pelo cliente.
- Locução, quando for vídeo: fala por take, com tempo.
- O que precisa de validação do cliente (estoque, código, termo técnico, marca). Nunca preencher com suposição.
- Checagem: nenhum termo vetado, nenhuma promessa sem prova, gancho respondido, mesma ideia que a imagem.

## Bloco do Designer (por peça)

- Formato e px: feed 1080x1350, story 1080x1920 com 250 px livres em cima e embaixo. Título de story com 100 px ou mais. Tamanho em px de cada bloco de texto.
- Layout escolhido entre os layouts do cliente, diferente do layout da peça anterior.
- Imagem: qual foto usar (pasta e arquivo), o que ela precisa mostrar e o que é proibido mostrar. Foto real primeiro. IA só para ambientar a foto real, nunca para inventar a peça.
- Overlay de contraste sempre que houver texto sobre foto.
- Hierarquia: o que o leitor vê primeiro, segundo e terceiro.
- Referências com link e o que aproveitar de cada uma.
- Em correções, manter geometria e mudar só o necessário, salvo instrução explícita.

## Regra de variedade (todo planejamento com mais de uma peça)

- Nenhum ângulo, primeira linha de legenda ou estrutura de título se repete em peças seguidas.
- Alternar fundo e composição dentro da identidade. Duas peças seguidas não usam o mesmo layout.
- Pergunta no título no máximo em uma a cada três peças.
- Antes de entregar, liste as peças em uma tabela (ângulo, forma do título, layout, fundo, imagem) e corrija repetições.

## Antes de mandar para aprovação

- Copy aprovada internamente antes da arte; arte revisada (copy e design) e depois pelo gestor.
- Rode o checklist do arquivo do cliente.
- Para link de aprovação do cliente, use a skill `link-aprovacao-jamilly`. `aprovacao-conteudo-v4og` só se a ferramenta `entregar_aprovacao` estiver conectada.

## Fontes de método

- Pro Graphic Designer: https://github.com/thtskaran/claude-skills/tree/master/pro-graphic-designer (pesquisa de público, copy e mineração visual).
- Social Media Research Skills: https://github.com/ScrapeCreators/social-media-research-skills (concorrentes e anúncios; as skills de API exigem credencial).
- Copy com Sentido: texto integral em references/copy-com-sentido.md.

Estas fontes orientam o método e não garantem acesso a plataformas, ferramentas ou dados. Use o que estiver disponível e informe os limites.
