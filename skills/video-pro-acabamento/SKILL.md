---
name: video-pro-acabamento
description: Revisão e acabamento do método Vídeo Pro IA. Use antes de exportar qualquer vídeo do Remotion para conferir cortes, legendas, margens, áudio e movimento.
---

# Acabamento e revisão — Vídeo Pro IA

## Checklist
- Cortes: início e fim de cada corte, sem palavra cortada.
- Transcrição: palavras, acentos e nomes.
- Sincronia: legenda e títulos no tempo da fala.
- Safe area: nada fora da margem nem sob os botões da plataforma.
- Áudio: voz inteligível, música abaixo da voz, sem estouro.
- Movimento: zoom e câmera suaves, sem tremor.
- Recorte: bordas, cabelo e mãos. 3D: sem intersecção acidental.

## Regras
- Liste os problemas por timecode antes de mexer.
- Corrija apenas o que for verificável e aprovado.
- Não substitua mídia e não altere a fala.
- Não renderize a versão final sem aprovação.

## Exportação
npx remotion render ID_DA_COMPOSICAO out/nome-do-video.mp4, depois de conferir o ID e a pasta.
