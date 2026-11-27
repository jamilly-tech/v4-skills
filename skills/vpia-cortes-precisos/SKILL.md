---
name: vpia-cortes-precisos
description: Método Vídeo Pro IA para cortar erros, repetições e pausas de um vídeo falado com cortes naturais e invisíveis. Transcreve com tempo por palavra, escolhe o take bom de cada frase, corta no ponto mais silencioso, encurta pausas e confere de novo pela transcrição. Use em "corta os erros", "tira as pausas", "deixa o vídeo mais dinâmico", "limpa a gravação" ou vídeos longos de YouTube e reels gravados de uma vez.
---

# Cortes precisos (Método Vídeo Pro IA)

Corte bom é o que ninguém percebe. A pessoa fala, erra, repete, e o resultado parece uma fala só.

## 1. Transcreva com tempo por palavra

Use Whisper (faster-whisper `large-v3` é o mais preciso) com `word_timestamps=True`. Salve um JSON com cada palavra, início, fim e um **índice numérico**. É pelo índice que você vai escolher o que fica e o que sai.

Dicas:
- Extraia o áudio antes: `ffmpeg -i take.mov -ac 1 -ar 16000 audio16k.wav`.
- Tem GPU NVIDIA? Use `device="cuda"`. Sem GPU, `device="cpu", compute_type="int8"` funciona, só é mais lento.

## 2. Escolha o take bom de cada frase

Leia a transcrição inteira e marque:
- **Repetições:** quando a pessoa recomeça a frase, fique com a **última versão completa**, que costuma ser a melhor.
- **Erros e tropeços:** palavras cortadas, "é...", "tipo", "peraí", "de novo".
- **Pausas longas:** silêncio acima de 0,3 s.

Monte uma lista de intervalos a REMOVER por índice de palavra (ex.: `[(12, 27), (140, 152)]`).

## 3. Corte no silêncio, não na palavra

O tempo do Whisper pode errar por até 0,3 s. Por isso:
- Para cada ponto de corte, procure numa janela de ±150 ms o **trecho de 30 ms mais silencioso** do áudio e corte ali.
- Alinhe cada corte à grade de quadros do vídeo (ex.: 29,97 ou 30 fps) para não pular imagem.
- Encurte pausas de 0,3 s ou mais para **cerca de 0,16 s**. A fala fica viva sem parecer acelerada.
- Use um limiar de energia por volta de **-45 dB** para saber onde é silêncio de verdade.

## 4. Confira transcrevendo de novo

Depois de cortar, **transcreva o áudio editado de novo** e leia:
- Sobrou alguma repetição? O Whisper às vezes "funde" duas frases iguais numa só e esconde o erro.
- Alguma palavra ficou comida no início ou no fim?
- Algum corte ficou no meio de uma respiração?

Corrija só os pontos que falharam, ajustando o fim ou o início daquele corte. Não refaça tudo.

## 5. Dê respiro visual aos cortes

Corte seco em plano fixo dá "pulo". Disfarce com:
- Alternar enquadramento a cada corte: plano aberto, depois plano mais fechado (crop de 1,1x a 1,2x).
- Cobrir o corte com B-roll, tela de motion ou zoom planejado.

## Nunca

- Cortar pelo tempo da palavra sem conferir o áudio.
- Deixar silêncio zerado entre frases. Soa robótico.
- Remover uma frase que muda o sentido do que a pessoa quis dizer. Na dúvida, pergunte.
