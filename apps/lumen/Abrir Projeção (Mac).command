#!/bin/bash
cd "$(dirname "$0")"
PASTA="$(pwd)"
for p in /usr/local/bin /opt/homebrew/bin; do [ -x "$p/node" ] && export PATH="$p:$PATH"; done

# Se o Lumen já está aberto no Chrome, só traz a aba dele para a frente (não abre uma segunda cópia).
# Na primeira vez o Mac pergunta se o Terminal pode controlar o Google Chrome: responda OK.
JA="$(osascript 2>/dev/null <<'OSA'
if application "Google Chrome" is running then
  tell application "Google Chrome"
    repeat with w in windows
      set i to 0
      repeat with t in tabs of w
        set i to i + 1
        set u to URL of t
        if u starts with "file://" and u contains "/Lumen_v" and u does not contain "#desligado" then
          set active tab index of w to i
          set index of w to 1
          activate
          return "sim"
        end if
      end repeat
    end repeat
  end tell
end if
return "nao"
OSA
)"

# 0) atualização automática pelo GitHub (só se a chave foi configurada)
#    Compara os arquivos desta pasta com os da "main" e baixa o que mudou:
#    o app (Lumen_vX.html) e o servidor das TVs (server.js, tela.html).
#    Sem internet ou sem chave: segue com o que já está no Mac.
API="https://api.github.com/repos/parqueadoracao-ai/parque-adoracao/contents/apps/lumen"
CHAVE="$PASTA/.chave-github"
avisa(){ osascript -e "display notification \"$1\" with title \"Lumen\"" >/dev/null 2>&1; }
gitsha(){ { printf 'blob %s\0' "$(wc -c <"$1" | tr -d ' ')"; cat "$1"; } | shasum | cut -d' ' -f1; }
if [ "$JA" != "sim" ] && [ -s "$CHAVE" ]; then
  echo "  Procurando versão nova do Lumen…"
  TOKEN="$(tr -d ' \r\n' <"$CHAVE")"
  TMP="$(mktemp -d)"
  CODE="$(curl -s -m 6 -o "$TMP/lista.json" -w '%{http_code}' -H "Authorization: Bearer $TOKEN" "$API?ref=main")"
  if [ "$CODE" = "401" ]; then
    avisa "A chave do GitHub venceu ou foi apagada. Rode \\\"Configurar atualização automática\\\" de novo."
  elif [ "$CODE" = "200" ]; then
    # nome e sha de cada arquivo da pasta apps/lumen no GitHub
    LISTA="$(osascript -l JavaScript -e 'function run(a){var j=JSON.parse(a[0]);return j.filter(function(x){return x.type==="file"}).map(function(x){return x.name+"\t"+x.sha+"\t"+x.url}).join("\n")}' "$(cat "$TMP/lista.json")" 2>/dev/null)"
    shaDe(){ printf '%s\n' "$LISTA" | awk -F'\t' -v n="$1" '$1==n{print $2}'; }
    baixa(){ curl -sfL -m 90 -H "Authorization: Bearer $TOKEN" -H "Accept: application/vnd.github.raw" "$API/$1?ref=main" -o "$2"; }

    # app
    ATUAL="$(ls -t *umen*.html 2>/dev/null | head -1)"
    NOVO_SHA="$(shaDe index.html)"
    if [ -n "$NOVO_SHA" ] && { [ -z "$ATUAL" ] || [ "$(gitsha "$ATUAL")" != "$NOVO_SHA" ]; }; then
      if baixa index.html "$TMP/index.html" && [ "$(gitsha "$TMP/index.html")" = "$NOVO_SHA" ]; then
        VER="$(grep -o "const VERSION = '[^']*'" "$TMP/index.html" | head -1 | cut -d"'" -f2)"
        APP="Lumen_v${VER:-novo}.html"
        for f in *umen*.html; do
          [ -e "$f" ] || continue; [ "$f" = "$APP" ] && continue
          mkdir -p "Versões antigas" && mv -f "$f" "Versões antigas/"
        done
        mv -f "$TMP/index.html" "$APP"
        echo "  Lumen atualizado para $VER"
        avisa "Lumen atualizado para a versão ${VER:-nova}."
      fi
    fi

    # servidor das TVs
    MUDOU=0
    for f in server.js tela.html; do
      S="$(shaDe "$f")"; [ -n "$S" ] || continue
      if [ ! -f "$f" ] || [ "$(gitsha "$f")" != "$S" ]; then
        baixa "$f" "$TMP/$f" && [ "$(gitsha "$TMP/$f")" = "$S" ] && mv -f "$TMP/$f" "$f" && MUDOU=1
      fi
    done
    INT="$HOME/Library/Application Support/Projecao"
    if [ $MUDOU = 1 ] && [ -d "$INT" ]; then
      cp server.js tela.html "$INT/"
      launchctl kickstart -k "gui/$(id -u)/com.projecao.servidor" >/dev/null 2>&1
      echo "  Servidor das TVs atualizado"
      avisa "Servidor das TVs atualizado."
    fi

    # o próprio abridor (este arquivo): troca com "mv", que é seguro mesmo com ele rodando
    EU="$PASTA/$(basename "$0")"
    LIN="$(printf '%s\n' "$LISTA" | awk -F'\t' '$1 ~ /^Abrir Proje.*\(Mac\)\.command$/' | head -1)"
    S="$(printf '%s' "$LIN" | cut -f2)"; U="$(printf '%s' "$LIN" | cut -f3)"
    if [ -n "$S" ] && [ -n "$U" ] && [ -f "$EU" ] && [ "$(gitsha "$EU")" != "$S" ]; then
      if curl -sfL -m 30 -H "Authorization: Bearer $TOKEN" -H "Accept: application/vnd.github.raw" "$U" -o "$TMP/abrir" && [ "$(gitsha "$TMP/abrir")" = "$S" ]; then
        chmod +x "$TMP/abrir" && mv -f "$TMP/abrir" "$EU" && echo "  Abridor do Lumen atualizado"
      fi
    fi
  fi
  rm -rf "$TMP"
fi

# 1) abre a versão mais nova do app (no Chrome, se tiver)
APP="$(ls -t *umen*.html *rojecao*.html 2>/dev/null | head -1)"
if [ "$JA" != "sim" ] && [ -n "$APP" ]; then
  if [ -d "/Applications/Google Chrome.app" ]; then open -a "Google Chrome" "$APP"; else open "$APP"; fi
fi

# 2) garante o servidor ligado (escondido)
if ! curl -s -m 1 http://localhost:3000/ping >/dev/null 2>&1; then
  PL="$HOME/Library/LaunchAgents/com.projecao.servidor.plist"
  if [ -f "$PL" ]; then
    launchctl kickstart -k "gui/$(id -u)/com.projecao.servidor" >/dev/null 2>&1 || launchctl load -w "$PL" >/dev/null 2>&1
  elif command -v node >/dev/null 2>&1; then
    nohup node server.js >/dev/null 2>&1 &
    disown
  fi
fi

# 3) fecha esta janelinha do Terminal sozinha
( sleep 0.7; osascript -e 'tell application "Terminal" to close (every window whose name contains "Abrir Projeção")' ) >/dev/null 2>&1 &
disown
exit 0
