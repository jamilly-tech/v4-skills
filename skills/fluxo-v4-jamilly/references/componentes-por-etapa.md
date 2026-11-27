# Componentes e skills já instalados no PC, por etapa

Fonte de verdade dos componentes: skills `site-motion-componentes`, `kokonutui-component`, `indice-fontes-motion`, template `Downloads\site-premium-starter` e os blocos HyperFrames. Itens pagos (ex.: Skiper UI) só entram se a licença dela cobrir; conferir a licença antes de usar em cliente.

| Etapa | Usar | Observação |
|---|---|---|
| Hero de LP | `Reveal`, `SplitReveal`, `three/Scene`, Hero Parallax (site-motion-componentes) | Um efeito por seção |
| Scroll | `ScrollPin`, `HorizontalScroll`, `Parallax`, Lenis (já ligado) | GSAP para scroll, Framer para entrada |
| Botão/CTA | `MagneticButton` (verde), Particle/Hold Button (Kokonut) | CTA sempre verde |
| Texto animado | `SplitReveal`, Number Ticker, Text Shimmer, Scramble | Títulos até peso 600 |
| Cards | Border Beam, Shine Border, Tilt, Glare Hover | Nada atrás de texto |
| Fundos | Dot Field, Aurora, Background Paths | Contraste garantido |
| 3D | `Scene`, `ScrollScene` (.glb), Spline só se complexo | `dynamic ssr:false` |
| Vetor leve | `LottiePlayer`, `RivePlayer` | Arquivos em /public |
| Vídeo: título | `glass-shard-title`, `wireframe-portal-title`, `canopy-part-title`, `code-slice-hero`, `frost-sequence-camera-orbit` | Blocos HyperFrames |
| Vídeo: carrossel/cards | `cuboid-carousel`, `orbit-card` | |
| Vídeo: legenda | `embedded-captions`, `vpia-legendas-que-prendem`, `remotion-captions` | |
| Vídeo: ritmo | `vpia-motion-e-insercoes`, `hyperframes-registry` (~450 blocos) | |
| Referência de estilo | `awesome-design-md`, `lazyweb`, `style-sampling` | |
| Social/Figma | skill `figma`, `figma:*`, regras de `criterios-de-arte.md` | Camadas editáveis |

Instalar um componente novo do Kokonut/Magic UI no template:
```
cd C:\Users\Usuario\Downloads\<projeto>
npx shadcn@latest init
npx shadcn@latest add @kokonutui/particle-button
```
