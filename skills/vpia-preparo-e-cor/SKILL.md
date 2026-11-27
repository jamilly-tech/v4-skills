---
name: vpia-preparo-e-cor
description: Método Vídeo Pro IA para preparar takes antes de editar. Converte vídeos de iPhone 4K HDR (Dolby Vision, HEVC, girados) para 1080x1920 SDR leve, padroniza fps, converte B-roll pesado (ProRes 4K) e aplica uma correção de cor sutil e profissional. Use quando o vídeo aparecer lavado, escuro, girado, travando no Remotion, ou quando o pedido for "melhora a cor" ou "deixa a imagem mais bonita".
---

# Preparo e cor (Método Vídeo Pro IA)

Editar em cima de arquivo pesado ou com cor errada dá trabalho dobrado. Prepare tudo antes.

## 1. Inspecione o take

```
ffprobe -v error -show_entries stream=codec_name,width,height,r_frame_rate,color_transfer,color_primaries:stream_side_data=rotation -of default=nw=1 take.mov
```

Sinais de alerta:
- `color_transfer=arib-std-b67` ou `smpte2084`: é **HDR** (iPhone grava assim). No editor vai aparecer lavado.
- `rotation=-90`: o vídeo está deitado nos metadados.
- 3840x2160 em HEVC: pesado demais para editar com fluidez.

## 2. Converta iPhone HDR para SDR

```
ffmpeg -i take.mov -vf "zscale=t=linear:npl=100,format=gbrpf32le,zscale=p=bt709,tonemap=hable:desat=0,zscale=t=bt709:m=bt709:r=tv,format=yuv420p,scale=1080:1920:flags=lanczos" -r 30 -c:v libx264 -crf 16 -preset slow -an take_sdr.mp4
```

- `-an` tira o áudio quando a voz vem separada. Se o áudio do take for o bom, troque por `-c:a aac -b:a 192k`.
- O ffmpeg aplica a rotação sozinho. Confira se saiu em pé.

## 3. B-roll pesado

Clipes 4K ProRes de 1 a 2 GB: converta para o formato do projeto antes de usar.
```
ffmpeg -i clip.mov -vf "scale=-2:1080:flags=lanczos" -r 30 -c:v libx264 -crf 18 -an clip_1080.mp4
```
Para reels, recorte o centro para 9:16 ou use `scale=1080:-2` + crop, sempre mantendo o assunto principal no quadro.

## 4. Correção de cor sutil

Cliente quase sempre quer **natural, só que mais bonito**. Ponto de partida aprovado:

```
eq=contrast=1.06:brightness=0.012:saturation=1.12:gamma=0.98,curves=preset=medium_contrast,colorbalance=rm=0.015:bm=-0.01,unsharp=5:5:0.3
```

- Pele: nunca laranja nem magenta. Se exagerou, reduza a saturação antes de mexer no resto.
- Compare **antes e depois lado a lado** no mesmo quadro. Se a diferença salta aos olhos, está forte demais.

## 5. Exportação em 4K a partir de 1080p

Quando o cliente pede 4K: edite em 1080x1920 e na saída faça upscale com Lanczos para 2160x3840. Avise antes que a renderização em 4K demora bem mais (pode passar de 40 minutos para 2 a 3 minutos de vídeo).

## Nunca

- Editar em cima do HDR original e "corrigir" a cor lavada no olho.
- Esticar ou achatar imagem para caber no formato. Recorte ou componha.
- Sobrescrever o arquivo original. Sempre gere um novo.
