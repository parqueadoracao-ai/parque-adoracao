#!/bin/bash
# Instala o Lumen neste Mac: servidor escondido (liga sozinho) + ícone "Projeção" na Mesa
cd "$(dirname "$0")"
PASTA="$(pwd)"
for p in /usr/local/bin /opt/homebrew/bin; do [ -x "$p/node" ] && export PATH="$p:$PATH"; done
NODE="$(command -v node)"
echo ""
echo "  Instalando o Lumen neste Mac…"
if [ -z "$NODE" ]; then
  echo "  O Node.js não está instalado. Vou abrir o site: instale a versão LTS e rode este instalador de novo."
  open "https://nodejs.org/pt"; read -n 1 -s -r -p "  Aperte qualquer tecla para fechar"; exit 1
fi
if ! "$NODE" -e "process.exit(0)" >/dev/null 2>&1; then
  echo "  O Node.js instalado não funciona nesta versão do macOS."
  echo "  Instale a versão 22 (arquivo .pkg): https://nodejs.org/dist/latest-v22.x/"
  open "https://nodejs.org/dist/latest-v22.x/"; read -n 1 -s -r -p "  Aperte qualquer tecla para fechar"; exit 1
fi

# 1) servidor em pasta interna (o macOS bloqueia programas escondidos na pasta Documentos)
DEST="$HOME/Library/Application Support/Projecao"
mkdir -p "$DEST" && cp server.js tela.html "$DEST/"

# 2) liga sozinho ao entrar no Mac e religa se cair
PL="$HOME/Library/LaunchAgents/com.projecao.servidor.plist"
mkdir -p "$HOME/Library/LaunchAgents"
cat > "$PL" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
  <key>Label</key><string>com.projecao.servidor</string>
  <key>ProgramArguments</key><array><string>$NODE</string><string>$DEST/server.js</string></array>
  <key>WorkingDirectory</key><string>$DEST</string>
  <key>RunAtLoad</key><true/>
  <key>KeepAlive</key><true/>
  <key>StandardOutPath</key><string>$DEST/servidor.log</string>
  <key>StandardErrorPath</key><string>$DEST/servidor.log</string>
</dict></plist>
PLIST
UIDN="$(id -u)"
launchctl bootout "gui/$UIDN/com.projecao.servidor" >/dev/null 2>&1 || launchctl unload "$PL" >/dev/null 2>&1
pkill -f "node .*server.js" >/dev/null 2>&1
sleep 1
launchctl bootstrap "gui/$UIDN" "$PL" >/dev/null 2>&1 || launchctl load -w "$PL" >/dev/null 2>&1

# 3) ícone "Lumen" na Mesa
chmod +x "$PASTA/"*.command 2>/dev/null
xattr -d com.apple.quarantine "$PASTA/"*.command >/dev/null 2>&1
ALVO="$PASTA/Abrir Projeção (Mac).command"
osascript >/dev/null 2>&1 <<OSA
tell application "Finder"
  try
    delete (every item of desktop whose name is "Projeção")
  end try
  try
    delete (every item of desktop whose name is "Lumen")
  end try
  set a to make new alias file at desktop to (POSIX file "$ALVO" as alias)
  set name of a to "Lumen"
end tell
OSA

# 4) confere
OK=0; for i in 1 2 3 4 5 6; do sleep 1; curl -s -m 1 http://localhost:3000/ping >/dev/null 2>&1 && OK=1 && break; done
echo ""
if [ $OK = 1 ]; then
  echo "  ✅ Pronto! O servidor está ligado, escondido, e vai ligar sozinho sempre que o Mac ligar."
  echo "  ✅ O ícone \"Lumen\" foi criado na Mesa: é só dar dois cliques nele."
else
  echo "  ⚠️  O ícone foi criado, mas o servidor não respondeu. Veja o arquivo:"
  echo "     $DEST/servidor.log"
fi
echo ""
[ -z "$LUMEN_SEM_PAUSA" ] && read -n 1 -s -r -p "  Aperte qualquer tecla para fechar"
