"""Instala uma fonte do cliente para o usuário atual do Windows (sem precisar de administrador)
e mostra o nome da família para usar em CSS, Remotion, Pillow e no editor de vídeo.

Uso:
  python instalar_fonte.py "C:\\Clientes\\Criare\\Fontes\\Galano-Medium.otf"
  python instalar_fonte.py "C:\\Clientes\\Criare\\Fontes"            (instala todas da pasta)
  python instalar_fonte.py "<arquivo>" --dry-run                      (só mostra o nome, não instala)
  python instalar_fonte.py "<arquivo>" --projeto "C:\\caminho\\do\\projeto"  (copia para public/fonts e gera o @font-face)

Só use fontes licenciadas para o cliente. Não suba arquivos de fonte para repositório público.
"""
import os
import shutil
import sys
from pathlib import Path

EXT = {".ttf", ".otf", ".ttc", ".woff", ".woff2"}


def nome_da_fonte(arq: Path):
    try:
        from PIL import ImageFont
        f = ImageFont.truetype(str(arq), 20)
        fam, estilo = f.getname()
        return fam, estilo
    except Exception:
        return arq.stem, "Regular"


def instalar(arq: Path):
    import winreg
    import ctypes
    destino_dir = Path(os.environ["LOCALAPPDATA"]) / "Microsoft" / "Windows" / "Fonts"
    destino_dir.mkdir(parents=True, exist_ok=True)
    destino = destino_dir / arq.name
    shutil.copy2(arq, destino)
    fam, estilo = nome_da_fonte(arq)
    nome_reg = f"{fam} {estilo}".strip() + (" (OpenType)" if arq.suffix.lower() == ".otf" else " (TrueType)")
    chave = winreg.OpenKey(winreg.HKEY_CURRENT_USER, r"Software\Microsoft\Windows NT\CurrentVersion\Fonts", 0, winreg.KEY_SET_VALUE)
    winreg.SetValueEx(chave, nome_reg, 0, winreg.REG_SZ, str(destino))
    winreg.CloseKey(chave)
    ctypes.windll.user32.SendMessageTimeoutW(0xFFFF, 0x001D, 0, 0, 0x0002, 1000, None)  # WM_FONTCHANGE
    return fam, estilo, destino


def css(fam, estilo, arq_rel):
    peso = 400
    s = estilo.lower()
    for chave, valor in (("thin", 100), ("extralight", 200), ("light", 300), ("medium", 500), ("semibold", 600), ("bold", 700), ("extrabold", 800), ("black", 900)):
        if chave in s.replace(" ", "").replace("-", ""):
            peso = valor
    formato = {".otf": "opentype", ".ttf": "truetype", ".woff": "woff", ".woff2": "woff2"}.get(Path(arq_rel).suffix.lower(), "truetype")
    return (f"@font-face {{ font-family: '{fam}'; src: url('{arq_rel}') format('{formato}'); "
            f"font-weight: {peso}; font-style: {'italic' if 'italic' in s else 'normal'}; font-display: swap; }}")


def main():
    if len(sys.argv) < 2:
        print(__doc__)
        sys.exit(1)
    alvo = Path(sys.argv[1])
    dry = "--dry-run" in sys.argv
    projeto = None
    if "--projeto" in sys.argv:
        projeto = Path(sys.argv[sys.argv.index("--projeto") + 1])
    biblioteca = None
    if "--cliente" in sys.argv:
        biblioteca = Path.home() / ".claude" / "fonts" / sys.argv[sys.argv.index("--cliente") + 1]
    arqs = [alvo] if alvo.is_file() else sorted(p for p in alvo.rglob("*") if p.suffix.lower() in EXT)
    if not arqs:
        print("Nenhuma fonte encontrada em", alvo)
        sys.exit(1)
    for a in arqs:
        fam, estilo = nome_da_fonte(a)
        if dry:
            print(f"[teste] {a.name}: família '{fam}', estilo '{estilo}'")
            continue
        fam, estilo, dest = instalar(a)
        print(f"Instalada: {a.name} -> família '{fam}', estilo '{estilo}'")
        if biblioteca:
            biblioteca.mkdir(parents=True, exist_ok=True)
            shutil.copy2(a, biblioteca / a.name)
            print("  Biblioteca permanente:", biblioteca)
        if projeto:
            pasta = projeto / "public" / "fonts"
            pasta.mkdir(parents=True, exist_ok=True)
            shutil.copy2(a, pasta / a.name)
            print("  CSS:", css(fam, estilo, f"/fonts/{a.name}"))
    if not dry:
        print("Feche e abra de novo o programa que vai usar a fonte (CapCut, Figma, PowerPoint).")


if __name__ == "__main__":
    main()
