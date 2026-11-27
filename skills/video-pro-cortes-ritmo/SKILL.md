---
name: video-pro-cortes-ritmo
description: Cortes e ritmo do método Vídeo Pro IA. Use para retirar pausas excessivas de uma gravação falada no Remotion sem deixar a voz artificial.
---

# Cortes e ritmo — Vídeo Pro IA

## Processo
1. Confira duração, fps, orientação e áudio do arquivo.
2. Trabalhe sobre transcrição com timestamps por palavra. Sem ela, peça ou gere e marque trechos incertos.
3. Apresente um mapa de cortes antes de implementar: início, fim, duração e motivo de cada pausa proposta.
4. Só implemente depois da aprovação.

## Critérios
- Corte apenas silêncio acima de 0,45 s. Mantenha de 0,12 a 0,20 s de respiro em cada lado.
- Nunca corte no meio de uma palavra nem remova respiração necessária entre ideias.
- Preserve exatamente as palavras e a ordem da fala.
- No Remotion, cada trecho é uma Sequence com o tempo de origem (trimBefore/trimAfter) e o tempo na timeline calculados em frames.
- Corte seco demais não se disfarça com efeito: devolva 1 ou 2 frames ou mantenha parte da pausa.

## Entrega
Tabela com tempo de origem e tempo na timeline de cada trecho e a duração final.
