# Skills V4 para Claude

24 skills do fluxo diário: social media, tráfego, vídeo, LPs, links de aprovação, Obsidian e gestão.
Guia visual com passo a passo e prompts: https://claude.ai/artifact/PaF1yFaygkEUvFfnmgavL1

## Instalar tudo (Claude Code, recomendado)
```
/plugin marketplace add jamilly-tech/v4-skills
/plugin install v4-skills@v4
```

## Instalar uma skill só
```
npx skills add jamilly-tech/v4-skills --skill fluxo-v4-jamilly
```
Troque o nome pela skill desejada (lista abaixo).

## Instalar pelo PowerShell (sem plugin)
```
git clone https://github.com/jamilly-tech/v4-skills.git
cd v4-skills\instaladores
powershell -ExecutionPolicy Bypass -File .\instalar-TODAS.ps1
```
Uma skill: `.\instalar-<nome>.ps1`. Depois abra uma nova sessão do Claude.

## Skills
| Skill | Para que serve |
|---|---|
| fluxo-v4-jamilly | Ponto de partida: ferramentas, modelos, fluxos, critérios de arte, prompts |
| obsidian-segundo-cerebro | Cofre Obsidian, conexão com o Claude, fechamento do dia |
| planejamento-copy-referencias | Planejamento de conteúdo com copy e referências |
| vpia-copy-sem-cara-de-ia | Texto sem marcas de IA |
| abrir-task-criativo-jamilly | Task de criativos no Ekyte |
| fca-semanal-jamilly | FCA semanal no Looply |
| vpia-direcao-de-edicao, vpia-cortes-precisos, vpia-legendas-que-prendem, vpia-motion-e-insercoes, vpia-preparo-e-cor, vpia-trilha-e-mixagem, vpia-entrega-com-checklist | Método de vídeo |
| video-pro-direcao-criativa, video-pro-cortes-ritmo, video-pro-legendas, video-pro-tipografia, video-pro-recortes-camadas, video-pro-3d, video-pro-acabamento | Skills do curso Vídeo Pro IA (Remotion): direção, cortes com respiro, legendas, tipografia, recortes, 3D e revisão |
| greatpages-lp | LP em bloco único para GreatPages |
| site-premium | Site animado Next.js + GSAP + Lenis + 3D |
| site-motion-componentes | Componentes de motion para LPs |
| link-aprovacao-jamilly | Link de aprovação por cliente (modelo, e-mails, logos) |

Repositório privado: quem instalar precisa de acesso ao GitHub (`gh auth login`).
