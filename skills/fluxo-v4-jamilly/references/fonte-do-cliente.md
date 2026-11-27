# Usar a fonte do cliente que o Claude não tem

1. **Pegue o arquivo**: Manual de marca, Drive do cliente ou identidade no Looply. Aceita .ttf, .otf, .woff ou .woff2 de uma fonte licenciada para o cliente.
2. **Guarde na pasta do cliente**: C:\Clientes\[cliente]\Fontes (e o mesmo no Obsidian, em Entregas, identidade visual e caminhos).
3. **Cite no prompt**: No bloco Identidade: "Fonte: Galano Grotesque Medium, arquivo C:\Clientes\Criare\Fontes\Galano-Medium.otf".
4. **O Claude instala ou embute**: Conforme o destino da peça (tabela abaixo). Ele roda o instalador ou copia o arquivo para o projeto.
5. **Ele confere**: Mostra o nome da família carregada e um screenshot com o texto na fonte, para ter certeza de que não caiu em fonte reserva.
6. **Figma é a exceção**: O conector do Figma não carrega fonte instalada. O Claude monta com Figtree provisória, copiando tamanho e espaçamento, avisa quais textos são provisórios e você reaplica a fonte no Figma do computador.

## Por destino
- **Imagem por código (Pillow, scripts)**: Lê o arquivo da fonte direto pelo caminho, sem instalar.
- **Vídeo no Remotion**: Copia a fonte para public/fonts e declara com @font-face ou loadFont.
- **LP, site e página de aprovação (HTML)**: @font-face apontando para o arquivo na pasta do projeto, ou fonte embutida.
- **Site Next.js**: next/font/local com o arquivo do projeto.
- **CapCut, PowerPoint, Premiere**: Instala a fonte no Windows (só para o seu usuário) e você reabre o programa.
- **Figma (conector)**: Não carrega: usa Figtree provisória e você reaplica no desktop.

## Prompt
```
/fluxo-v4-jamilly Fonte do cliente [cliente]: arquivo [C:\Clientes\cliente\Fontes\arquivo.otf]. Use esta fonte nas peças deste pedido ([destino: imagem | Remotion | HTML | CapCut | Figma]). Instale ou embuta conforme o destino, me mostre o nome da família carregada e um screenshot do texto nessa fonte para eu ver que não caiu em fonte reserva. No Figma use Figtree provisória e liste os textos que preciso reaplicar.
```

## Comando
```
python "C:\Users\Usuario\.claude\skills\fluxo-v4-jamilly\ferramentas\instalar_fonte.py" "C:\Clientes\[cliente]\Fontes" --projeto "C:\caminho\do\projeto"
```

Instalação só para o usuário atual do Windows, sem administrador. Use fonte licenciada para o cliente; não suba fonte para repositório público.
