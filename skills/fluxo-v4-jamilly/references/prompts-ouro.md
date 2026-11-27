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
Post [NN] não tem foto: crie o prompt de imagem FORA da prancheta, à direita, no frame "Prompt NN". Obedeça a identidade do cliente (o que a marca vende, hex, luz e vetos do Obsidian), no modelo de references/prompt-fora-da-prancheta.md. Sem prompt genérico e sem texto dentro da foto. Monte a arte com a imagem ou um placeholder do mesmo enquadramento.
Antes de montar, preencha a tabela de variedade (peça, ângulo, forma do título, layout, fundo, imagem, destaque com a palavra e a forma) e corrija as repetições.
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
Antes de desenhar, leia a peça em quatro camadas, como nas peças de Italínea, Renan e com a Tati: um trabalho só (objetivo, uma pessoa, um formato); o olho vai título, oferta, CTA; um ou dois destaques na palavra que carrega a ideia, na mesma linha, um tom só; o CTA é o maior contraste, na cor da marca. Um estranho entende o que está à venda em um segundo. Número e condição só se estiverem no texto do cliente.
Destaque partes do texto (título e corpo) com cor, peso, tarja ou número grande, variando a forma entre peças seguidas, no máximo 2 destaques por peça. Quando todas as condições importam, todas com o mesmo peso.
Um único elemento de maior contraste por peça: o CTA, na cor do cliente, visível, texto longo em duas linhas sem encolher a fonte. Verde de botão só quando a identidade do cliente pede verde no CTA. Em LP da V4 o botão é verde; aqui não.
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

Skill do dia a dia: `link-aprovacao-jamilly`. Ela cria a pasta, preenche o `config.js`, confere e publica. `aprovacao-conteudo-v4og` é o caminho antigo e só vale se a ferramenta `entregar_aprovacao` estiver conectada.

```
/link-aprovacao-jamilly Link de aprovação de [mês] para [cliente].
Arquivos: [caminho dos posts/vídeos] (se não disser, procure no registro e em Downloads).
Legendas exatas: [Doc/nota/caminho].
E-mails: use os do registro; adicione: [extras].
Logo: do registro ou [caminho]. Favicon = logo do cliente.
Publique na Vercel e me devolva o link.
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


## Vídeo: quatro situações (Método Vídeo Pro IA + retenção)
Skills: vpia-direcao-de-edicao, vpia-preparo-e-cor, vpia-cortes-precisos, vpia-legendas-que-prendem, vpia-motion-e-insercoes, vpia-trilha-e-mixagem, vpia-entrega-com-checklist. Dicas de retenção vêm de artigos e análises de criadores internacionais (terceiros); valide no gráfico de retenção.

### Cliente com roteiro (Sonnet médio (Opus baixo se for longo), 9:16 reels ou 16:9 YouTube)
**Separe antes:** Pasta do cliente com os takes (vídeo e voz); Roteiro aprovado (ordem e texto); Vídeo de referência de estilo (se tiver); Logo, paleta, fonte e card de contato; Sons do cliente (pop, clique), se houver; Duração alvo e formato.

**Passo a passo**
1. Mapear a pasta: Classifique cada arquivo: take principal, voz separada, referência, B-roll, marca, sons. Referência citada e ausente: pergunte; nunca invente o estilo.
2. Ler a referência como receita: Anote em números: palavras por bloco, posição da legenda, tempo entre cortes, zooms por minuto, dB da música, final.
3. Plano curto: Objetivo, formato, ordem das falas conforme o roteiro, onde entram zoom, B-roll e telas de motion.
4. Preparar o material: iPhone 4K HDR vira 1080x1920 SDR leve no ffmpeg; B-roll pesado vira 1080p; correção de cor sutil.
5. Transcrever: Whisper large-v3 com tempo por palavra; cada palavra tem índice.
6. Cortes precisos: Última versão completa de cada frase; corte no silêncio (janela de 150 ms); pausas acima de 0,3 s viram cerca de 0,16 s.
7. Conferir os cortes: Transcreva o áudio editado de novo e leia: sobrou repetição? comeu palavra?
8. Legenda: 2 a 5 palavras por bloco, 2 linhas no máximo, mesmas palavras da fala, nunca sobre o rosto.
9. Inserções presas à fala: Zoom, B-roll, tela de motion e card final ancorados em frases da transcrição.
10. Trilha e mixagem: Voz a -14 LUFS, música 18 a 25 dB abaixo, ducking, efeitos a 20% da voz.
11. Checklist e entrega: Assistir inteiro com som no tamanho do celular; versão numerada v01; salvar onde a pessoa vai achar.

**Dicas**
- Edição boa começa com decisão clara, não com efeito: plano curto antes de abrir o editor.
- Referência vira número ("legenda de até 2 linhas a 70% da altura"), nunca adjetivo ("dinâmico").
- Câmera parada por padrão; 2 a 3 zooms suaves por minuto, nos momentos de impacto, com whoosh.
- Corte bom é o que ninguém percebe: corte no silêncio e confira transcrevendo de novo.
- Uma legenda só por vídeo e 1 palavra-chave em destaque por frase importante.
- Voz manda: música a 18 a 25 dB abaixo; confira no fone e no alto-falante do celular.
- Nada de travessão na tela, nenhum texto sobre o rosto, só o logo do cliente.
- Versões v01, v02, v03; nunca sobrescreva uma entregue. Ajuste: trecho + problema + o que muda + o que fica igual.
- Mesma correção falhou duas vezes: pare e diagnostique, não refaça no escuro.
- Gancho: nos primeiros 3 segundos mostre o resultado ou a promessa; em vídeo longo, mostre a promessa em ação nos primeiros 30 segundos.
- Quebra de padrão (mudar plano, zoom, gráfico ou B-roll) a cada 1 a 3 s em reels e a cada 10 a 30 s em vídeo longo; confira o gráfico de retenção no Studio e ajuste.
- Alterne plano aberto, médio e fechado: em reels, troque o enquadramento a cada 1 a 2 s.
- J-cut e L-cut: o áudio entra antes da imagem (J) ou continua depois dela (L). Corte a imagem quando a pessoa precisa de informação nova; separe áudio e vídeo e use crossfade no áudio.
- Retention editing: o que PRENDE (gancho) e o que MANTÉM (informação nova de forma progressiva). Corte enrolação e ordene por causa e efeito.
- Legenda palavra por palavra com cor de destaque na palavra-chave e punch-in nas palavras fortes (linha Hormozi). Sobre efeito sonoro as fontes divergem: teste com e sem.

**Prompt**
```
/vpia-direcao-de-edicao Vídeo para [cliente] com roteiro.
Pasta: [caminho]. Roteiro: [caminho]. Referência de estilo: [caminho | não tem]. Marca (logo, paleta, fonte, card): [caminho]. Formato: [9:16 | 16:9]. Duração alvo: [s]. Legenda: [pílula na palavra ativa | digitação | duas linhas | minúscula].
Siga o Método Vídeo Pro IA, nesta ordem:
1) Mapeie a pasta (take, voz, referência, B-roll, marca, sons). Se a referência citada não estiver na pasta, pergunte antes.
2) Leia a referência como receita, em números, e me mostre um plano curto (objetivo, formato, ordem do roteiro, onde entram zoom, B-roll e telas de motion). Defina o gancho (resultado ou promessa nos primeiros 3 s; em vídeo longo, promessa em ação nos primeiros 30 s) e a cadência de quebra de padrão (reels: a cada 1 a 3 s, alternando plano aberto, médio e fechado; longo: a cada 10 a 30 s). Espere meu OK.
3) Prepare o material (vpia-preparo-e-cor): iPhone HDR para 1080x1920 SDR, B-roll em 1080p, cor sutil e natural.
4) Transcreva com tempo por palavra e corte (vpia-cortes-precisos): última versão completa de cada frase, corte no silêncio, pausas acima de 0,3 s para cerca de 0,16 s, limiar de -45 dB; use J-cut e L-cut (áudio entra antes ou sai depois da imagem, com crossfade) para a fala fluir; ordene por causa e efeito e corte enrolação; confira transcrevendo de novo.
5) Legenda (vpia-legendas-que-prendem): 2 a 5 palavras por bloco, máximo 2 linhas, mesmas palavras da fala, margem de 110 px, nunca sobre o rosto, 1 palavra-chave por frase.
6) Inserções (vpia-motion-e-insercoes): câmera parada, 2 a 3 zooms por minuto com whoosh, B-roll e telas de motion da marca presas a frases da transcrição, card final.
7) Trilha e mixagem (vpia-trilha-e-mixagem): voz a -14 LUFS, música 18 a 25 dB abaixo, ducking, efeitos a 20%.
8) Entrega (vpia-entrega-com-checklist): checklist completo, assista inteiro, versão v01, salve ao lado dos originais. Depois de publicar, leia o gráfico de retenção e me diga onde cai para ajustarmos.
Regras: só material e logo do cliente; sem travessão na tela; nada sobre o rosto. CapCut: fechado, backup com timestamp, projeto novo, verificação por Python.
```

### Cliente sem roteiro (Sonnet médio ou Opus baixo, 9:16 ou 16:9)
**Separe antes:** Pasta de vídeos soltos (Drive ou PC); Objetivo do vídeo e público; Marca do cliente; Referência de estilo, se tiver.

**Passo a passo**
1. Inventário: Liste cada arquivo: duração, quem fala, assunto, qualidade de áudio.
2. Transcrever tudo: Whisper com tempo por palavra em todos os arquivos.
3. Agrupar por tema: Junte trechos do mesmo assunto; descarte repetição e conversa fora do tema.
4. Roteirizar: Proponha um roteiro: gancho, desenvolvimento, prova, chamada para ação, usando só falas reais do cliente (skill de roteirização do GitHub).
5. Numerar: Cada trecho recebe um número de uso e a ordem; título do vídeo.
6. Avaliar: Ordem e temática fazem sentido? Há buraco de informação? Falta algum trecho a gravar?
7. Parar e aprovar: Mostre a ordem para você aprovar antes de editar.
8. Seguir o fluxo com roteiro: Depois do OK, repita os passos do fluxo "Cliente com roteiro".

**Dicas**
- Primeiro organize por número de uso; só depois edite.
- Roteiro só com falas reais do cliente: não invente frase que ele não disse.
- Se a ordem não faz sentido, diga qual gravação falta em vez de forçar.
- Mapeie a pasta antes (take, voz, B-roll, marca) e confirme qual é o take principal quando houver dois.
- Cada vídeo tem um objetivo único: o que a pessoa sente ou faz no fim.
- Todas as dicas de corte, legenda, trilha, checklist e retenção do fluxo com roteiro valem aqui.
- Escolha o gancho entre as falas reais: a frase mais forte vai para os primeiros 3 s, mesmo que esteja no meio da gravação.
- Ordene por causa e efeito e traga informação nova de forma progressiva: cada trecho precisa dar um motivo para continuar assistindo.

**Prompt**
```
/vpia-direcao-de-edicao Vídeo para [cliente] SEM roteiro.
Materiais: [pasta Drive/PC]. Objetivo: [objetivo]. Público: [público]. Marca: [caminho]. Formato: [9:16 | 16:9]. Duração alvo: [s].
Fase 1, organizar (não edite ainda):
1) Inventarie todos os arquivos (duração, quem fala, assunto, qualidade do áudio) e transcreva com tempo por palavra.
2) Agrupe por tema e descarte repetição e conversa fora do assunto.
3) Roteirize com a skill de roteirização do GitHub usando SÓ falas reais do cliente: gancho (a frase mais forte, para os primeiros 3 s), desenvolvimento em ordem de causa e efeito com informação nova a cada trecho, prova, chamada para ação. Numere cada trecho (ordem de uso) e sugira título.
4) Avalie se a ordem e a temática fazem sentido e liste o que falta gravar.
5) Mostre a tabela (nº, arquivo, trecho, tema) e PARE para eu aprovar.
Fase 2, só depois do meu OK: execute o fluxo completo do Método Vídeo Pro IA (preparo e cor, cortes precisos, legenda, inserções, trilha e mixagem, checklist de entrega), versão v01.
Sem travessão na tela, nada sobre o rosto, só o logo do cliente.
```

### Motion só de texto (Sonnet médio (Opus médio se complexo), 9:16, 1:1 ou 16:9)
**Separe antes:** Texto exato de cada tela; Referências de motion; Arquivo do Figma com a marca; Paleta, fonte e logo; Duração e trilha.

**Passo a passo**
1. Referências: Anote em números: entrada, saída, duração por tela, tamanho do texto.
2. Beats: Divida o texto em beats (uma ideia por tela).
3. Frames brutos no Figma: Um frame por beat ("Beat 01"...), cores só da paleta da marca.
4. Parar: Avise para você ajustar manualmente.
5. OK seu: Só depois da sua aprovação segue.
6. Animar: Transformar em vídeo: entradas e saídas suaves, texto cinético.
7. Som: Efeito de transição em tudo que se move, a 20% da voz/trilha.
8. Conferir e entregar: Legibilidade, margens, checklist; versão v01.

**Dicas**
- Frames primeiro no Figma, vídeo depois do seu OK.
- Cores só da paleta: fundo claro com texto escuro da marca, ou fundo da marca com texto branco.
- Entradas que funcionam: wipe diagonal com borda na cor de destaque, deslize lateral com motion blur, palavras subindo por máscara.
- Elementos entram com mola e leve desfoque e saem mais rápido do que entraram.
- Listas numeradas (01 a 04), contadores e grade de ícones explicam melhor que texto solto.
- Misture os tipos de tela: repetir a mesma tela dez vezes vira papel de parede.
- Efeito sonoro baixo, só nas viradas, sentido e não ouvido.
- Sem travessão no texto da tela; título nunca abaixo de 100 px em vertical.
- Mude algo na tela a cada 1 a 3 s (texto, cor, escala, ícone ou plano) para quebrar o padrão previsível; a primeira tela já traz o resultado ou a promessa.
- Palavra por palavra com destaque de cor na palavra-chave funciona para segurar leitura rápida.

**Prompt**
```
/vpia-motion-e-insercoes Motion só de texto para [cliente]. Texto exato: [caminho]. Referências: [caminho/links]. Figma da marca: [link]. Paleta, fonte e logo: [dados]. Formato: [9:16 | 1:1 | 16:9]. Duração: [s]. Trilha: [estilo].
Fase 1: divida o texto em beats (uma ideia por tela) e monte os frames brutos no Figma, um por beat, nomeados "Beat 01"..., só com cores da paleta e margens seguras. Pare e me avise.
Fase 2, só depois do meu OK: transforme em vídeo ([motion-graphics | kinetic-typography | hyperframes | remotion]). Entradas por wipe diagonal, deslize com motion blur ou palavras subindo por máscara; mola com leve desfoque na entrada e saída mais rápida; alterne os tipos de tela (lista numerada, contador, grade de ícones). Efeito sonoro a 20% do volume, só nas viradas; trilha 18 a 25 dB abaixo da voz, se houver.
A primeira tela (3 s) traz o resultado ou a promessa; algo muda na tela a cada 1 a 3 s. Tudo preso aos beats em um arquivo de dados. Sem travessão. Entregue v01 e rode o checklist de entrega.
```

### Só animação (Opus médio (ou Sonnet médio), 9:16, 1:1 ou 16:9)
**Separe antes:** Briefing da mensagem e do público; Texto ou roteiro de narração; Marca (cores, fontes, logo); Referências de estilo; Locução: sua voz ou voz sintética.

**Passo a passo**
1. Mensagem: O que a pessoa deve sentir ou fazer no fim.
2. Storyboard: Cenas em beats com texto, visual e duração; frames no Figma.
3. Aprovação: Você ajusta e aprova o storyboard.
4. Animação por código: Cenas animadas (Remotion, HyperFrames ou motion graphics) com elementos da marca: gráficos, ícones, números, mapas.
5. Locução: Sua voz gravada ou voz sintética em português do Brasil; sincronize pela fala.
6. Trilha e SFX: Música 18 a 25 dB abaixo da voz, efeitos a 20% nas viradas.
7. Renderizar mudo e mixar: Vídeo mudo no editor e mixagem no ffmpeg para controlar cada volume.
8. Checklist e entrega: Texto, margens, áudio, formato; versão v01.

**Dicas**
- Sem footage: tudo é desenhado, então a marca precisa estar nos tokens (cores, fontes, logo).
- Cada elemento nasce numa frase da narração, nunca num segundo chutado.
- Misture tipos de cena: conceito, lista, número, gráfico de barra, grade de ícones.
- Renderize o vídeo mudo e mixe o áudio no ffmpeg: mais rápido e preciso.
- Voz a -14 LUFS e música 18 a 25 dB abaixo, ducking quando fala.
- Ferramenta paga de geração de vídeo (Higgsfield) só se você pedir; o padrão é animação por código.
- Ouça no fone e no alto-falante do celular antes de entregar.
- Gancho nos primeiros 3 s (resultado ou promessa) e mudança de cena a cada 1 a 3 s em curto; em longo, reengaje a cada poucos minutos com virada, dado ou cena nova.
- J-cut e L-cut também valem na animação: a narração da próxima cena entra antes da imagem para a transição não parecer corte seco.

**Prompt**
```
/vpia-motion-e-insercoes Vídeo só de animação (sem gravação) para [cliente]. Mensagem: [o que a pessoa deve sentir ou fazer]. Público: [público]. Roteiro/narração: [caminho]. Marca: [cores hex, fontes, logo]. Referências: [caminho/links]. Formato: [9:16 | 1:1 | 16:9]. Duração: [s]. Locução: [minha voz em [arquivo] | voz sintética pt-BR].
Fase 1: monte o storyboard em beats (texto, visual, duração) com frames no Figma, só com a paleta da marca. Pare para eu aprovar.
Gancho: resultado ou promessa nos primeiros 3 s. Fase 2, depois do OK: anime por código ([remotion | hyperframes | motion-graphics]); cada elemento ancorado a uma frase da narração em um arquivo de dados; alterne tipos de cena (conceito, lista numerada, contador, gráfico, grade de ícones); entradas com mola e leve desfoque, saída mais rápida.
Áudio: voz a -14 LUFS, música 18 a 25 dB abaixo com ducking, efeitos a 20% nas viradas; renderize o vídeo mudo e mixe no ffmpeg.
Não use geração de vídeo paga sem eu pedir. Sem travessão. Entregue v01 com o checklist de entrega.
```
