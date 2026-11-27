# Usar a fonte do cliente nas peças

Já feito na Todeschini (Avenir, biblioteca em C:/Users/Usuario/.claude/fonts/Avenir-Todeschini), na Italínea (Pillow sobre PNG) e nos reels do Renan (Remotion). Procure SEMPRE antes de usar substituta.

1. **Guarde o arquivo da fonte**: Manual de marca, Drive do cliente ou identidade no Looply. Salve na biblioteca permanente C:\Users\Usuario\.claude\fonts\[cliente] (a da Todeschini, Avenir, já está lá) e anote o caminho no Obsidian, em Entregas, identidade visual e caminhos.
2. **Instale no Windows**: O script instala só para o seu usuário, sem administrador. Figma, CapCut e PowerPoint passam a enxergar a fonte depois de reabrir.
3. **Eu procuro antes de substituir**: Antes de usar fonte substituta eu confiro a biblioteca .claude\fonts, as fontes instaladas, a pasta do cliente e o Drive. Foi assim com a Avenir da Todeschini.
4. **Crio a peça por código com a fonte**: HTML com @font-face apontando para o arquivo e Chrome sem tela (gerador gen3.py da Todeschini) ou Pillow lendo o .otf direto (ajustes da Italínea sobre os PNGs). Nos reels, Remotion com a fonte em public/fonts.
5. **Mando ao Figma em camadas editáveis**: Pelo html_to_figma o texto vira texto editável. No seu Figma do computador a fonte aparece porque está instalada.
6. **Confiro**: Mostro o nome da família carregada e um screenshot. Fonte reserva no lugar da do cliente é reprovação.

**Limitação:** Única limitação: editar pelo conector um texto que já existe no Figma numa fonte ausente (Filson, Galano, Loew). Aí eu recrio o texto com Figtree provisória e aviso, ou refaço a peça por código com a fonte real.

## Por destino
- **Peça nova para o Figma**: HTML com @font-face + Chrome sem tela + html_to_figma, em camadas editáveis (Todeschini).
- **Ajuste em PNG aprovado**: Pillow com o arquivo da fonte, sem mexer no resto da peça (Italínea Expansão).
- **Vídeo no Remotion**: Fonte em public/fonts, declarada com @font-face ou loadFont (reels do Renan, Vídeo Pro IA).
- **LP, site e página de aprovação**: @font-face apontando para o arquivo da pasta do projeto.
- **CapCut, PowerPoint, Premiere**: Fonte instalada no Windows; reabrir o programa.
- **Editar texto existente no Figma em fonte ausente**: Conector não carrega: Figtree provisória com aviso, ou refazer por código.

## Prompt
```
/fluxo-v4-jamilly Fonte do cliente [cliente]. Procure primeiro em C:\Users\Usuario\.claude\fonts, nas fontes instaladas e na pasta do cliente; se não achar, o arquivo está em [caminho]. Instale para o meu usuário e guarde na biblioteca. Gere as peças por código com a fonte (HTML + Chrome ou Pillow) e envie ao Figma em camadas editáveis. Me mostre o nome da família carregada e um screenshot do texto; não use fonte substituta sem me avisar.
```

## Comando
```
python "C:\Users\Usuario\.claude\skills\fluxo-v4-jamilly\ferramentas\instalar_fonte.py" "C:\Clientes\[cliente]\Fontes" --cliente "[cliente]"
```

Instalação só para o usuário atual do Windows, sem administrador. Use fonte licenciada para o cliente; não suba fonte para repositório público.
