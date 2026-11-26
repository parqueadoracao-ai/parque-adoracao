#!/bin/bash
# Guarda neste Mac a chave de LEITURA do GitHub, para o ícone "Lumen"
# baixar sozinho as versões novas. A chave fica só aqui, no arquivo
# escondido ".chave-github" desta pasta (ninguém mais vê).
cd "$(dirname "$0")"
API="https://api.github.com/repos/parqueadoracao-ai/parque-adoracao/contents/apps/lumen?ref=main"
echo ""
echo "  ATUALIZAÇÃO AUTOMÁTICA DO LUMEN"
echo ""
echo "  Cole aqui a chave que você criou no GitHub (começa com github_pat_)."
echo "  Por segurança, ela NÃO aparece na tela enquanto você cola. Depois aperte Enter."
echo "  (Para desligar a atualização automática, só aperte Enter sem colar nada.)"
echo ""
read -r -s -p "  Chave: " T; echo ""
T="$(printf '%s' "$T" | tr -d ' \r\n')"
if [ -z "$T" ]; then
  rm -f .chave-github
  echo "  Atualização automática DESLIGADA neste Mac."
else
  CODE="$(curl -s -m 10 -o /dev/null -w '%{http_code}' -H "Authorization: Bearer $T" "$API")"
  if [ "$CODE" = "200" ]; then
    ( umask 077; printf '%s\n' "$T" > .chave-github )
    echo "  ✅ Chave funcionando e guardada!"
    echo "  Agora, sempre que você abrir o Lumen pelo ícone da Mesa, ele procura"
    echo "  versão nova no GitHub e atualiza sozinho."
  elif [ "$CODE" = "000" ]; then
    echo "  ⚠️  Sem internet agora. Conecte e rode este arquivo de novo."
  else
    echo "  ⚠️  O GitHub recusou a chave (código $CODE). Confira se ela tem acesso ao"
    echo "     repositório parque-adoracao com permissão \"Contents: Read-only\"."
  fi
fi
echo ""
read -n 1 -s -r -p "  Aperte qualquer tecla para fechar"
