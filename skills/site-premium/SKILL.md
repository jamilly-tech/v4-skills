---
name: site-premium
description: Cria site/LP premium animado do zero com Next.js + Tailwind + GSAP/ScrollTrigger + Framer Motion + Lenis + Three.js/R3F + Rive/Lottie (Spline só se 3D complexo) e publica na Vercel. Use quando pedirem "site premium", "LP animada", "site com 3D e scroll suave", "LP dinâmica/complexa". Para LP simples de colar no GreatPages use greatpages-lp.
---

# Site Premium

Template já instalado e com build passando: `C:\Users\Usuario\Downloads\site-premium-starter`
Modelo recomendado: Opus médio (LP dinâmica/complexa). Sonnet médio se for LP simples.

## Stack (versões do template)
Next.js 16 (App Router) · React 19 · TypeScript · Tailwind 4 · gsap + @gsap/react (ScrollTrigger) · framer-motion · lenis · three + @react-three/fiber + drei · @rive-app/react-canvas · lottie-react (prop `src`, não `animationData`) · @splinetool/react-spline.

## O que já vem pronto (src/)
| Arquivo | Uso |
|---|---|
| `components/SmoothScroll.tsx` | Lenis ligado ao ScrollTrigger; já no layout; desliga com reduced-motion |
| `components/motion/Reveal` | Entrada com fade+sobe (Framer) |
| `components/motion/SplitReveal` | Título palavra por palavra (GSAP) |
| `components/motion/ScrollPin` | Seção fixada, anima com scrub |
| `components/motion/HorizontalScroll` | Cards na horizontal enquanto rola vertical |
| `components/motion/Parallax` | Parallax por seção (Framer useScroll) |
| `components/motion/Marquee` | Faixa de palavras em loop |
| `components/motion/MagneticButton` | CTA verde magnético |
| `components/three/Scene` | Forma 3D flutuante de fundo (usar com `dynamic ssr:false`) |
| `components/three/ScrollScene` | Modelo .glb que gira com o scroll |
| `components/three/SplineScene` | Só com modelo 3D complexo exportado do Spline |
| `components/vector/LottiePlayer` / `RivePlayer` | Animação vetorial leve (.json / .riv em /public) |
| `lib/gsap.ts` · `hooks/useReducedMotion.ts` | Registro único do GSAP; acessibilidade |

## Fluxo (entregar pronto, nunca pedir passo manual)
1. Ler o briefing e os arquivos que a Jamilly apontou (textos exatos, imagens, referências, identidade). Usar o texto exato; não inventar copy.
2. Copiar o template para `Downloads\<projeto>` sem `node_modules`/`.next`; `npm install`.
3. Definir tokens (cores hex, fontes, espaçamento) em `globals.css` (`@theme`). Fonte do cliente quando existir.
4. Montar `page.tsx` com os componentes acima; uma ideia de movimento por seção, nunca tudo em todas.
5. Imagens em `public/` (JPG/PNG/AVIF, nunca WebP quando for ir ao Figma); usar `next/image`; foto inteira, sem achatar nem desfocar.
6. SEO/AEO/GEO: `metadata` (title, description, OG 1200x630, canonical), texto real no HTML, JSON-LD, favicon = logo do cliente, `lang="pt-BR"`.
7. `npx tsc --noEmit` e `npm run build` até passar; `npm run dev` e conferir no navegador em 1440 e 390 de largura.
8. Publicar: `vercel --yes`; devolver o link. Se pedirem o link de aprovação dos posts, seguir `link-aprovacao-jamilly`.

## Regras de design e movimento
- Mobile primeiro; testar 390px. Sem scroll horizontal indesejado.
- `prefers-reduced-motion` respeitado. Atenção: no PC da Jamilly o Windows tem "reduzir movimento" ligado; não desligar vídeos/revelações por isso (ver memória "Movimento visível no PC dela"): conteúdo essencial nunca fica invisível até animar.
- Texto sempre legível: overlay sobre foto/3D, nunca coberto, cortado ou sobre objeto.
- CTA verde, visível, sem emoji, nas LPs e links publicados pela V4. Na arte do cliente no Figma, o CTA usa a cor da marca e continua sendo o maior contraste. Ícones de linha refinados, não marcadores.
- Hierarquia: título forte, respiro generoso, um destaque por seção.
- 3D leve: `dpr={[1,2]}`, poucos polígonos, `dynamic ssr:false`, fallback estático no mobile fraco.
- Animar só `transform` e `opacity`. GSAP para scroll/timeline; Framer para entrada/saída de componente; não misturar os dois no mesmo elemento.
- Sem comparar com concorrente; sem menu no topo em LP de ação; logo nunca achatada.

## Receitas rápidas
- Pin + scrub: `ScrollPin`. Horizontal: `HorizontalScroll`. Texto: `SplitReveal`.
- Contador: `gsap.to(obj,{val:N,onUpdate})` com ScrollTrigger `once`.
- Cursor custom e transições de página: Framer `AnimatePresence`; só se o briefing pedir.
- Componentes extras prontos: skill `site-motion-componentes` (Kokonut, Magic UI, Aceternity, React Bits) e `awesome-design-md` (estilo de site conhecido).
- Referências visuais: skills `lazyweb` e `style-sampling`.

## Prompt de uso
"/site-premium Site para [cliente]. Objetivo: [...]. Seções: [lista]. Identidade: [hex, fonte, logo: caminho]. Textos exatos: [caminho]. Imagens: [caminho]. Referências: [caminho/links]. 3D: [forma, modelo .glb ou nenhum]. Publicar na Vercel."

## Instalação em outro computador
Se `C:\Users\Usuario\Downloads\site-premium-starter` não existir: `npx create-next-app@latest site-premium-starter --typescript --tailwind --eslint --app --src-dir --import-alias "@/*" --use-npm --yes`, depois `npm i gsap @gsap/react framer-motion lenis three @react-three/fiber @react-three/drei @rive-app/react-canvas lottie-react @splinetool/react-spline @splinetool/runtime` e `npm i -D @types/three`, e copiar `starter-src\*` (desta skill) para `src\` (e `CLAUDE.md` para a raiz). Acrescentar em `globals.css`: `html.lenis, html.lenis body { height: auto; } .lenis.lenis-smooth { scroll-behavior: auto !important; }`.
