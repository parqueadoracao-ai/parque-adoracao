#!/bin/bash
cd "$(dirname "$0")"
for p in /usr/local/bin /opt/homebrew/bin; do [ -x "$p/node" ] && export PATH="$p:$PATH"; done

# 1) abre a versão mais nova do app (no Chrome, se tiver)
APP="$(ls -t *umen*.html *rojecao*.html 2>/dev/null | head -1)"
if [ -n "$APP" ]; then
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
