---
name: video-pro-recortes-camadas
description: Recortes e camadas do método Vídeo Pro IA. Use para compor pessoa recortada com textos atrás e à frente no Remotion, com alpha real e sincronia.
---

# Recortes e camadas — Vídeo Pro IA

## Antes de compor
- Identifique o vídeo base e a camada do sujeito com transparência.
- Confirme enquadramento, duração, fps e sincronia entre as duas.
- Se o pipeline não preservar alpha, pare e apresente alternativas reais. Não invente máscara.

## Ordem das camadas
1. Vídeo original (fundo)
2. Texto atrás da pessoa
3. Pessoa recortada com alpha, sincronizada com o fundo
4. No máximo um elemento à frente

## Regras
- Fundo e recorte recebem sempre a mesma transformação. Zoom em só uma das duas quebra o efeito.
- Não redesenhar rosto, não trocar cenário, não criar sombra artificial no cabelo.
- Não cobrir olhos, boca e mãos.
- Halo não se esconde com blur: corrige-se a máscara ou muda-se a composição.

## QA
Conferir cabelo, ombros, braços e mudanças de luz por frame. Defeito de máscara é dependência externa: sinalize.
