# Materiais do dia a dia: passo a passo, critérios e prompts completos

Antes de começar: leia G:\Meu Drive\V4\1 Clientes\[cliente] (nota do cliente e "Feedbacks e ajustes"); o que estiver lá vale mais que regra geral. Use o texto exato dos arquivos, sem reescrever nem inventar número, preço ou prazo.

# Social

## Planejamento
Modelo: Sonnet médio. Formato: Tabela por conteúdo + Doc.

**Separe antes:** Nota do cliente no Obsidian; Check-ins e identidade visual no Looply; Reuniões recentes (2 Reuniões); Pacote do mês: nº de carrosséis, estáticos, reels e se tem story; Referências e materiais do cliente (pasta).

**Passo a passo**
1. Ler o histórico: Nota do cliente, feedbacks e ajustes, últimas reuniões. É onde estão as restrições que o cliente falou só de boca.
2. Puxar dados: Looply: consultar_checkins e consultar_identidade_visual.
3. Ver o mês anterior: Liste o que foi publicado para não repetir tema nem post sugerido.
4. Fechar o pacote: Quantos carrosséis, estáticos e reels; story sim ou não (define 1080x1350 ou também 1080x1920).
5. Pesquisar: Referências visuais e o que performa na rede e nos concorrentes (skill de planejamento).
6. Escrever a copy: Título, slides, legenda e CTA de cada conteúdo, sem cara de IA e sem concorrente.
7. Montar a tabela: Data, tipo, tema, objetivo, copy exata, referência, imagem necessária (existe? sim/não), formato.
8. Revisar: Leia em voz alta e confira números e nomes (Italínea, Não + Pelo, grafias do cliente).
9. Salvar e enviar: Obsidian em 1 Clientes e Google Docs; envie para aprovação.

**Prompt**
```
/fluxo-v4-jamilly Planejamento de social media de [mês] para [cliente].
Contexto: leia a nota do cliente no Obsidian, os últimos check-ins e a identidade visual no Looply (consultar_checkins, consultar_identidade_visual) e as reuniões recentes de 2 Reuniões.
Pacote: [N] carrosséis, [N] estáticos, [N] reels. Story: [sim/não].
Referências: [caminho]. Materiais do cliente: [caminho].
Entregue em tabela por conteúdo: data, tipo, tema, objetivo, copy exata (título, slides, legenda, CTA), referência visual, imagem necessária (existe na pasta? sim/não + prompt se não), formato.
Regras: copy original sem cara de IA, sem travessão, benefício primeiro, sem concorrente, número só com fonte. Use planejamento-copy-referencias para pesquisar referências.
Salve no Obsidian em 1 Clientes\[cliente] e, se eu pedir, suba no Google Docs.
```

## Carrossel
Modelo: Sonnet médio. Formato: 1080x1350 por slide.

**Separe antes:** Pasta de textos (texto exato); Pasta de imagens (só estas serão usadas); Pasta de referências; Link do Figma do cliente; Identidade: fonte, cores e logo.

**Passo a passo**
1. Confirmar o formato: Sem story no pacote: tudo em 1080x1350. Tudo importante dentro do centro 1080x1080.
2. Nomear a prancheta: Data, tipo e número. Ex.: 01.01 Carrossel 1. Um slide por frame, numerado.
3. Ler referências: Pegue layout e clima; não copie.
4. Aplicar o texto exato: Palavra por palavra. Destaque uma palavra-chave por slide.
5. Posicionar imagens: Só da pasta indicada, e só se condiz com o conteúdo. Foto inteira, sem achatar nem desfocar.
6. Compor: Título forte, corpo menor, espaço acima e abaixo, chapas sólidas para texto, grade alinhada.
7. Acabamento premium: Padrão Apple: poucas cores, muito espaço, ícone de linha refinado, sem vetor decorativo, degradê nunca sobre o produto.
8. Conferir: Leia em voz alta na ordem dos blocos; sem numeração decorativa nem "SWIPE"; margem 1080x1080.
9. Entregar: Figma em camadas editáveis; avise na lateral o que fez.

**Critérios de composição**
- Espaço: Tudo importante no centro 1080x1080; Respiro acima e abaixo do título; margem lateral mínima; Sem buraco entre blocos nem elementos colados
- Enquadramento: Foto inteira, ponto importante em evidência; Texto nunca sobre rosto ou objeto principal; Mesmo eixo de título e logo em todos os slides
- Layout: Um alinhamento por slide, o mesmo em todos; Capa forte e último slide com CTA; Sem numeração decorativa nem “SWIPE”
- Assets: Foto real do cliente; sem banco de imagem; Ícone de linha refinado; check em selo; Mockup de interface quando a legenda cita bio, link ou WhatsApp

**Prompt**
```
/fluxo-v4-jamilly Produção de feed para [cliente]. Este cliente não tem story no pacote: posts 1080x1350.
Nesta etapa NÃO faça vídeos: só carrossel.
Prancheta: "DD/MM Tipo NN" (ex.: 01.01 Carrossel 1).
Referências (siga layout e clima, não copie): [caminho]
Texto exato (palavra por palavra): [caminho]
Imagens (use só estas): [caminho]
Critérios: arte autêntica; nenhuma imagem que não condiga com o conteúdo; destaque e respiro no texto; tudo importante dentro do centro 1080x1080.
Acabamento premium no padrão Apple: grade clara, margens generosas, poucas cores, chapas sólidas para texto, elementos alinhados, sem vetor decorativo, ícone de linha refinado.
Fonte e cores do cliente; se a fonte não existir no Figma, recrie com Figtree copiando as métricas e avise.
Entregue no Figma em camadas editáveis, arquivo [link]. Depois leia cada peça em voz alta e rode o checklist.

Composição: tudo importante no centro 1080x1080, respiro acima e abaixo do título, sem buraco entre blocos; foto inteira com o ponto importante em evidência e texto nunca sobre o rosto; um alinhamento por slide, o mesmo em todos, capa forte e último slide com CTA; só foto real do cliente, ícone de linha refinado, mockup de interface quando a legenda citar bio, link ou WhatsApp.
```

## Estático
Modelo: Sonnet médio. Formato: 1080x1350.

**Separe antes:** Texto exato do post; Imagem do post (ou nenhuma); Referência de layout; Identidade do cliente.

**Passo a passo**
1. Prancheta: Ex.: 03.02 Estático 2.
2. Hierarquia: Primeira leitura: título; segunda: apoio; terceira: CTA ou assinatura.
3. Imagem: Foto inteira de fundo ou recorte limpo; overlay de contraste obrigatório sob texto.
4. Texto: Destaque e espaçamento: título forte, corpo menor, uma palavra-chave em destaque.
5. Post sem foto: Claude escreve o prompt de imagem fora da prancheta, à direita, no frame Prompt NN. O prompt obedece a identidade (produto da marca, hex, luz, vetos). Modelo em references/prompt-fora-da-prancheta.md. Monta a arte com a imagem ou um placeholder do mesmo enquadramento.
6. Conferir: Margem 1080x1080, leitura em voz alta, imagem sem defeito de IA (mãos, dedos, textura).
7. Entregar: Figma em camadas editáveis.

**Critérios de composição**
- Espaço: Centro 1080x1080 com o essencial; Respiro generoso em volta do título; Um elemento dominante por peça
- Enquadramento: Foto inteira com overlay sob texto; Aproxime e tire céu e chão que sobram; Letreiro e logo na foto legíveis
- Layout: Um alinhamento só, centralizado de preferência; Primeira leitura título, depois apoio, depois assinatura; Peça orgânica leva a marca (logo ou cor)
- Assets: Foto antes do enfeite: sem vetor decorativo; Sem foto: prompt de imagem completo ao lado; Imagem de IA com mãos e textura conferidas

**Prompt**
```
/fluxo-v4-jamilly Estático para [cliente], 1080x1350, prancheta "DD/MM Estático NN".
Texto exato: [caminho]. Imagem: [caminho | sem foto]. Referência: [caminho].
Sem foto: crie o prompt de imagem FORA da prancheta, à direita, no frame "Prompt NN". Obedeça a identidade do cliente (o que a marca vende, cores hex, luz e vetos do Obsidian). Sem prompt genérico. Texto, preço e logo em camada, nunca dentro da foto. Modelo: references/prompt-fora-da-prancheta.md.
Texto legível com overlay de contraste, destaque de uma palavra-chave, respiro generoso, acabamento premium padrão Apple.
Entregue em camadas editáveis no Figma.

Composição: centro 1080x1080 com o essencial, um elemento dominante, foto inteira com overlay sob o texto, céu e chão que sobram cortados, um alinhamento só (centralizado de preferência), peça com cara de orgânico leva logo ou cor da marca.
```

## Capa de reels
Modelo: Sonnet médio. Formato: 1080x1920.

**Separe antes:** Título (texto exato); Foto de fundo; Identidade do cliente.

**Passo a passo**
1. Prancheta: DD/MM Capa Reels NN.
2. Zona segura: Topo ~250 px e rodapé ~340 px livres; o grid do perfil corta no centro 1080x1350, então o título fica nessa faixa.
3. Título: Mínimo 100 px; especifique o px de cada bloco ao final.
4. Foto: Inteira de fundo, com overlay de contraste.
5. Conferir: Sem emoji, sem "SWIPE", sem numeração decorativa.

**Critérios de composição**
- Espaço: Topo cerca de 250 px e rodapé cerca de 340 px livres; Título dentro da faixa 1080x1350; Margem lateral mínima de 4%
- Enquadramento: Rosto ou assunto inteiro na faixa central; Foto inteira sem esticar; Overlay de contraste
- Layout: Título 100 px ou mais, px de cada bloco listado; Hierarquia: kicker, título, selo; Sem palavra órfã
- Assets: Foto real do cliente; Selo-ícone da marca; Sem emoji nem “SWIPE”

**Prompt**
```
/fluxo-v4-jamilly Capas de reels para [cliente], 1080x1920, uma prancheta por reel: "DD/MM Capa Reels NN".
Títulos (texto exato): [caminho]. Título nunca abaixo de 100 px; liste o px de cada bloco ao final.
Foto inteira de fundo [caminho], overlay de contraste obrigatório, texto dentro da safe zone do Instagram (topo ~250 px e rodapé ~340 px livres; título na faixa central 1080x1350).
Sem emoji, sem "SWIPE", sem numeração decorativa.

Composição: título na faixa central 1080x1350, rosto ou assunto inteiro, margem lateral mínima de 4%, kicker, título e selo na hierarquia, sem palavra órfã.
```

# Tráfego

## Feed
Modelo: Sonnet médio. Formato: 1080x1350 (corte 1080x1080).

**Separe antes:** Objetivo, oferta e público; Texto exato de cada peça e quantas são; Imagens; Referências; Critérios de destaque do texto.

**Passo a passo**
1. Objetivo: Leads, vendas ou visita. Define o CTA.
2. Formato: 1080x1350 com margem pensando no corte do Facebook em 1080x1080: logo, título, CTA e o elemento principal da imagem no centro.
3. Hierarquia: Primeira leitura título, segunda oferta, terceira CTA.
4. Destaques: Destaque partes do título e do corpo (máximo 2 por peça), na linha do cliente.
5. CTA: Único elemento de maior contraste; na cor do cliente; texto longo em duas linhas, sem encolher fonte.
6. Consistência: Valores e datas idênticos entre todas as peças.
7. Só o feed: Mostre para aprovação. Story só depois do OK.
8. Task: Abra a task de criativo no Ekyte com o brief.

**Critérios de composição**
- Espaço: Centro 1080x1080 com logo, título, CTA e elemento principal; Mesmo respiro entre condições; Só fita e texto legal fora do centro
- Enquadramento: Fachada aproximada, menos chão e céu; Letreiro legível e nunca coberto; Ponto principal fora das bordas que o Facebook corta
- Layout: Primeira leitura título, segunda oferta, terceira CTA; CTA é o maior contraste, na cor do cliente; Condições com o mesmo peso; um alinhamento só
- Assets: Foto real do cliente; sem banco de imagem; Logo correta, topo ou centro; Valores e datas idênticos entre as peças

**Prompt**
```
/fluxo-v4-jamilly Criativos de tráfego para [cliente]. Objetivo: [leads/vendas/visita]. Oferta: [oferta]. Público: [público].
Referências: [caminho]. Texto exato ([N] peças, uma por bloco): [colar]. Imagens: [caminho].
Formato 1080x1350 com margem pensando no corte do Facebook 1080x1080: logo, título, CTA e o elemento principal da imagem ficam no centro 1080x1080. Só fita e texto legal podem ficar fora.
Antes de desenhar, leia em quatro camadas: um trabalho só; título, oferta, CTA; um ou dois destaques na palavra, na mesma linha; CTA é o maior contraste, na cor da marca. Um estranho entende a peça em um segundo.
Um único elemento de maior contraste por peça: o CTA, na cor do cliente, visível; texto longo em duas linhas sem encolher a fonte.
Valores e datas idênticos entre todas as peças. Sem promessa que não esteja no texto.
Faça SOMENTE o feed. Story depois que eu aprovar.

Composição: fachada aproximada (menos chão e céu), letreiro legível, ponto principal dentro do centro 1080x1080, um alinhamento, condições com o mesmo peso, CTA como maior contraste, logo correta, sem banco de imagem.
```

## Story
Modelo: Sonnet médio. Formato: 1080x1920.

**Separe antes:** Link do feed aprovado; Mesmo texto do feed.

**Passo a passo**
1. Esperar o OK: Só começa depois da aprovação do feed.
2. Recompor: Mesma hierarquia e mesmo texto, em vertical.
3. Zonas seguras: Nada nos ~250 px do topo nem nos ~340 px do rodapé.
4. Texto: Título mínimo 100 px; overlay se houver foto.
5. Nomear: "[nome do feed] Story".

**Critérios de composição**
- Espaço: Topo cerca de 250 px e rodapé cerca de 340 px livres; Título 100 px ou mais; Respiro igual ao do feed aprovado
- Enquadramento: Recompor a foto para vertical sem perder o ponto principal; Letreiro visível; Overlay se houver foto
- Layout: Mesma hierarquia e mesmo texto do feed; CTA visível dentro da zona segura; Um alinhamento
- Assets: Mesmas imagens e logo do feed aprovado; Frame nomeado com o nome do feed e Story

**Prompt**
```
/fluxo-v4-jamilly Versão story (1080x1920) das peças aprovadas de [cliente], link do feed: [Figma].
Mesma hierarquia e mesmo texto; recomponha para vertical, nada nos ~250 px do topo e ~340 px do rodapé, título mínimo 100 px, overlay se houver foto. Uma prancheta por peça: "[nome do feed] Story".

Composição: recomponha a foto para vertical sem perder o ponto principal, CTA dentro da zona segura, mesmas imagens e logo do feed aprovado.
```

# Vídeo

## Cliente com roteiro
Modelo: Sonnet médio (Opus baixo se for longo). Formato: 9:16 reels ou 16:9 YouTube.

**Separe antes:** Pasta do cliente com os vídeos gravados; Roteiro aprovado (ordem e texto); Vídeo de referência de estilo, se tiver; Logo, cores, fonte e cartão final; Para quem é o vídeo e a mensagem principal em uma frase; Formato e duração alvo.

**Passo a passo**
1. Dirigir antes de pedir: Responda as 3 perguntas do curso: qual a mensagem principal em uma frase? em que momento a atenção precisa ser presa? o que não pode disputar atenção com isso?
2. Montar o pedido nos 5 blocos: Material, Objetivo, Execução, Identidade e Limites. Pedido vago ("deixa profissional e dinâmico") obriga a IA a adivinhar.
3. Pedir o mapa de cortes: A IA propõe onde cortar silêncio e pausa longa, com início, fim, duração e motivo. Você aprova antes de ela aplicar.
4. Corte natural, não bruto: Só silêncio acima de 0,45 s, com 0,12 a 0,20 s de respiro de cada lado; nunca no meio da palavra nem na respiração entre ideias.
5. Seguir o roteiro: A ordem das falas é a do roteiro; a fala original não muda.
6. Legendas e destaques: No máximo 2 linhas, um destaque por frase, longe do rosto.
7. Movimento com função: Zoom e B-roll só onde reforçam a fala; uma ação visual por vez.
8. Prévia, sem exportar: A IA mostra a edição inteira com áudio e não renderiza a versão final sem seu OK.
9. Revisão pontual: Assista sem pausar. Depois liste problemas por tempo e peça correção só daquele trecho.
10. Exportar e entregar: Com seu "aprovado": exportar, versão v01, salvar ao lado dos originais.

**Dicas**
- Dirigir é diferente de pedir efeito: material, objetivo, estilo e o que não pode acontecer tornam o resultado repetível (Aula 04).
- Primeiro a mensagem, depois o movimento. Se a palavra entra com força, o resto fica calmo.
- Teste de cada efeito: se eu tirar esse elemento, a mensagem piora? Se não, tire (Aula 05).
- Cortar silêncio é o que a IA entende por "corte natural": respiro mantido, sem palavra comida, sem voz artificial.
- Corte seco demais não se disfarça com efeito: devolva 1 ou 2 frames de respiro.
- Depois da primeira versão não refaça do zero: peça ajuste pontual ("reduz o zoom, corrige a palavra, deixa mais espaço embaixo").
- Revisão do curso: assista sem pausar e depois volte em início e fim de cada corte, acentos, movimento brusco, texto fora da margem, imagem borrada e volume da música (Aula 07).
- Salve o modelo dos 5 blocos e só troque caminho e objetivo nos próximos vídeos.
- Gancho: nos primeiros 3 segundos mostre o resultado ou a promessa; em vídeo longo, a promessa em ação nos primeiros 30 segundos.
- Quebra de padrão (mudar plano, zoom, gráfico ou B-roll) a cada 1 a 3 s em reels e a cada 10 a 30 s em vídeo longo; confira o gráfico de retenção depois de publicar.
- J-cut e L-cut: o áudio da próxima frase entra antes da imagem (J) ou o da anterior continua depois (L), com crossfade, para a fala fluir sem corte seco.
- Retention editing: o que PRENDE (gancho) e o que MANTÉM (informação nova de forma progressiva). Corte enrolação e ordene por causa e efeito.

**Prompt**
```
/video-pro-direcao-criativa

1. MATERIAL
Pasta: [caminho]. Vídeo principal: [arquivo]. Roteiro: [arquivo]. Referência de estilo: [arquivo | nenhuma]. Logo e cartão final: [arquivo].

2. OBJETIVO
É para [público]. Mensagem principal em uma frase: [mensagem]. Gancho: mostrar [resultado ou promessa] nos primeiros 3 segundos. A atenção precisa ser presa em: [momento]. Formato [9:16 | 16:9], duração [s].

3. EXECUÇÃO
Corte os silêncios e as pausas longas, sem corte bruto: deixe um respiro curto de cada lado, nunca corte no meio de uma palavra nem a respiração entre ideias, e use J-cut e L-cut para a fala fluir. Antes de aplicar, me mostre o mapa de cortes (início, fim, duração e motivo). Siga a ordem do roteiro. Legendas em português, no máximo 2 linhas, um destaque por frase, sem cobrir o rosto. Mude o plano, dê zoom ou entre com B-roll a cada 1 a 3 segundos, só onde reforça a fala. Música baixa, voz sempre clara.

4. IDENTIDADE
Cores: [hex]. Fonte: [fonte]. Referência: [arquivo]. Tipografia limpa, movimentos discretos, sem transição gratuita.

5. LIMITES
Preserve a fala e a ordem do roteiro. Sem travessão no texto da tela. Só o logo do cliente. NÃO exporte a versão final antes da minha aprovação. Se faltar material, fonte ou algo que você não consiga fazer, avise antes e não invente.

Mostre a prévia da edição inteira com áudio e liste, por tempo, o que precisa de revisão.
```

**Pedidos de revisão**
```
Depois da prévia, peça pontual (não refaça do zero):
- "Volta no tempo [00:00]. Preserva o fim da fala, corrige a legenda e suaviza o zoom."
- "Reduz a intensidade dos zooms e deixa mais espaço na parte inferior."
- "Esse corte ficou seco: devolve um respiro de 2 frames."
- "A música está alta no trecho [00:00 a 00:00]. Abaixa e confere a voz."
Quando estiver bom: "Aprovado. Exporta em MP4 e salva ao lado dos originais como v01."
```

## Cliente sem roteiro
Modelo: Sonnet médio ou Opus baixo. Formato: 9:16 ou 16:9.

**Separe antes:** Pasta com todos os vídeos soltos (Drive ou PC); Para quem é e o objetivo do vídeo; Marca do cliente; Referência de estilo, se tiver.

**Passo a passo**
1. Entender o material: Peça para a IA assistir e ouvir todos os arquivos e dizer o que cada um tem: assunto, quem fala, qualidade do áudio.
2. Propor o roteiro: Com a skill de roteirização, ela monta a história só com falas reais do cliente: gancho, desenvolvimento, prova e chamada para ação.
3. Numerar: Cada trecho recebe número e ordem de uso; vídeo com título.
4. Avaliar: A ordem e a temática fazem sentido? O que falta gravar?
5. Parar e aprovar: Você aprova a ordem antes de qualquer corte.
6. Seguir como o vídeo com roteiro: Mapa de cortes aprovado, corte natural de silêncio, legendas, prévia, revisão pontual e exportação com seu OK.

**Dicas**
- Primeiro organize e aprove a ordem; só depois edite.
- A IA não inventa fala: o roteiro usa só o que o cliente disse.
- A frase mais forte vai para o gancho, mesmo que esteja no meio da gravação.
- Se a ordem não faz sentido, peça a lista do que falta gravar em vez de forçar.
- Cada trecho traz informação nova e dá motivo para continuar assistindo.
- Todas as dicas de corte natural, revisão e retenção do vídeo com roteiro valem aqui.

**Prompt**
```
/video-pro-direcao-criativa

1. MATERIAL
Pasta com as gravações: [caminho]. Não tenho roteiro. Marca (logo, cores, fonte): [arquivo]. Referência de estilo: [arquivo | nenhuma].

2. OBJETIVO
É para [público]. Mensagem principal em uma frase: [mensagem]. Formato [9:16 | 16:9], duração [s].

3. EXECUÇÃO
Primeiro NÃO edite. Assista e ouça todos os arquivos, me diga o que cada um tem e proponha um roteiro usando SÓ falas reais do cliente (use a skill de roteirização do GitHub): gancho com a frase mais forte nos primeiros 3 segundos, desenvolvimento em ordem de causa e efeito com informação nova a cada trecho, prova e chamada para ação. Numere os trechos na ordem de uso, sugira um título e me diga se a ordem e a temática fazem sentido e o que falta gravar. Pare e espere minha aprovação.
Só depois do meu OK: corte os silêncios e as pausas longas, sem corte bruto, com respiro curto de cada lado, sem cortar palavra nem respiração entre ideias; mostre o mapa de cortes antes de aplicar; legendas em português, no máximo 2 linhas, um destaque por frase; mude o plano a cada 1 a 3 segundos onde reforça a fala.

4. IDENTIDADE
Cores: [hex]. Fonte: [fonte]. Tipografia limpa, movimentos discretos.

5. LIMITES
Nunca invente fala, dado ou depoimento. Preserve o que o cliente disse. Sem travessão no texto da tela. Só o logo do cliente. NÃO exporte antes da minha aprovação. Se faltar material, avise antes.
```

**Pedidos de revisão**
```
Na etapa do roteiro, peça pontual:
- "Troca o gancho pela frase do arquivo [nome] no minuto [00:00]."
- "Esse trecho repete o anterior. Tira e me mostra como fica a ordem."
- "Falta uma prova. O que dá para usar dos arquivos?"
Depois use os mesmos pedidos de revisão do vídeo com roteiro.
```

## Motion só de texto
Modelo: Sonnet médio (Opus médio se complexo). Formato: 9:16, 1:1 ou 16:9.

**Separe antes:** Texto exato de cada tela; Referências de motion; Arquivo do Figma com a marca; Cores, fonte e logo; Duração e estilo da trilha.

**Passo a passo**
1. Dirigir: Mensagem em uma frase; onde a atenção precisa ser presa; o que não pode disputar com ela.
2. Dividir em momentos: Uma ideia por tela, com o texto exato.
3. Frames brutos no Figma: Um frame por momento, só com cores da marca; você ajusta manualmente.
4. Aprovação: Só depois do seu OK vira vídeo.
5. Animar com função: Uma palavra dominante por cena e uma frase de apoio; entrada com motivo.
6. Som: Efeito de transição em tudo que se move, baixo; trilha sem competir.
7. Prévia e revisão pontual: Prévia sem exportar; ajustes por tempo.
8. Exportar: Com seu "aprovado", versão v01.

**Dicas**
- Frames primeiro no Figma, vídeo depois do seu OK.
- Uma família de fonte e no máximo dois pesos; paleta fixa por vídeo; varie tamanho e composição, não o estilo.
- Transições de 8 a 16 frames com easing suave; sem animar todas as letras uma a uma.
- Uma palavra dominante por cena e uma frase curta de apoio, fiel à voz.
- Teste do efeito: se tirar, a mensagem piora? Se não, tire.
- A entrada do título coincide com a palavra falada.
- Mude algo na tela a cada 1 a 3 s (texto, cor, escala, ícone ou plano) para quebrar o padrão previsível; a primeira tela já traz o resultado ou a promessa.
- Margem lateral mínima de 4% e fora da área dos botões da plataforma; sem palavra órfã.

**Prompt**
```
/video-pro-tipografia

1. MATERIAL
Texto exato de cada tela: [arquivo]. Figma da marca: [link]. Referências de motion: [arquivo/links]. Logo: [arquivo].

2. OBJETIVO
É para [público]. Mensagem principal em uma frase: [mensagem]. A atenção precisa ser presa em: [momento]. Formato [9:16 | 1:1 | 16:9], duração [s].

3. EXECUÇÃO
Fase 1: divida o texto em momentos (uma ideia por tela) e monte os frames brutos no Figma, um por momento, nomeados "Momento 01"..., só com as cores da marca. Pare e me avise para eu ajustar.
Fase 2, só depois do meu OK: anime. Uma palavra dominante por cena e uma frase curta de apoio; entrada por wipe, deslize suave ou palavras subindo por máscara, transições de 8 a 16 frames com easing suave; algo muda na tela a cada 1 a 3 segundos; a primeira tela já mostra o resultado ou a promessa. Efeito sonoro baixo em tudo que se move; trilha 18 a 25 dB abaixo da voz, se houver.

4. IDENTIDADE
Cores: [hex]. Fonte: [fonte], no máximo dois pesos. Paleta fixa. Movimentos discretos.

5. LIMITES
Não mude o texto. Sem travessão. Título vertical nunca abaixo de 100 px. Margem lateral mínima de 4%. Nada entra sem função. NÃO exporte antes da minha aprovação; mostre a prévia e liste, por tempo, o que precisa de revisão.
```

**Pedidos de revisão**
```
Peça pontual:
- "No momento 03 a palavra entra tarde. Sincroniza com a fala."
- "Reduz a intensidade da entrada e deixa mais espaço embaixo."
- "Esse efeito não ajuda a mensagem. Tira."
Quando estiver bom: "Aprovado. Exporta v01."
```

## Só animação
Modelo: Opus médio (ou Sonnet médio). Formato: 9:16, 1:1 ou 16:9.

**Separe antes:** Mensagem e público; Texto ou roteiro de narração; Marca (cores, fonte, logo); Referências de estilo; Locução: sua voz ou voz sintética em português do Brasil.

**Passo a passo**
1. Dirigir: Mensagem em uma frase, onde prender a atenção, o que não pode disputar.
2. Storyboard curto: Momentos com tempo, visual e a justificativa de cada decisão; frames no Figma.
3. Aprovar: Você ajusta e aprova o storyboard antes do código.
4. Animar com função: Cenas por código (Remotion): conceito, lista, número, gráfico; uma ação visual por vez.
5. Narração: Sua voz gravada ou voz sintética; as entradas seguem o tempo da fala.
6. Trilha e som: Trilha abaixo da voz, efeitos baixos só nas viradas.
7. Prévia sem exportar: Mostra tudo com áudio.
8. Revisar e exportar: Ajustes pontuais por tempo; exporta v01 com seu OK.

**Dicas**
- Primeiro a mensagem, depois o movimento.
- Sem gravação, tudo é desenhado: marca nas cores, fonte e logo, e paleta fixa por vídeo.
- Cada elemento nasce de uma frase da narração, nunca de um segundo chutado.
- Misture tipos de cena (conceito, lista numerada, número, gráfico) para não virar papel de parede.
- Teste do efeito: se tirar, a mensagem piora? Se não, tire. Evita o visual genérico de IA.
- Gancho nos primeiros 3 s (resultado ou promessa) e mudança de cena a cada 1 a 3 s em curto; em longo, reengaje a cada poucos minutos com virada, dado ou cena nova.
- A narração da próxima cena entra antes da imagem (J-cut) para a transição não parecer corte seco.
- Geração de vídeo paga (Higgsfield) só se você pedir; o padrão é animação por código.

**Prompt**
```
/video-pro-direcao-criativa

1. MATERIAL
Roteiro/narração: [arquivo]. Marca: [cores, fonte, logo]. Referências de estilo: [arquivo/links]. Locução: [minha voz em arquivo | voz sintética em português do Brasil].

2. OBJETIVO
É para [público]. Mensagem principal em uma frase: [mensagem]. A atenção precisa ser presa em: [momento]. Gancho: resultado ou promessa nos primeiros 3 segundos. Formato [9:16 | 1:1 | 16:9], duração [s].

3. EXECUÇÃO
Fase 1: me apresente um storyboard curto com tempo e a justificativa de cada decisão, com os frames no Figma. Pare para eu aprovar.
Fase 2, depois do OK: anime por código (Remotion). Cada elemento entra na frase da narração em que é citado; alterne os tipos de cena (conceito, lista numerada, número, gráfico); uma ação visual por vez; a cena nova muda a cada 1 a 3 segundos; a narração da próxima cena entra um pouco antes da imagem. Voz clara, música baixa abaixo da voz, efeitos baixos só nas viradas.

4. IDENTIDADE
Cores: [hex]. Fonte: [fonte], no máximo dois pesos. Paleta fixa. Movimentos discretos, sem transição gratuita.

5. LIMITES
Nunca invente dado ou depoimento. Não use geração de vídeo paga sem eu pedir. Sem travessão. Nada entra sem função. NÃO exporte antes da minha aprovação; mostre a prévia e liste, por tempo, o que precisa de revisão.
```

**Pedidos de revisão**
```
Peça pontual:
- "A cena 4 está parada demais. Muda o movimento e mantém a mensagem."
- "Esse gráfico entra antes de a voz falar dele. Sincroniza."
- "Esse efeito é gratuito. Tira."
Quando estiver bom: "Aprovado. Exporta v01."
```

# LPs e links

## LP GreatPages
Modelo: Sonnet médio. Formato: Bloco único de HTML.

**Separe antes:** LP-base que você fez; Texto exato; Imagens; Número do WhatsApp; Tag V4.

**Passo a passo**
1. Base: Parta da LP-base; mude só o que você listar.
2. Imagens: Subir em CDN externo.
3. Bloco único: Comentário de instruções, espaço da tag V4, fontes, style, JSON-LD, div da página, script.
4. CSS isolado: Tudo sob um id para sobreviver ao tema do GreatPages.
5. Simulador/CTA: CTA verde levando ao WhatsApp; eventos no dataLayer.
6. SEO: Título, descrição, OG 1200x630, favicon do cliente.
7. Testar: 1440 e 390 de largura.
8. Entregar: Bloco pronto para colar no HTML personalizado.

**Prompt**
```
/greatpages-lp LP para [cliente]. Base: [caminho/link da LP que eu fiz]. Objetivo: [lead/WhatsApp/simulação].
Mantenha a estrutura e o visual da base; troque só o que eu listar: [lista]. Texto exato: [caminho]. Imagens: [caminho] (subir em CDN externo).
Entregue o bloco único pronto para colar, com espaço da tag V4, CSS isolado, SEO/OG 1200x630, favicon do cliente, CTA verde levando ao WhatsApp [número], eventos no dataLayer. Teste em 1440 e 390.
```

## Site premium
Modelo: Opus médio. Formato: Next.js na Vercel.

**Separe antes:** Objetivo e público; Seções; Identidade (hex, fontes, logo); Texto exato e imagens; 3D: forma, modelo .glb ou nenhum.

**Passo a passo**
1. Template: Copiar site-premium-starter para um projeto novo.
2. Tokens: Cores e fontes do cliente em globals.css.
3. Seções: Montar com Reveal, SplitReveal, ScrollPin, HorizontalScroll, Parallax, 3D.
4. Um efeito por seção: Conteúdo visível mesmo sem animar.
5. SEO: Metadata, OG, JSON-LD, favicon do cliente.
6. Build: tsc e build até passar.
7. Conferir: 1440 e 390 no navegador.
8. Publicar: vercel --yes --prod e devolver o link.

**Prompt**
```
/site-premium Site/LP para [cliente]. Objetivo: [objetivo]. Público: [público]. Referências: [caminho/links].
Seções: [lista]. Identidade: [hex, fontes, logo: caminho]. Textos exatos: [caminho]. Imagens: [caminho].
Movimento: um efeito por seção, escolhendo entre os componentes do template e da skill site-motion-componentes (hero, scroll pinado, horizontal, 3D, texto animado). 3D: [forma | modelo .glb | nenhum].
Mobile primeiro, conteúdo visível mesmo sem animar, CTA verde, SEO/AEO/GEO completos. Rode tsc e build, confira no navegador e publique na Vercel; me devolva o link.
```

## Link de aprovação
Modelo: Haiku médio. Formato: Página na Vercel.

**Separe antes:** Pastas com posts e vídeos; Legendas exatas (Doc ou nota); E-mails (registro); Logo do cliente.

**Passo a passo**
1. Dados: Cliente, mês, arquivos e legendas.
2. E-mails: Do registro; sempre incluir a Jamilly.
3. Logo: Favicon igual ao logo do cliente.
4. Criar a pasta: O script monta Downloads\<codigo>-aprovacao e converte imagens.
5. Preencher config.js: Um objeto por post na ordem da pauta.
6. Conferir: Local em 1440 e 390: posts, vídeo, legenda, botões.
7. Publicar: vercel --yes --prod.
8. Registrar: Link no Obsidian e no registro de clientes.

**Prompt**
```
/link-aprovacao-jamilly Link de aprovação de [mês] para [cliente].
Arquivos: [caminho dos posts/vídeos] (se não disser, procure no registro e em Downloads).
Legendas exatas: [Doc/nota/caminho].
E-mails: use os do registro; adicione: [extras].
Logo: do registro ou [caminho]. Favicon = logo do cliente.
Publique na Vercel e me devolva o link.
```

## Link da bio
Modelo: Haiku médio. Formato: Página leve na Vercel.

**Separe antes:** Lista de links; Identidade; Logo.

**Passo a passo**
1. Links: Ordem de importância.
2. Visual: Cores, fonte e logo do cliente.
3. Botões: Grandes, CTA verde.
4. Favicon: Logo do cliente.
5. Publicar: Vercel e devolver o link.

**Prompt**
```
/fluxo-v4-jamilly Link da bio de [cliente]. Links: [lista]. Identidade: [hex, fonte, logo]. Página leve, botões grandes, CTA verde, favicon = logo, SEO básico, publicar na Vercel.
```

# Gestão

## Apresentação
Modelo: Sonnet baixo. Formato: Slides ou pptx.

**Separe antes:** Cliente e período; Dados do Looply e do Meta.

**Passo a passo**
1. Dados reais: Looply: checkins, funil, ROAS; Meta Ads.
2. Estrutura: 12 slides: começa pelo aprovado, dado com fonte.
3. Fechamento: Custo para resultado e próximos passos.
4. Visual V4: Bebas Neue + Work Sans, logos cliente e V4 no topo.
5. Entregar: Slides ou pptx.

**Prompt**
```
/fluxo-v4-jamilly Apresentação [check-in/sprint/proposta] de [cliente]. Dados: Looply (consultar_checkins, consultar_funil, consultar_roas_mensal) e Meta. Padrão: 12 slides, começa pelo aprovado, dado real com fonte, fecha com custo para resultado e próximos passos. Visual V4: Bebas Neue + Work Sans, logos do cliente e da V4 no topo. Entregue em [Slides | pptx].
```

## Ajuste pedido
Modelo: Sonnet médio. Formato: Mesmo arquivo.

**Separe antes:** Pedido literal do Filipe ou cliente; Link do Figma.

**Passo a passo**
1. Ler literal: Copie o pedido exatamente.
2. Mexer só no pedido: "Remover" é apagar. Não redesenhar geometria nem mudar formato.
3. Listar: O que ficou igual.
4. Lateral: Indicar na lateral o que foi ajustado.
5. Avisar: Mensagem com o link (rascunho, você envia).

**Prompt**
```
/fluxo-v4-jamilly Ajuste em [cliente]. Pedido literal: "[colar exatamente]". Arquivo: [link Figma].
Mexa SOMENTE no que foi pedido; "remover" é apagar; não redesenhe geometria nem mude formato. Liste o que ficou igual. Indique na lateral o que foi ajustado e prepare a mensagem de aviso com o link (não envie).
```

## Task no Ekyte
Modelo: Sonnet médio. Formato: Task de criativos.

**Separe antes:** Ofertas, preços ou demandas; Cliente.

**Passo a passo**
1. Brief: Monte o brief de estáticos ou carrossel.
2. Abrir: Via MCP; se falhar, pelo Chrome.
3. Papéis: Jamilly account; designer conforme o cliente.

**Prompt**
```
/abrir-task-criativo-jamilly Abra a task de criativos de [cliente] com as demandas: [colar]. Monte o brief e abra no Ekyte (se o MCP falhar, pelo Chrome).
```

## FCA semanal
Modelo: Sonnet médio. Formato: Cockpit do Looply.

**Separe antes:** Clientes da carteira; Dados da semana.

**Passo a passo**
1. Fatos: Do Looply e do Meta.
2. Causas: Por que aconteceu.
3. Ações: Próximos passos.
4. Publicar: No Cockpit do Executar.

**Prompt**
```
/fca-semanal-jamilly Traga, monte e publique o FCA da semana dos clientes da minha carteira no Cockpit do Executar.
```

## Fechamento do dia
Modelo: Haiku ou Sonnet baixo. Formato: Notas no Obsidian.

**Separe antes:** Calendar de hoje; Transcrições.

**Passo a passo**
1. Reuniões: Notas em 2 Reuniões\Calls.
2. Clientes: Atualizar status por cliente.
3. Ajustes: Registrar em Feedbacks e ajustes.
4. Log: Atualizar o log do dia.
5. Pendências: Listar o que aguarda retorno.

**Prompt**
```
/obsidian-segundo-cerebro Fechamento do dia. Pasta do cofre: [caminho do V4].
1) Calendar de hoje + transcrições do Looply/Meet: crie as notas de reunião em 2 Reuniões\Calls com decisões, próximas etapas e feedback do cliente (template Nova call).
2) Atualize a nota de cada cliente tocado hoje: entregue, aprovado, pendente, link da task/Figma/pasta.
3) Registre ajustes pedidos em "Feedbacks e ajustes" do cliente e atualize "Alterações mais pedidas" se for padrão.
4) Atualize 2 Reuniões\Log de atualização.md com data e o que mudou.
5) Liste o que ficou aguardando retorno e o que vence amanhã.
Não apague nada; só acrescente. Resumo em até 10 linhas.
```
