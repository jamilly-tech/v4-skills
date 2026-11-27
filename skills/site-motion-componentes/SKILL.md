---
name: site-motion-componentes
description: Aplicar motion e microinterações em sites/LPs usando bibliotecas de componentes animados (Kokonut UI, Magic UI, Aceternity, React Bits, Motion Primitives, Skiper UI, PaceKit GSAP, 21st.dev, podie.dev). Use quando pedirem hero animado, botões, cards, backgrounds, texto animado, scroll reveal, dock/navbar ou "efeito de site premium".
---

# Motion de site com componentes prontos

Os componentes são entregues como código-fonte no repositório (copy-paste ou registry shadcn), não como pacote fechado. Escolher, instalar, adaptar à identidade do cliente.

## Instalar (padrão shadcn)
```bash
npx shadcn@latest add @kokonutui/particle-button
```
Outros comandos: `npx motion-primitives@latest add text-effect`, `npx shadcn add @skiper-ui/skiper40` (parte paga), `npx shadcn@latest add https://uselayouts.com/r/3d-book`. Botões animados: evilbuttons.com (Apache 2.0).
Registry customizado em `components.json`: `"@kokonutui": "https://kokonutui.com/r/{name}.json"`.
MCP no editor: `npx shadcn@latest mcp init --client claude`.
React Bits e PaceKit (gsap.pacekit.dev) também usam fluxo CLI. 21st.dev pede API key (limite diário no plano grátis). Conferir licença de cada item.

## Stack
React + Tailwind + Motion (ex-Framer Motion) + shadcn/ui. GSAP + ScrollTrigger para scroll complexo (PaceKit, Skiper). React Bits dispensa Motion. Alguns componentes são só CSS/JS, sem dependência.

## Catálogo por intenção
- Backgrounds: Dot Field, Background Paths, Topo, Halftone, Ink, Caustics, Aurora, Ripple, Liquid Metal.
- Cards: Border Beam, Shine Border, Tilt, Glare Hover, Flick/Throw Deck, Page Flip, Lightbox Grid.
- Botões: Magnetic, Particle, Hold, Slide to Confirm, Ripple, Pull Cord.
- Texto: Typing, Glitch, Split Flap, Scramble Hover, Text Shimmer, Number Ticker, Perspective 3D.
- Navegação: Morphic Navbar, Magnetic Dock, Glass Dock, Command Palette, Smooth Tab.
- Landing/hero: Hero Parallax, Card stack scroll, On-scroll layout formations, Intro Grid hover.
- Transições: Aperture Blur, SDF Blob, Chroma Blur.
- Carrossel/3D: Coverflow, Rotating WebGL Gallery, Torus Knot, Floating Sphere.
- AI/chat: AI Input Selector, AI State Loading, AI Agent Lanes.

## Padrões de interação que dão sensação premium
Física e gesto (inércia, arrastar, puxar), estados de carregamento que contam história, hover que revela, magnetismo no cursor, parallax e scroll pinado. Poucos efeitos por página, um por seção.

## Regras de implementação
- Duração de microinteração 150-300 ms, entrada de seção 500-800 ms; easing suave (ease-out), nada linear.
- Não usar `prefers-reduced-motion` para desligar tudo (PC da usuária roda com reduzir movimento ligado); usar `setTimeout` no lugar de `requestAnimationFrame` quando a animação precisar rodar sempre.
- Títulos até peso 600; nada atrás de texto; contraste garantido.
- CTA sempre verde, nunca emoji, nunca citar concorrente.
- Tailwind v4 quebra export de DOM para imagem/PDF (oklch): usar v3 se o projeto exporta.
- Toda LP publicada: checklist SEO/AEO/GEO (meta, OG 1200x630, texto no HTML bruto, JSON-LD, FAQ, sitemap, llms.txt).
- Mostrar o resultado real no navegador antes de entregar.

Fontes e links: skill `indice-fontes-motion`.
