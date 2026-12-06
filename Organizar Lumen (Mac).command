#!/bin/bash
# =====================================================================
#  ORGANIZAR LUMEN (Mac)
#  Coloca tudo do Lumen em Documentos › 02 - Lumen:
#   - o app com o nome da versão (ex.: Lumen_v2.7.0.html)
#   - o servidor das TVs, os instaladores, o LEIA-ME e o guia em PDF
#   - os temas exportados (subpasta Temas)
#  Depois religa o servidor das TVs a partir dessa pasta e refaz o
#  ícone "Lumen" na Mesa.
#  Não apaga nada: versões antigas do app vão para "Versões antigas" e a
#  pasta antiga "projeção" continua onde está (apague quando quiser).
#  Rode de novo sempre que baixar o ZIP novo do GitHub.
# =====================================================================
REPO="$(cd "$(dirname "$0")" && pwd)"
DEST="$HOME/Documents/02 - Lumen"
ORIG="$REPO/apps/lumen"
pausa(){ [ -z "$LUMEN_SEM_PAUSA" ] && { echo ""; read -r -p "Aperte Enter para fechar." _; }; }

echo ""
echo "• Lumen"
if [ ! -f "$ORIG/index.html" ]; then
  echo "   ERRO: este arquivo precisa estar dentro da pasta baixada do GitHub (parque-adoracao-main)."
  pausa; exit 1
fi

# versão escrita no app (const VERSION = '2.7.0')
VER="$(grep -o "const VERSION = '[^']*'" "$ORIG/index.html" | head -1 | cut -d"'" -f2)"
[ -z "$VER" ] && VER="novo"
APP="Lumen_v$VER.html"

mkdir -p "$DEST"

# versões antigas do app saem do caminho (o ícone abre sempre a mais nova)
for f in "$DEST"/*umen*.html; do
  [ -e "$f" ] || continue
  [ "$(basename "$f")" = "$APP" ] && continue
  mkdir -p "$DEST/Versões antigas" && mv -f "$f" "$DEST/Versões antigas/"
  echo "   versão antiga guardada: Versões antigas › $(basename "$f")"
done

# app + servidor + instaladores + guia
cp "$ORIG/index.html" "$DEST/$APP" && echo "   app copiado: Documentos › 02 - Lumen › $APP"
for f in "$ORIG"/*; do
  [ -f "$f" ] || continue
  [ "$(basename "$f")" = "index.html" ] && continue
  cp "$f" "$DEST/"
done
echo "   servidor, instaladores, LEIA-ME e guia copiados"

# temas exportados
if ls "$REPO/dados/temas-lumen/"*.json >/dev/null 2>&1; then
  mkdir -p "$DEST/Temas" && cp "$REPO/dados/temas-lumen/"*.json "$DEST/Temas/" && echo "   temas copiados: 02 - Lumen › Temas"
fi

# servidor das TVs + ícone na Mesa (usa o instalador da própria pasta)
chmod +x "$DEST/"*.command 2>/dev/null
xattr -d com.apple.quarantine "$DEST/"*.command >/dev/null 2>&1
LUMEN_SEM_PAUSA=1 bash "$DEST/Instalar (Mac).command"

# ícone do Lumen no atalho da Mesa
ICONE="$REPO/icones/lumen/lumen-mac.png"
if [ -e "$HOME/Desktop/Lumen" ] && [ -f "$ICONE" ]; then
  r="$(osascript -l JavaScript -e 'function run(a){ObjC.import("AppKit");var img=$.NSImage.alloc.initWithContentsOfFile(a[0]);if(!img||img.isNil())return "sem-imagem";return $.NSWorkspace.sharedWorkspace.setIconForFileOptions(img,a[1],0)?"ok":"falhou";}' "$ICONE" "$HOME/Desktop/Lumen" 2>/dev/null)"
  [ "$r" = "ok" ] && echo "   ícone do Lumen aplicado na Mesa" || echo "   não consegui aplicar o ícone do Lumen"
fi

# lembrete da pasta antiga
for velha in "$HOME/Documents/projeção" "$HOME/Documents/projecao" "$HOME/Documents/Projeção" "$HOME/Documents/Projecao"; do
  if [ -d "$velha" ]; then
    echo ""
    echo "   A pasta antiga \"$(basename "$velha")\" continua em Documentos."
    echo "   Abra o Lumen pelo ícone da Mesa e confira se está tudo certo;"
    echo "   depois pode apagar essa pasta antiga."
    break
  fi
done
pausa
