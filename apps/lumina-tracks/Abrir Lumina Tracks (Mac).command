#!/bin/bash
# =====================================================================
#  ABRIR LUMINA TRACKS (Mac)
#  É o que o ícone "Lumina Tracks" da Mesa abre.
#  1) Procura versão nova no GitHub (usa a mesma chave de leitura do
#     Lumen, guardada em Documentos › 02 - Lumen › .chave-github).
#     Se tiver versão nova, baixa e guarda a anterior em "Versões antigas".
#  2) Abre o app (no Chrome, se tiver).
#  Sem internet ou sem chave: abre o que já está no Mac, sem erro.
# =====================================================================
cd "$(dirname "$0")"
PASTA="$(pwd)"
APP="Lumina Tracks.html"
API="https://api.github.com/repos/parqueadoracao-ai/parque-adoracao/contents/apps/lumina-tracks/index.html"

avisa(){ osascript -e "display notification \"$1\" with title \"Lumina Tracks\"" >/dev/null 2>&1; }
gitsha(){ { printf 'blob %s\0' "$(wc -c <"$1" | tr -d ' ')"; cat "$1"; } | shasum | cut -d' ' -f1; }
versao(){ grep -o '<title>Lumina Tracks [^<]*' "$1" 2>/dev/null | head -1 | sed 's/<title>Lumina Tracks //'; }

# chave: a desta pasta (se um dia tiver uma própria) ou a do Lumen
CHAVE="$PASTA/.chave-github"
[ -s "$CHAVE" ] || CHAVE="$HOME/Documents/02 - Lumen/.chave-github"

if [ -s "$CHAVE" ]; then
  echo "  Procurando versão nova do Lumina Tracks…"
  TOKEN="$(tr -d ' \r\n' <"$CHAVE")"
  TMP="$(mktemp -d)"
  CODE="$(curl -s -m 6 -o "$TMP/info.json" -w '%{http_code}' -H "Authorization: Bearer $TOKEN" "$API?ref=main")"
  if [ "$CODE" = "401" ]; then
    avisa "A chave do GitHub venceu ou foi apagada. Rode \\\"Configurar atualização automática\\\" do Lumen de novo."
  elif [ "$CODE" = "200" ]; then
    NOVO_SHA="$(osascript -l JavaScript -e 'function run(a){return JSON.parse(a[0]).sha||""}' "$(cat "$TMP/info.json")" 2>/dev/null)"
    if [ -n "$NOVO_SHA" ] && { [ ! -f "$APP" ] || [ "$(gitsha "$APP")" != "$NOVO_SHA" ]; }; then
      if curl -sfL -m 90 -H "Authorization: Bearer $TOKEN" -H "Accept: application/vnd.github.raw" "$API?ref=main" -o "$TMP/novo.html" \
         && [ "$(gitsha "$TMP/novo.html")" = "$NOVO_SHA" ]; then
        if [ -f "$APP" ]; then
          VELHA="$(versao "$APP")"
          mkdir -p "Versões antigas"
          mv -f "$APP" "Versões antigas/Lumina Tracks ${VELHA:-anterior}.html"
        fi
        mv -f "$TMP/novo.html" "$APP"
        VER="$(versao "$APP")"
        echo "  Lumina Tracks atualizado para ${VER:-a versão nova}"
        avisa "Lumina Tracks atualizado para a versão ${VER:-nova}."
      fi
    fi
  fi
  rm -rf "$TMP"
fi

# abre o app (no Chrome, se tiver)
if [ -f "$APP" ]; then
  if [ -d "/Applications/Google Chrome.app" ]; then open -a "Google Chrome" "$APP"; else open "$APP"; fi
else
  avisa "Não achei o arquivo do app. Rode o \\\"Organizar apps (Mac)\\\" de novo."
fi

# fecha esta janelinha do Terminal sozinha
( sleep 0.7; osascript -e 'tell application "Terminal" to close (every window whose name contains "Abrir Lumina Tracks")' ) >/dev/null 2>&1 &
disown
exit 0
