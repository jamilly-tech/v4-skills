# Prompt de imagem fora da prancheta

O prompt não entra na arte. Fica à direita da prancheta, num frame de texto chamado `Prompt NN`, na mesma altura do frame da peça. Quem abre o Figma lê a peça e, ao lado, como gerar a foto.

Vale para post sem foto, para cena que a pasta não tem e para qualquer imagem de IA liberada pelo cliente.

## Antes de escrever
1. Leia a nota do cliente no Obsidian (`1 Clientes\[cliente]`) e "Feedbacks e ajustes". Identidade e veto de lá vencem este modelo.
2. Anote o que a marca vende, as cores em hex, a luz e o que é proibido.
3. A referência de layout não vira cor, produto nem luz de outra marca.

## O que o frame precisa dizer
1. Marca e o que ela vende (produto, loja ou ambiente real).
2. Cores em hex, usadas na luz e no cenário.
3. Luz do cliente (quente de loja, fria de fábrica, fachada de dia).
4. Cena em uma frase: quem, ação, enquadramento.
5. Lente e distância (close ou plano médio).
6. Negativos: sem outra marca, sem logo inventado, sem texto dentro da foto, sem banco de imagem, sem mão deformada, sem letreiro ilegível, sem cara de IA.

Texto, preço, logo e CTA são camadas do Figma. A imagem não carrega letra.

## O que não fazer
- Prompt genérico ("foto bonita", "escritório moderno", "sorvete apetitoso").
- Misturar identidade (cor de móvel em peça de comida, amarelo de peça em hotel, logo de outra marca).
- Colocar o prompt dentro da prancheta ou em comentário solto.
- Gerar a imagem com texto, preço ou logo embutidos.

## Modelo (colar no frame Prompt NN)
```
Identidade: [marca]. Vende: [produto ou ambiente]. Cores: [hex]. Luz: [tipo]. Proibido: [vetos do cliente].

Cena: [uma frase com quem e a ação]. Enquadramento: [close ou médio], lente [35 ou 50 mm], luz [descrição com as cores hex]. Sem texto na imagem, sem logo, sem preço, sem mãos deformadas, sem outra marca, sem cara de banco de imagem.
```

Exemplo Jamil (sorvete, não genérico):
```
Identidade: Jamil Sorvetes. Vende: copo e milkshake da loja, logo Jamil visível no copo. Cores: rosa #F391C0, chocolate #41110F, creme #FFECD7, mel #F6A520, vinho #860D3D. Luz: janela ou loja, quente, sem flash. Proibido: outra sorveteria, texto na foto, flash, mão deformada.

Cena: mão em primeira pessoa segurando o copo Jamil, calda de chocolate escorrendo, balcão da loja ao fundo. Enquadramento: close, lente 50 mm. Sem texto na imagem, sem logo inventado, sem outra marca.
```
