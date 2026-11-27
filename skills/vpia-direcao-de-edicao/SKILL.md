---
name: vpia-direcao-de-edicao
description: Método Vídeo Pro IA para começar qualquer edição de vídeo. Lê a pasta do cliente, identifica take, voz, referência e marca, copia o estilo de um vídeo de referência (legenda, palavras-chave, nível da música, ritmo) e define o plano antes de abrir o Remotion. Use sempre que o pedido for "edita esse vídeo", "faz igual a esse", "copia o estilo da referência" ou quando chegar uma pasta nova de cliente.
---

# Direção de edição (Método Vídeo Pro IA)

Antes de cortar ou animar qualquer coisa, entenda o que tem na pasta e o que o vídeo precisa entregar. Edição boa começa com uma decisão clara, não com efeito.

## 1. Mapeie a pasta

Liste os arquivos e classifique cada um:

| Tipo | Como reconhecer |
|---|---|
| Take principal | Vídeo mais longo com a pessoa falando |
| Voz separada | Áudio (.wav, .mp3, .m4a) com a fala, quando os takes vêm mudos ou ruins |
| Referência | Arquivo com "referência", "exemplo", "modelo" no nome, ou indicado no pedido |
| B-roll | Vídeos curtos sem fala, de produto, ambiente, mãos |
| Marca | Logo (PNG/SVG), paleta, fonte, card de contato, vinheta |
| Sons do cliente | Efeitos que o cliente já usa (pop, clique, whoosh) |

Regras:
- Se a referência citada no pedido **não estiver na pasta, pergunte**. Nunca invente o estilo.
- Se houver dois arquivos que podem ser o take principal, confirme qual antes de editar.
- Use somente o logo e os materiais do cliente. Não acrescente logos de eventos, parceiros ou ferramentas.

## 2. Leia a referência como receita

Assista à referência e anote em números, não em adjetivos:

- **Legenda:** fonte, peso, tamanho em relação à tela, posição vertical (% da altura), quantas palavras por bloco, caixa alta ou baixa, pontuação, cor de destaque.
- **Palavras-chave:** quando aparecem, tamanho, posição, se têm ícone ou fundo.
- **Ritmo:** duração média entre cortes, quantos zooms por minuto, quando entra B-roll.
- **Telas de motion:** cores, entrada e saída (wipe, deslize, corte seco), texto cinético.
- **Áudio:** quantos dB a música fica abaixo da voz, se tem efeito em cada inserção.
- **Final:** CTA, card, vinheta, ou termina limpo.

Transforme "dinâmico", "clean" ou "premium" em decisões que dá para conferir. Por exemplo: "legenda de até 2 linhas a 70% da altura" ou "zoom só em 3 momentos".

## 3. Escreva o plano curto

Antes de editar, registre em poucas linhas:

1. **Objetivo:** o que a pessoa que assiste deve sentir ou fazer no fim.
2. **Formato:** 1080x1920 (reels), 1920x1080 (YouTube) ou ambos. Taxa de quadros do take.
3. **Estilo:** a receita do passo 2, ou o padrão já aprovado do cliente.
4. **Sequência:** cada inserção presa a uma **frase da fala**, não a um tempo chutado.
5. **Entrega:** nome do arquivo final e onde salvar.

## 4. Padrão aprovado vale ouro

Se o cliente já aprovou um estilo antes, reutilize o projeto anterior: copie a pasta do projeto que funciona (incluindo `node_modules`) em vez de começar do zero. Mude apenas o que o pedido novo pede.

## Nunca

- Começar a animar sem saber qual é o take certo.
- Copiar textos, marca ou dados da referência. Copie só o **estilo**.
- Encher o plano de música, IA e efeitos que ninguém pediu.
