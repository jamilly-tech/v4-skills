---
name: fluxo-v4-jamilly
description: Fluxo de trabalho diário da Jamilly na V4 (social media, criativos de tráfego, vídeo, LPs e links de aprovação). Traz ferramentas conectadas (Google, Meta, Looply, Ekyte, Obsidian), qual modelo do Claude usar por tarefa, o passo a passo de cada fluxo, critérios de arte e checklist antes de enviar. Use ao começar qualquer demanda de cliente, ao receber uma pasta com textos/imagens/referências, ou quando pedirem "faz no meu padrão".
---

# Fluxo V4 da Jamilly

Regras de entrega: português brasileiro, direto, sem emoji, resultado pronto (nunca pedir clique manual). Detalhes de arte em `references/criterios-de-arte.md`; roteiros de prompt em `references/prompts-prontos.md`.

## 1. Ferramentas e para que servem
| Ferramenta | Uso |
|---|---|
| Google (Calendar, Gmail, Drive, Docs, Sheets, Slides) | Agenda, e-mails de cliente, pastas de material, docs e apresentações |
| Meta (Ads / Instagram) | Métricas, criativos de tráfego, subir/ler campanhas (só mexer se pedirem) |
| Looply (MCP) | Cliente, projeto, cockpit, check-ins, FCA semanal (skill `fca-semanal-jamilly`), identidade visual do cliente |
| Ekyte | Tasks de criativo (skill `abrir-task-criativo-jamilly`); falha no MCP: fluxo via Chrome |
| Obsidian: `G:\Meu Drive\V4` | Segundo cérebro: `1 Clientes`, `2 Reuniões`, `3 Feedbacks`, `4 Skills Claude`, `9 Templates`. Atualizado todo dia com reuniões e retorno de material |
| Figma | Prancheta editável por camadas, nunca PNG achatado |
| Vercel | Publicação de LPs, links de aprovação e bio |

Antes de começar um cliente: ler a nota dele em `1 Clientes\<cliente>` e `<cliente> - Feedbacks e ajustes`. Ao terminar: registrar no Obsidian o que foi entregue, o aprovado e o ajuste pedido (modelo em `9 Templates`).

## 2. Modelo certo por tarefa
| Tarefa | Modelo |
|---|---|
| LP de aprovação, link da bio | Haiku médio |
| Quase tudo: LPs, planejamento de social, criativos de tráfego | Sonnet médio |
| Vídeo simples | Opus baixo ou Sonnet médio |
| Apresentações | Sonnet baixo |
| Vídeo de YouTube, outros formatos, LP dinâmica/complexa (`site-premium`) | Opus médio |

Se a tarefa pedir um modelo diferente do atual, avisar em uma linha no início.

## 3. Fluxo Social Media
Entrada: pasta no PC com textos, imagens e referências.
1. Perguntar/ler o pacote: cliente tem story? Se NÃO, todos os posts 1080x1350 e capas de reels 1080x1920.
2. Nomear prancheta: `DD/MM Tipo NN` ex.: `01.01 Carrossel 1`, `03.02 Estático 2` (data, tipo, nº do slide ou do conteúdo).
3. Nesta etapa só carrossel e estático; vídeos ficam para depois.
4. Referências da pasta indicada guiam o layout; texto exato da pasta indicada (nunca reescrever); imagens só da pasta indicada.
5. Post sem foto (ex.: post 07): escrever o prompt de imagem fora da prancheta, à direita, no frame `Prompt NN`. O prompt obedece a identidade do cliente (o que a marca vende, hex, luz e vetos da nota no Obsidian). Modelo em `references/prompt-fora-da-prancheta.md`. Montar a arte com a imagem gerada ou um placeholder do mesmo enquadramento. Texto, preço e logo ficam em camada, nunca dentro da foto.
6. Aplicar critérios de arte (seção 6) e o acabamento premium (espaço, chapas, elementos como no padrão Apple).
7. Entrega no Figma em camadas editáveis + checklist da seção 7.

## 4. Fluxo Criativos de Tráfego
Entrada: pasta com textos, imagens e referências + objetivo da campanha.
1. Ler a peça antes de desenhar, em quatro camadas: um trabalho só (objetivo, uma pessoa, um formato); o olho vai do título para a oferta e para o CTA; um ou dois destaques na palavra que carrega a ideia, na mesma linha; o CTA é o maior contraste. É o mesmo olhar das peças de Italínea, Renan e das artes feitas com a Tati. Detalhe em `references/variar-layout-e-destaque.md`.
2. Feed primeiro em 1080x1350 com margem para o corte do Facebook 1080x1080: logo, CTA, título e o elemento principal da foto ficam dentro do centro 1080x1080.
3. Destacar partes do texto (título e corpo) no padrão do cliente; um único elemento de maior contraste por peça: o CTA, na cor da marca. Em LP e link da V4 o botão é verde; na arte do cliente a cor do CTA é a da identidade.
4. Só depois da aprovação do feed fazer o story 1080x1920 (zonas seguras do Instagram livres).
5. Se for abrir task: skill `abrir-task-criativo-jamilly`.

## 5. Fluxo Vídeo
- **Gravação do cliente (tradicional):** com vários vídeos soltos no Drive, primeiro verificar o roteiro e organizar por número (qual usar e em que ordem). Sem roteiro: roteirizar o material bruto com a skill do GitHub de roteirização (se ainda não estiver instalada, pedir o link do repositório uma vez e instalar), e avaliar se ordem e temática fazem sentido antes de editar. Edição: `talking-head-recut`, `vpia-*` (cortes, legendas, motion, trilha, entrega com checklist), `embedded-captions`.
- **Motion de texto:** referências + arquivo do Figma. Primeiro frames brutos no Figma com o Claude, ajuste manual dela, e só após OK vira vídeo (`motion-graphics`, `kinetic-typography`, `hyperframes` ou Remotion).
- Reel de tela dividida, CapCut e demais regras: seguir as memórias de CapCut (CapCut fechado, backup, projeto novo, verificação por Python).
- Higgsfield só quando ela pedir (gasta crédito).

## 6. LPs e links
- Base que ela der + skill `greatpages-lp` para GreatPages (bloco único, tag V4, SEO/OG).
- Dinâmica/complexa: `site-premium`. Link de aprovação: `link-aprovacao-jamilly` (Haiku médio). A skill `aprovacao-conteudo-v4og` só entra se a ferramenta `entregar_aprovacao` estiver conectada. Bio: prompt de link da bio no mesmo fluxo.
- Toda página: SEO/AEO/GEO, favicon = logo do cliente, sem menu no topo em LP de ação, mobile conferido. CTA verde só na LP e no link publicados pela V4. Na arte do cliente, o CTA usa a cor da marca.

## 7. Checklist antes de enviar (Obsidian: "Alterações mais pedidas")
- Li o pedido literal e só mexi no que foi pedido
- Fonte e peso da marca; elemento de marca correto
- CTA visível e na cor certa
- Valores, datas e texto idênticos ao arquivo do cliente
- Li cada peça em voz alta na ordem dos blocos (sem "de de")
- Hierarquia: texto lê antes da foto; nenhuma área vazia
- Imagem condiz com o conteúdo, sem defeito de IA (mãos, dedos, textura)
- Margem 1080x1080 e zonas de story
- Indicar na lateral o que ajustou; avisar e mandar link da task/pasta

## 8. Dicas que funcionam (comigo)
- Passe os caminhos das pastas no prompt; eu leio os arquivos, você não precisa anexar.
- Peça "faça o feed primeiro, story depois da aprovação": reduz retrabalho.
- Uma rodada de conferência final por script (tamanho, margem, contraste) antes de mostrar.
- Correção = alterar só o pedido; não redesenhar geometria.
- Conferir screenshot depois de mexer em foto; imagem nunca achatada nem distorcida.
- Fim de cada demanda: pedir "atualiza o Obsidian com o que ficou combinado" para o segundo cérebro não defasar.
- Comece sessões longas com "leia a nota do cliente no Obsidian".

## 9. Prompt de abertura (colar e preencher)
Ver `references/prompts-prontos.md`.

## 10. Material de apoio (ler quando for a etapa)
- `references/prompts-ouro.md`: prompt completo e estudado para cada etapa (planejamento, carrossel/estático, capa de reels, tráfego feed e story, vídeo, motion, LP GreatPages, LP dinâmica, aprovação/bio, apresentação, ajuste, fechamento do dia).
- `references/componentes-por-etapa.md`: componentes e skills já instalados no PC, por etapa.
- `references/criterios-de-arte.md`: critérios e melhorias do Obsidian.
- Link de aprovação: skill `link-aprovacao-jamilly` (modelo em código, e-mails e logos por cliente).
- Conectores duplicados: usar o que responde primeiro e ignorar a cópia; se falhar, seguir por caminho alternativo sem pedir passo manual.

## 11. Critérios e materiais completos (ler antes de produzir)
- `references/criterios-de-arte.md`: espaço e margens, enquadramento, layout e alinhamento, tipografia, cor, tipos de asset e regras do designer, com a origem de cada regra (notas dos clientes no Obsidian).
- `references/criterios-por-cliente.md`: resumo das regras de Italínea Pétala, Criare, Todeschini, Trac-Vel, Perfil CG, Le Boutique, Eletromegaluz, Jamil e Renan.
- `references/materiais-completos.md`: cada material com passo a passo, critérios de composição, dicas e prompt completo.
- Vídeo: usar as skills do curso `video-pro-*` (direção criativa, cortes e ritmo, legendas, tipografia, recortes, 3D, acabamento). O pedido segue os 5 blocos do curso (Material, Objetivo, Execução, Identidade, Limites); cortar silêncio com respiro e mapa de cortes aprovado antes, sem corte bruto e sem exportar antes do OK.
- `references/variar-layout-e-destaque.md`: quando e como variar layout e destaque (peças seguidas, carrossel, destaque de texto) e a tabela de variedade antes de entregar. Inclui como ler um anúncio antes de desenhar.
- `references/prompt-fora-da-prancheta.md`: prompt de imagem à direita da prancheta, obedecendo a identidade do cliente.
- `references/fonte-do-cliente.md` e `ferramentas/instalar_fonte.py`: fonte do cliente. Procurar SEMPRE antes de substituir: biblioteca C:/Users/Usuario/.claude/fonts, fontes instaladas, pasta do cliente, Drive. Criar a peça por código com a fonte real (HTML + Chrome headless ou Pillow, Remotion em public/fonts) e mandar ao Figma em camadas editáveis (html_to_figma). Única limitação: editar pelo conector texto que já existe no Figma em fonte ausente (Filson, Galano, Loew): recriar com Figtree provisória e avisar, ou refazer por código.
