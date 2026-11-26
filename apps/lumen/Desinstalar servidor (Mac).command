#!/bin/bash
PL="$HOME/Library/LaunchAgents/com.projecao.servidor.plist"
launchctl bootout "gui/$(id -u)/com.projecao.servidor" >/dev/null 2>&1 || launchctl unload "$PL" >/dev/null 2>&1
rm -f "$PL"; rm -rf "$HOME/Library/Application Support/Projecao"
pkill -f "node .*server.js" >/dev/null 2>&1
echo ""; echo "  Servidor automático removido deste Mac. (O app e suas músicas continuam.)"; echo ""
read -n 1 -s -r -p "  Aperte qualquer tecla para fechar"
