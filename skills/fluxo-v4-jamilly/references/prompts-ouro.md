# Prompts ouro por etapa da produção

Como usar: abra a sessão, escolha o modelo da tabela do SKILL.md, cole o prompt e troque só o que está em [colchetes]. Cada prompt já carrega os critérios dela, então não precisa repetir. Todos terminam com a mesma regra: entregar pronto, conferir, registrar no Obsidian.

## Bloco comum (já embutido em todos)
- Ler primeiro `G:\Meu Drive\V4\1 Clientes\[cliente]\` (nota do cliente + "Feedbacks e ajustes") e respeitar o que estiver lá acima de regras gerais.
- Texto exato dos arquivos; nunca reescrever, nunca inventar número, preço ou prazo.
- Conectores: usar o conector ativo (Google, Meta, Looply, Ekyte). Se existir ferramenta duplicada com o mesmo nome em outro conector, usar a que responde primeiro e ignorar a cópia; se a ferramenta falhar, seguir pelo caminho alternativo (ex.: Ekyte via Chrome) sem pedir passo manual.
- Ao final: checklist único de "Alterações mais pedidas", indicar na lateral o que foi feito e atualizar a nota do cliente no Obsidian (entregue, pendente, aprovado).

---

## 1. Planejamento de social media (Sonnet médio)
```
/fluxo-v4-jamilly Planejamento de social media de [mês] para [cliente].
Contexto: leia a nota do cliente no Obsidian, os últimos check-ins no Looply (consultar_checkins, consultar_identidade_visual) e as reuniões recentes de 2 Reuniões.
Pacote: [N] carrosséis, [N] estáticos, [N] reels. Story: [sim/não].
Referências: [caminho]. Materiais do cliente: [caminho].
Entregue em tabela por conteúdo: data, tipo, tema, objetivo, copy exata (título, slides, legenda, CTA), referência visual, imagem necessária (existe na pasta? sim/não + prompt se não), formato.
Regras: copy original sem cara de IA (skill vpia-copy-sem-cara-de-ia), sem travessão, benefício primeiro, sem concorrente, número só com fonte. Use planejamento-copy-referencias para pesquisar referências.
Salve no Obsidian em 1 Clientes\[cliente] e, se eu pedir, suba no Google Docs.
```

## 2. Carrossel e estático (Sonnet médio)
```
/fluxo-v4-jamilly Produção de feed para [cliente]. Este cliente [não tem story no pacote: posts 1080x1350 e capas de reels 1080x1920].
Nesta etapa NÃO faça vídeos. Faça somente carrosséis e estáticos.
Prancheta: "DD/MM Tipo NN" (ex.: 01.01 Carrossel 1, 02.01 Estático 2). Um slide = uma prancheta ou um frame nomeado com o número do slide.
Referências (siga layout e clima, não copie): [caminho]
Texto exato (use palavra por palavra): [caminho]
Imagens (use só estas): [caminho]
Post [NN] não tem foto: crie o prompt de imagem completo ao lado da prancheta (cenário, luz, lente, enquadramento, cores hex, negativos) e monte a arte com esse espaço reservado.
Critérios de composição: arte autêntica e com cara de marca; nenhuma imagem que não condiga com o conteúdo; destaque e respiro no texto (título forte, corpo menor, espaço acima e abaixo, uma palavra-chave em destaque); tudo importante dentro do centro 1080x1080.
Acabamento premium no padrão Apple: grade clara, margens generosas, poucas cores, chapas sólidas para texto, elementos alinhados, sem vetor decorativo, ícone de linha refinado, degradê nunca sobre o produto.
Fonte e cores do cliente; se a fonte não existir no Figma, recriar com Figtree copiando métricas e avisar.
Entregue no Figma em camadas editáveis (nunca PNG achatado), arquivo [link]. Depois confira cada peça em voz alta na ordem de leitura e rode o checklist.
```

## 3. Capa de reels (Sonnet médio)
```
/fluxo-v4-jamilly Capas de reels para [cliente], 1080x1920, uma prancheta por reel: "DD/MM Capa Reels NN".
Título curto e chamativo (texto exato: [caminho]); título nunca abaixo de 100px; especifique o px de cada bloco ao final.
Foto inteira de fundo [caminho], overlay de contraste obrigatório, texto dentro da safe zone do Instagram (topo ~250px e rodapé ~340px livres; o grid de perfil corta a capa em 1080x1350 central, então o título fica nessa faixa).
Sem emoji, sem "SWIPE", sem numeração decorativa.
```

## 4. Criativo de tráfego, feed (Sonnet médio)
```
/fluxo-v4-jamilly Criativos de tráfego para [cliente]. Objetivo: [leads/vendas/visita]. Oferta: [oferta]. Público: [público].
Referências: [caminho]. Texto exato ([N] peças, uma por bloco): [colar]. Imagens: [caminho].
Formato 1080x1350 com margem pensando no corte do Facebook 1080x1080: logo, título, CTA e o elemento principal da imagem ficam no centro 1080x1080. Só fita e texto legal podem ficar fora.
Explico como para um colega: a primeira leitura é o título; a segunda a oferta; a terceira o CTA. Destaque partes do texto (título e corpo) com cor ou peso na linha que já usamos no cliente, no máximo 2 destaques por peça.
Um único elemento de maior contraste por peça: o CTA, na cor do cliente, visível, texto longo em duas linhas sem encolher a fonte.
Valores e datas idênticos entre todas as peças. Sem promessa que não esteja no texto.
Faça SOMENTE o feed. Story depois que eu aprovar.
```

## 5. Criativo de tráfego, story (após aprovação do feed)
```
/fluxo-v4-jamilly Versão story (1080x1920) das peças aprovadas de [cliente], link do feed: [Figma].
Mesma hierarquia e mesmo texto; recompor para vertical, nada nos ~250px do topo e ~340px do rodapé, título mínimo 100px, overlay se houver foto. Uma prancheta por peça: "[nome do feed] Story".
```

## 6. Vídeo com gravação do cliente (Sonnet médio ou Opus baixo)
```
/fluxo-v4-jamilly Vídeo para [cliente]. Materiais: [pasta Drive/PC]. Roteiro: [caminho | não tem].
1) Inventarie os arquivos (duração, quem fala, assunto) e organize por número de uso.
2) Sem roteiro: roteirize o bruto com a skill de roteirização do GitHub e me mostre a ordem e a temática para aprovar ANTES de editar. Se a skill não estiver instalada, me peça o link uma vez.
3) Edite: corte só de silêncio e erro, jump cuts naturais, legenda minúscula e legível (vpia-legendas-que-prendem), zooms planejados e B-roll (vpia-motion-e-insercoes), trilha e mixagem (vpia-trilha-e-mixagem), card final.
4) Formato [9:16 / 16:9], duração alvo [s], legenda [estilo].
5) Verificação antes de entregar: contagem de segmentos, duração, áudio sem clip, legenda dentro da safe zone.
CapCut: seguir as regras absolutas do CLAUDE.md (fechado, backup, projeto novo, verificação por Python).
```

## 7. Motion de texto (Sonnet médio, Opus médio se complexo)
```
/fluxo-v4-jamilly Motion de texto para [cliente]. Referências: [caminho/links]. Figma: [link]. Texto exato: [caminho]. Duração: [s]. Formato: [9:16/1:1/16:9].
Fase 1: monte os frames brutos no Figma (um frame por beat, nomeados "Beat 01"...). Pare e me avise.
Fase 2 (só depois do meu OK): transforme em vídeo com a skill [motion-graphics | kinetic-typography | hyperframes | remotion], com easing suave, entrada 500-800 ms, SFX de transição em tudo que se move, trilha [estilo].
```

## 8. Vídeo longo / YouTube / formato especial (Opus médio)
```
/fluxo-v4-jamilly Vídeo para [YouTube/outro] de [cliente]. Tema: [tema]. Material: [caminho]. Duração: [min].
Estruture: gancho nos 5 primeiros segundos, capítulos, retenção a cada 20-30 s, capa e título (3 opções de cada). Use general-video ou short-form-video conforme o formato e entregue o plano de edição antes de renderizar.
```

## 9. LP para GreatPages (Sonnet médio)
```
/greatpages-lp LP para [cliente]. Base: [caminho/link da LP que eu fiz]. Objetivo: [lead/WhatsApp/simulação].
Mantenha a estrutura e o visual da base; troque só o que eu listar: [lista]. Texto exato: [caminho]. Imagens: [caminho] (subir em CDN externo).
Entregue o bloco único pronto para colar, com espaço da tag V4, CSS isolado, SEO/OG 1200x630, favicon do cliente, CTA verde levando ao WhatsApp [número], eventos no dataLayer. Teste em 1440 e 390.
```

## 10. LP dinâmica e complexa (Opus médio)
```
/site-premium Site/LP para [cliente]. Objetivo: [objetivo]. Público: [público]. Referências: [caminho/links].
Seções: [lista]. Identidade: [hex, fontes, logo: caminho]. Textos exatos: [caminho]. Imagens: [caminho].
Movimento: um efeito por seção, escolhendo entre os componentes do template e da skill site-motion-componentes (hero, scroll pinado, horizontal, 3D, texto animado). 3D: [forma | modelo .glb | nenhum]. Spline só se o modelo for complexo.
Mobile primeiro, conteúdo visível mesmo sem animar, CTA verde, sem menu no topo se for LP de ação, SEO/AEO/GEO completos. Rode tsc e build, confira no navegador e publique na Vercel; me devolva o link.
```

## 11. Link de aprovação / bio (Haiku médio)
```
/aprovacao-conteudo-v4og Link de aprovação de [mês] para [cliente]. Conteúdos: [pasta]. Equipe e e-mails: [lista].
Mesmo padrão dos anteriores, favicon = logo do cliente, abre em qualquer celular. Publique na Vercel e me dê o link.
```
```
/fluxo-v4-jamilly Link da bio de [cliente]. Links: [lista]. Identidade: [hex, fonte, logo]. Página leve, botões grandes, CTA verde, favicon = logo, publicar na Vercel.
```

## 12. Apresentação (Sonnet baixo)
```
/fluxo-v4-jamilly Apresentação [tipo: check-in/sprint/proposta] de [cliente]. Dados: Looply (consultar_checkins, consultar_funil, consultar_roas_mensal) e Meta. Padrão: 12 slides, começa pelo aprovado, dado real com fonte, fecha com custo para resultado e próximos passos. Visual V4: Bebas Neue + Work Sans, logo do cliente e V4 no topo. Entregue em [Slides | pptx].
```

## 13. Ajuste pedido pelo Filipe/cliente (Sonnet médio)
```
/fluxo-v4-jamilly Ajuste em [cliente]. Pedido literal: "[colar exatamente]". Arquivo: [link Figma].
Mexa SOMENTE no que foi pedido; "remover" é apagar; não redesenhar geometria nem mudar formato. Liste o que ficou igual. Indique na lateral o que foi ajustado e prepare a mensagem de aviso com o link (não envie).
```

## 14. Fechamento do dia (Haiku/Sonnet baixo)
```
/fluxo-v4-jamilly Fechamento do dia. Atualize o Obsidian: reuniões de hoje (Calendar + notas), o que cada cliente aprovou ou pediu, pendências e próximos passos, e qualquer aprendizado novo de arte em 3 Feedbacks. Liste o que ficou aguardando retorno.
```
