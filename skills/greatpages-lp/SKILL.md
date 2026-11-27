---
name: greatpages-lp
description: Monta landing pages para publicar no GreatPages (bloco único de HTML personalizado) no padrão aprovado da V4 — CSS isolado contra o tema, imagens na nuvem, espaço para a tag V4, simulador/formulário que leva ao WhatsApp, textos e imagem de compartilhamento e favicon. Use sempre que pedirem "LP para o GreatPages", "código para colar no GreatPages", "adaptar a LP para o GreatPages" ou os campos de compartilhamento/SEO do GreatPages.
---

# LP para o GreatPages — padrão aprovado

Baseado na LP de simulação da Verasol (12/11/2026, aprovada: "ficou perfeito", "esse é o padrão").
Projeto de referência: `Downloads/verasol-lp-simulacao` (Node puro + `greatpages.html`).

## 1. Como a página é entregue

- **Um bloco só**, colado num elemento **"HTML personalizado"** do GreatPages, numa **seção de largura total e sem margem**.
- O bloco traz, nesta ordem: comentário de instruções → **espaço reservado da tag V4** → fontes (Google Fonts) → `<style>` → JSON-LD → `<div id="...">` com a página → `<script>`.
- **Sem** `<html>`, `<head>` ou `<body>` dentro do bloco.
- Trabalhe primeiro numa versão Node local (`server.js` + `views/index.html` + `public/`), revise no navegador e só depois gere o bloco com `scripts/build_greatpages.py`.

## 2. Espaço da tag V4 (obrigatório)

Logo no início do bloco:

```html
<!-- =====================================================================
ESPAÇO RESERVADO: TAG V4 COMPANY
Cole aqui o script do GTM/pixel da V4 (ou em Configurações > Scripts do GreatPages,
campo do <head>; o <noscript> do GTM vai no campo do início do <body>).
===================================================================== -->
<!-- ======================= FIM TAG V4 COMPANY ======================= -->
```

Na versão Node, a tag fica em `tags/v4-company-head.html` e `tags/v4-company-body.html`, injetadas pelo servidor.
O JS deve empurrar eventos para `window.dataLayer` (ex.: `simulacao_iniciada`, `simulacao_concluida`, `whatsapp_click`, `cta_click`).

## 3. CSS que sobrevive ao tema do GreatPages

O tema da plataforma tenta mudar fontes, cores, margens e botões. O que funcionou:

1. **Tudo dentro de um id** (ex.: `#vlp`). Cada seletor ganha o prefixo; `:root` e `body` viram `#vlp`; `*` vira `#vlp *`. Keyframes ganham prefixo (`vlp-nome`).
2. **Reset logo no começo do `<style>`** (vence `h1{color:red}` do tema):
   ```css
   #vlp{position:relative;overflow-x:hidden;text-align:left}
   #vlp :is(h1,h2,h3,h4,p,a,ul,ol,li,figure,figcaption,blockquote,address,button,input,label,span,small,strong,b,summary,details,fieldset,legend){color:inherit;font-family:inherit;letter-spacing:inherit;text-transform:none;text-shadow:none;background-color:transparent;border:0;box-shadow:none;line-height:inherit;font-size:inherit;font-weight:inherit}
   ```
   Depois disso, toda cor, fonte e borda vem das classes da página (especificidade maior).
3. **Teste antes de entregar** numa página "hostil" (fonte Times, `h1,h2,h3{color:red;font-size:12px}`, `p{margin:20px}`, `.btn{background:pink}`, `a{color:orange}`). O layout tem que ficar idêntico.

## 4. Imagens sempre na nuvem

- Nunca caminho local. Publique as imagens num projeto estático da Vercel (ex.: `verasol-lp-assets.vercel.app/img/...`) com `vercel deploy --prod --yes` e cache longo no `vercel.json`.
- Não usar Vercel Blob (billing suspenso na conta).
- Confira com `curl -o /dev/null -w "%{http_code}"` que cada URL responde 200 sem login.
- No site, WebP funciona. **No Figma, WebP não aparece** — suba JPG (foto) ou PNG (recorte/logo).

## 5. Padrão visual e de conversão (o que foi aprovado)

- **Sem menu no topo**: só a logo. Rodapé sem "acesso rápido". Tudo leva à ação.
- **Botões sempre verdes** (#1FA855, texto branco). A cor da marca vai nos destaques, nunca no botão.
- **Ícones SVG de linha no lugar de números** (cards, passos, selos). Número só onde é o resultado (ex.: valor da simulação). Nunca emoji.
- **Logo nunca achatada**: `height:auto` + `aspect-ratio` + `width`/`height` reais no `<img>`.
- **Topo visível na hora**: não usar animação de entrada no hero nem no formulário.
- **Mobile**: cards secundários do topo somem no celular para o formulário subir; botão flutuante verde aparece quando o formulário sai da tela; nada de rolagem horizontal; botões com `white-space:nowrap`.
- **Escala estilo Apple**: espaços em múltiplos de 8 (8–128 px), raios em 3 níveis (12 campos / 20 cards / 28 fotos), bordas de 1 px bem suaves (`rgba(...,.08)`), 5 tamanhos de texto fixos. Tokens no início do CSS.
- **Diagramação**: alternar faixas claras e escuras; seção "Como funciona" com cards de mídia (foto/mockup) + ícone sobreposto, nunca lista simples; cards de solução com foto e seta verde; foto com selos flutuantes; depoimentos em fundo escuro; CTA final com recorte de pessoa sobre diagonal da cor da marca.
- **Fotos**: overlay de contraste em toda foto com texto; quando gerar com IA, roupa lisa, sem logo (a logo original entra depois).
- **Rodapé**: logo, frase curta, **redes sociais com ícone** (só perfis confirmados), contato com ícone de endereço e WhatsApp, logo do parceiro em branco, barra final.

## 6. Formulário/simulador → WhatsApp

- Em 2 passos: (1) dados do problema (valor, tipo, cidade); (2) nome e WhatsApp com máscara.
- Resultado na tela + botão "Falar no WhatsApp" com `https://wa.me/<numero>?text=` e mensagem que **cita a simulação e os valores** (rastreia a origem do lead).
- Cards de solução marcam o tipo no formulário ao clicar.
- Prometer só o que o briefing permite; números como "até 95%" ficam marcados para confirmar com o cliente.

## 7. Campos de compartilhamento do GreatPages

| Campo | Regra | Exemplo (Verasol) |
|---|---|---|
| Nome da empresa | nome comercial | Verasol Energia Solar |
| Título do compartilhamento | até ~60 caracteres, hook + marca | Quanto você economiza com energia solar? \| Verasol |
| Descrição do compartilhamento | até ~160 caracteres, promessa + prova | Simule em 1 minuto e veja sua conta de luz cair até 95%. Integrador oficial Soprano na Serra Gaúcha. |
| Imagem de compartilhamento | **600×315** (exportar também 1200×630) | foto do topo + overlay + logo + título + botão verde |
| Favicon | 512 px base → 32/180/192 px + `.ico` | símbolo inteiro, fundo branco arredondado (o azul do símbolo some em fundo azul) |

Monte a imagem e o favicon também no Figma do cliente, editáveis, ao lado da LP.

## 8. Entrega

- O bloco tem dezenas de milhares de caracteres: **não colar no chat** (corta e quebra a página). Entregar:
  1. o arquivo `greatpages.html` (SendUserFile, attach);
  2. um link de texto puro na nuvem (ex.: `.../greatpages-<cliente>.txt`) para Ctrl+A / Ctrl+C.
- Dizer onde colar, onde vai a tag V4 e o que ainda depende do cliente.
- SEO/AEO/GEO: JSON-LD (LocalBusiness, WebPage, Service, FAQPage) no bloco; FAQ visível só com fatos do briefing.

## Script

`scripts/build_greatpages.py` lê a página renderizada (servidor local), escopa o CSS, aplica o reset, troca `/img/` pelo CDN e grava o bloco:

```bash
python ~/.claude/skills/greatpages-lp/scripts/build_greatpages.py --url http://localhost:3000/ --css public/css/style.css --js public/js/app.js --cdn https://<projeto>.vercel.app/img/ --id vlp --out greatpages.html
```

Rode dentro da pasta do projeto, com o servidor no ar. Depois gere a página de teste hostil (`--test public/teste-greatpages.html`) e confira no navegador.
