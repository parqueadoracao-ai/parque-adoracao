# Carteiro rápido: ligar a notificação na hora

Leva uns 5 minutos, só uma vez, no computador. Não precisa de cartão, chave nem senha.

**Use a conta Google que é dona do projeto no Firebase** (a que abre o console do Firebase com o projeto `cifras-worship-pro`).

1. Abra https://script.google.com e clique em **Novo projeto**. No alto, troque o nome para **Carteiro Cifras**.
2. Apague o que estiver no editor e cole tudo do arquivo **Codigo.gs**.
3. À esquerda, abra a engrenagem **Configurações do projeto** e marque **Mostrar arquivo de manifesto "appsscript.json" no editor**.
4. Volte ao **Editor**, abra o arquivo **appsscript.json**, apague tudo e cole o conteúdo do nosso **appsscript.json**. Salve (Ctrl+S ou Cmd+S).
5. Abra de novo o **Codigo.gs**. No alto, escolha a função **ligar** e clique em **Executar**.
6. O Google pede autorização. Escolha a sua conta. Se aparecer "O Google não verificou este app", clique em **Avançado** e em **Acessar Carteiro Cifras**: o app é seu, com este código. Depois, **Permitir**.
7. Embaixo tem que aparecer **TUDO CERTO: o carteiro está ligado.** Se aparecer erro, mande uma foto na conversa.
8. Clique em **Implantar › Nova implantação**, tipo **App da Web**. Em "Executar como" deixe **Eu**; em "Quem pode acessar", **Qualquer pessoa**. Clique em **Implantar**.
9. Copie o **URL do app da Web** (termina em `/exec`) e cole na conversa. Esse endereço não é senha: ele só manda o aviso da mensagem que já está gravada.

Depois disso o Claude põe o endereço em `const CARTEIRO=''` no Editor e publica. O carteiro do GitHub continua como reserva.
