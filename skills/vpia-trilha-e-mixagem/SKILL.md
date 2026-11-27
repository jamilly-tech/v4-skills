---
name: vpia-trilha-e-mixagem
description: Método Vídeo Pro IA para música de fundo e mixagem de voz em reels e YouTube. Define volume de voz em LUFS, música de 18 a 25 dB abaixo da voz, ducking quando a pessoa fala, escolha de clima musical, efeitos e mixagem final no ffmpeg. Use quando o pedido falar de música, trilha, volume, "a música está alta", "não dá pra ouvir a voz" ou mixagem.
---

# Trilha e mixagem (Método Vídeo Pro IA)

A voz manda. A música só cria clima, e se alguém comenta sobre ela, provavelmente está alta demais.

## Voz

- Normalize a voz para cerca de **-14 LUFS** (padrão de redes sociais): `ffmpeg -i voz.wav -af loudnorm=I=-14:TP=-1.5:LRA=11 voz_norm.wav`.
- Tire ruído de fundo leve antes, se houver (`afftdn`), sem deixar a voz metálica.

## Música

- Volume: entre **18 e 25 dB abaixo da voz**. Comece em 20 dB e ajuste ouvindo no celular.
  - Ficou inaudível? Suba 2 dB.
  - Disputa com a voz? Desça 3 dB.
- **Ducking:** abaixe a música mais uns 4 dB enquanto a pessoa fala e deixe ela subir nas pausas e nas telas sem fala.
  `ffmpeg -i voz.wav -i musica.wav -filter_complex "[1][0]sidechaincompress=threshold=0.03:ratio=6:attack=20:release=400[m];[0][m]amix=inputs=2:normalize=0" saida.wav`
- Clima: para conteúdo profissional (advocacia, saúde, empresas), prefira **trilha corporativa leve e positiva**. Lo-fi e piano triste costumam ser reprovados.
- Use apenas música com licença para uso comercial (bibliotecas pagas, livres de direitos, ou trilha original gerada por você). Nunca música de artista sem licença.

## Takes mudos e voz separada

Quando o take vem com áudio ruim e a voz chega separada:
1. Deixe os takes **mudos** (`-an`).
2. Sincronize a voz pela fala, e não pelo início do arquivo.
3. Música e efeitos entram por cima da voz.

## Efeitos

- Efeitos sonoros com ganho em torno de 0,2 (bem abaixo da voz).
- Vinheta do cliente entra com o áudio original, sem mexer.

## Renderização

No Remotion, uma estratégia segura para vídeos longos é renderizar o **vídeo mudo** e mixar o áudio no ffmpeg depois. Fica mais rápido e você controla cada volume com precisão.

## Confira

Ouça o resultado em **fone e no alto-falante do celular**. A voz precisa estar clara nos dois. Música que só aparece no fone está bem. Música que atrapalha no alto-falante está alta.
