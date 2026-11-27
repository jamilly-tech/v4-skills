---
name: video-pro-3d
description: Cenas 3D do método Vídeo Pro IA. Use para criar cena tridimensional simples no Remotion com @remotion/three e React Three Fiber, com câmera discreta.
---

# 3D com intenção — Vídeo Pro IA

## Técnica
- Use ThreeCanvas de @remotion/three com width e height da composição.
- Toda animação vem de useCurrentFrame com interpolate ou spring. Não use useFrame nem aleatoriedade sem seed.
- Confira versões e a documentação atual antes de instalar dependências.

## Cena
- Um objeto central, até dois elementos secundários em profundidades diferentes.
- Material fosco ou semibrilho discreto. Luz suave. Acento de cor em uma região só.
- Câmera: dolly curto, deslocamento lateral pequeno, estabilização no fim. Nada de giro de 360 graus.
- Objetos não se atravessam. Texto legível e nunca espelhado.

## Sincronia
Os marcos visuais seguem timestamps reais da narração.

## Entrega
Storyboard de três quadros (entrada, revelação, resolução) antes do código. Depois, frames distribuídos pela duração.
