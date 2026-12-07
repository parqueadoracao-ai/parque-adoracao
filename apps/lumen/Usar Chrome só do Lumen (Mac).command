#!/bin/bash
# Faz o Lumen abrir num Chrome só dele (ícone próprio no Dock).
# Assim dá para abrir e fechar o Chrome normal (para baixar uma música, por exemplo)
# sem fechar o Lumen sem querer. Rode de novo para desfazer.
cd "$(dirname "$0")"
PASTA="$(pwd)"
PERFIL="$HOME/Library/Application Support/Lumen Chrome"
echo ""
echo "  CHROME SÓ DO LUMEN"
echo ""
if [ ! -d "/Applications/Google Chrome.app" ]; then
  echo "  O Google Chrome não está instalado neste Mac."
  read -n 1 -s -r -p "  Aperte qualquer tecla para fechar"; exit 1
fi

if [ -f "$PERFIL/.ativado" ]; then
  echo "  O Lumen já abre no Chrome só dele."
  echo "  Quer DESFAZER e voltar a abrir no Chrome normal? (s/n)"
  read -n 1 -r R; echo ""
  if [ "$R" = "s" ] || [ "$R" = "S" ]; then
    rm -f "$PERFIL/.ativado"
    echo "  Pronto: o ícone Lumen volta a abrir no Chrome normal."
    echo "  (As músicas e configurações do Chrome normal continuam lá, como estavam.)"
  fi
  echo ""; read -n 1 -s -r -p "  Aperte qualquer tecla para fechar"; exit 0
fi

echo "  Depois disto, o Lumen abre num Chrome separado, com ícone próprio no Dock."
echo "  Fechar o Chrome normal não fecha mais o Lumen."
echo ""
echo "  ATENÇÃO: esse Chrome do Lumen começa VAZIO. Faça num dia de teste, longe do culto:"
echo "   1. No Lumen aberto agora, vá em Config › Backup e salve o arquivo (Backup completo)."
echo "   2. Volte aqui."
echo ""
echo "  Já salvou o backup? (s/n)"
read -n 1 -r R; echo ""
if [ "$R" != "s" ] && [ "$R" != "S" ]; then
  echo "  Nada foi mudado. Faça o backup e rode este arquivo de novo."
  echo ""; read -n 1 -s -r -p "  Aperte qualquer tecla para fechar"; exit 0
fi

# fecha o Lumen que está aberto no Chrome normal (para não ficarem dois Lumens ligados)
osascript >/dev/null 2>&1 <<'OSA'
if application "Google Chrome" is running then
  tell application "Google Chrome"
    repeat with w in windows
      repeat with t in (tabs of w)
        if (URL of t) starts with "file://" and (URL of t) contains "/Lumen_v" then close t
      end repeat
    end repeat
  end tell
end if
OSA

mkdir -p "$PERFIL" && touch "$PERFIL/.ativado"
echo ""
echo "  ✅ Ativado! O Lumen vai abrir agora no Chrome dele."
echo ""
echo "  Falta só trazer os seus dados (uma vez só):"
echo "   • No Lumen: Config › Backup › Restaurar → escolha o arquivo de backup."
echo "   • Depois, reconecte a pasta de mídias (botão da pasta, nas caixas de Vídeos/Fotos)."
echo "   • Na primeira vez o Chrome pode pedir permissão para janelas e telas: permita."
echo ""
ABRIR="$(ls "$PASTA"/Abrir\ Proje*\(Mac\).command 2>/dev/null | head -1)"
[ -n "$ABRIR" ] && bash "$ABRIR" >/dev/null 2>&1 &
sleep 2
read -n 1 -s -r -p "  Aperte qualquer tecla para fechar"
