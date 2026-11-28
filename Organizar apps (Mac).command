#!/bin/bash
# =====================================================================
#  ORGANIZAR APPS (Mac)
#  - cria as pastas dos apps em Documentos
#  - copia a versão do GitHub de cada app para a pasta dele
#  - cria o atalho na Mesa com o ícone certo
#  Não apaga nenhum arquivo seu (só guarda versões antigas do Lumen numa
#  subpasta). Pode rodar de novo sempre que
#  baixar uma versão nova do GitHub: ele atualiza os apps e mantém os atalhos.
# =====================================================================
REPO="$(cd "$(dirname "$0")" && pwd)"
DOC="$HOME/Documents"
MESA="$HOME/Desktop"
ok=0; erro=0

echo ""
echo "Organizando os apps..."
echo ""

if [ ! -d "$REPO/apps" ] || [ ! -d "$REPO/icones" ]; then
  echo "ERRO: este arquivo precisa estar dentro da pasta baixada do GitHub (parque-adoracao-main)."
  read -r -p "Aperte Enter para fechar." _; exit 1
fi

# põe o ícone (PNG) num arquivo ou atalho
por_icone() {
  osascript -l JavaScript -e 'function run(a){ObjC.import("AppKit");var img=$.NSImage.alloc.initWithContentsOfFile(a[0]);if(!img||img.isNil())return "sem-imagem";return $.NSWorkspace.sharedWorkspace.setIconForFileOptions(img,a[1],0)?"ok":"falhou";}' "$1" "$2" 2>/dev/null
}

# app <nome na Mesa> <arquivo no GitHub> <pasta em Documentos> <nome do arquivo> <ícone>
app() {
  local nome="$1" origem="$REPO/$2" pasta="$DOC/$3" arq="$4" icone="$REPO/icones/$5/$5-mac.png"
  local destino="$pasta/$arq" atalho="$MESA/$nome"
  echo "• $nome"
  if [ ! -f "$origem" ]; then echo "   não achei $2 na pasta do GitHub"; erro=$((erro+1)); return; fi
  mkdir -p "$pasta"
  cp "$origem" "$destino" && echo "   app copiado para Documentos › $3 › $arq"
  if [ -e "$atalho" ]; then
    echo "   atalho na Mesa já existe"
  else
    osascript -e "tell application \"Finder\" to make new alias file at (POSIX file \"$MESA\" as alias) to (POSIX file \"$destino\" as alias) with properties {name:\"$nome\"}" >/dev/null 2>&1 \
      && echo "   atalho criado na Mesa" \
      || { echo "   não consegui criar o atalho (veja o aviso no fim)"; erro=$((erro+1)); return; }
  fi
  [ "$(por_icone "$icone" "$atalho")" = "ok" ] && echo "   ícone aplicado" || { echo "   não consegui aplicar o ícone"; erro=$((erro+1)); return; }
  ok=$((ok+1))
}

# app_auto <nome na Mesa> <pasta no GitHub> <pasta em Documentos> <nome do arquivo> <ícone> <abridor>
# igual ao app(), mas o atalho da Mesa aponta para o abridor (.command), que
# procura versão nova no GitHub antes de abrir (atualização automática)
app_auto() {
  local nome="$1" orig="$REPO/$2" pasta="$DOC/$3" arq="$4" icone="$REPO/icones/$5/$5-mac.png" abridor="$6"
  local atalho="$MESA/$nome"
  echo "• $nome (com atualização automática)"
  if [ ! -f "$orig/index.html" ] || [ ! -f "$orig/$abridor" ]; then echo "   não achei o app em $2 na pasta do GitHub"; erro=$((erro+1)); return; fi
  mkdir -p "$pasta"
  if [ -f "$pasta/$arq" ] && ! cmp -s "$orig/index.html" "$pasta/$arq"; then
    local velha; velha="$(grep -o "<title>$nome [^<]*" "$pasta/$arq" | head -1 | sed "s/<title>$nome //")"
    mkdir -p "$pasta/Versões antigas" && mv -f "$pasta/$arq" "$pasta/Versões antigas/$nome ${velha:-anterior}.html"
    echo "   versão antiga guardada: Versões antigas"
  fi
  cp "$orig/index.html" "$pasta/$arq" && echo "   app copiado para Documentos › $3 › $arq"
  cp "$orig/$abridor" "$pasta/$abridor"
  chmod +x "$pasta/$abridor"; xattr -d com.apple.quarantine "$pasta/$abridor" >/dev/null 2>&1
  # refaz o atalho para apontar para o abridor (o antigo vai para o Lixo)
  if [ -e "$atalho" ] || [ -L "$atalho" ]; then
    osascript -e "tell application \"Finder\" to delete (POSIX file \"$atalho\" as alias)" >/dev/null 2>&1
  fi
  osascript -e "tell application \"Finder\" to make new alias file at (POSIX file \"$MESA\" as alias) to (POSIX file \"$pasta/$abridor\" as alias) with properties {name:\"$nome\"}" >/dev/null 2>&1 \
    && echo "   atalho criado na Mesa (abre já procurando versão nova)" \
    || { echo "   não consegui criar o atalho (veja o aviso no fim)"; erro=$((erro+1)); return; }
  [ "$(por_icone "$icone" "$atalho")" = "ok" ] && echo "   ícone aplicado" || { echo "   não consegui aplicar o ícone"; erro=$((erro+1)); return; }
  [ -s "$DOC/02 - Lumen/.chave-github" ] && echo "   atualização automática: ligada (usa a chave do Lumen)" \
    || echo "   atualização automática: desligada até configurar a chave do Lumen"
  ok=$((ok+1))
}

# web <nome na Mesa> <endereço> <ícone>: atalho que abre um site (apps que precisam de internet e login)
web() {
  local nome="$1" url="$2" icone="$REPO/icones/$3/$3-mac.png" arq="$MESA/$1.webloc"
  echo "• $nome (abre o site)"
  if { [ -e "$MESA/$nome" ] || [ -L "$MESA/$nome" ]; } && [ ! -d "$MESA/$nome" ]; then
    osascript -e "tell application \"Finder\" to delete (POSIX file \"$MESA/$nome\" as alias)" >/dev/null 2>&1 \
      && echo "   o atalho antigo (versão do computador) foi para o Lixo"
  fi
  cat > "$arq" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict><key>URL</key><string>$url</string></dict></plist>
PLIST
  # esconde o ".webloc" do nome (sem precisar do Finder)
  osascript -l JavaScript -e 'function run(a){ObjC.import("Foundation");$.NSFileManager.defaultManager.setAttributesOfItemAtPathError($({NSFileExtensionHidden:true}),a[0],null);return "ok"}' "$arq" >/dev/null 2>&1
  echo "   atalho criado na Mesa"
  [ "$(por_icone "$icone" "$arq")" = "ok" ] && { echo "   ícone aplicado"; ok=$((ok+1)); } || { echo "   não consegui aplicar o ícone"; erro=$((erro+1)); }
}

app "Lumina Cut"    "apps/lumina-cut/index.html"    "07 - LUMINA CUT"          "Lumina Cut.html"    "lumina-cut"
web "Cifras Editor" "https://super-sopapillas-a98e8c.netlify.app/" "cifras-editor"
app_auto "Lumina Wave"   "apps/lumina-wave"            "05 - LUMINA WAVE"         "Lumina Wave.html"   "lumina-wave"   "Abrir Lumina Wave (Mac).command"
app_auto "Lumina Tracks" "apps/lumina-tracks"        "08 - LUMINA TRACKS"       "Lumina Tracks.html" "lumina-tracks" "Abrir Lumina Tracks (Mac).command"

# Louvor Play tem atalho próprio: aqui só (re)aplica o ícone se o atalho existir na Mesa
so_icone() {
  local nome="$1" icone="$REPO/icones/$2/$2-mac.png" atalho="$MESA/$1"
  echo "• $nome"
  if [ ! -e "$atalho" ]; then echo "   não há atalho \"$nome\" na Mesa (pulei)"; return; fi
  [ "$(por_icone "$icone" "$atalho")" = "ok" ] && { echo "   ícone aplicado"; ok=$((ok+1)); } || { echo "   não consegui aplicar o ícone"; erro=$((erro+1)); }
}
so_icone "Louvor Play" "louvor-play"

# Lumen: tudo em Documentos › 02 - Lumen (app, servidor das TVs, ícone na Mesa)
if LUMEN_SEM_PAUSA=1 bash "$REPO/Organizar Lumen (Mac).command"; then ok=$((ok+1)); else erro=$((erro+1)); fi

# subpastas do Lumina Cut
mkdir -p "$DOC/07 - LUMINA CUT/01 - PROJETOS" "$DOC/07 - LUMINA CUT/02 - VÍDEOS EXPORTADOS"

echo ""
if [ "$erro" -eq 0 ]; then
  echo "PRONTO! $ok apps organizados. Confira os atalhos na Mesa."
else
  echo "Terminou com $erro aviso(s)."
  echo "Se o Mac perguntou se o Terminal pode controlar o Finder e você negou:"
  echo "  Preferências do Sistema › Segurança e Privacidade › Privacidade › Automação"
  echo "  marque 'Finder' embaixo de 'Terminal' e rode este arquivo de novo."
fi
echo ""
read -r -p "Aperte Enter para fechar." _
