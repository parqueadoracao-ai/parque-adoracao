# Instruções para o Claude neste repositório

- Fale sempre em português do Brasil, de forma simples: o dono do projeto está aprendendo programação.
- Cada app é um único arquivo HTML (HTML + CSS + JS juntos), sem etapa de build. Mantenha assim, a menos que o dono peça outra coisa.
- Estrutura: `apps/<nome>/index.html` para cada app e `design/` para protótipos visuais. Veja o README.md.
- Ao mudar um app, atualize a constante de versão (ex.: `const VER='1.9'`) e o título/rodapé onde a versão aparece.
- Os apps são usados no celular durante os cultos: teste sempre em largura de celular e toque (botões grandes, nada de passar o mouse).
- O app do músico usa Firebase (modo DM) e o e-mail do administrador do DM está no código: não mude sem pedir.
- Antes de mudanças grandes, mostre um plano curto e espere o OK.
- Depois de testar, faça commit com mensagem em português explicando o que mudou.
- O app do músico (`apps/cifras-worship-pro`) publica sozinho no Netlify quando entra na `main`: não gere ZIP.
- O Editor (`apps/cifras-editor`) é publicado no **Firebase Hosting** (https://cifras-worship-pro.web.app) pelo GitHub Actions (`.github/workflows/editor-firebase.yml`, segredo `FIREBASE_SERVICE_ACCOUNT`) sempre que a pasta muda na `main`; é instalado como app pelo Chrome. Não depende mais do Netlify (desde a 2.2, 07/12/2026). Nos commits que mexem só no Editor, ponha `[skip netlify]` na mensagem. No app do músico, a cada versão nova atualize também o nome do cache no `sw.js` (ex.: `cwp-v2.2.4`) e a lista de "Novidades da versão".
- Faça os commits com o autor `parqueadoracao-ai <parqueadoracao@gmail.com>` (autorizado pelo dono): o plano gratuito do Netlify bloqueia a publicação quando aparece outro autor num repositório privado.
- Lumen no Mac: tudo fica em `Documentos › 02 - Lumen`, montado pelo `Organizar Lumen (Mac).command` (o `Organizar apps (Mac).command` chama ele). Arquivo novo do Lumen deve entrar nesse organizador, não em outra pasta.
- A cada versão nova do Lumen, publique `apps/lumen/index.html` no Artefato de sempre (https://claude.ai/artifact/VXexXJRRKiB2avrdYXb1wv), atualizando o mesmo link, e avise o dono. É só uma cópia de segurança: o culto usa o arquivo do Mac.
- Atualização automática no Mac: o Lumen já se atualiza sozinho pelo ícone da Mesa (chave de leitura do GitHub em `02 - Lumen/.chave-github`, configurada pelo `Configurar atualização automática (Mac).command`). O Lumina Tracks já tem o mesmo esquema (desde 27/11/2026): `apps/lumina-tracks/Abrir Lumina Tracks (Mac).command`, usando a chave do Lumen, instalado pelo `Organizar apps (Mac).command` (função `app_auto`). O Lumina Wave também tem (desde a 1.1.0, 28/11/2026): `apps/lumina-wave/Abrir Lumina Wave (Mac).command`, instalado pelo `app_auto`. Combinado com o dono: na próxima vez que mudarmos o Lumina Cut, montar o mesmo esquema para ele com `app_auto` (antes, mostrar o plano curto e esperar o OK). A cada versão nova do Lumina Wave, publique `apps/lumina-wave/index.html` também no Artefato de sempre (https://claude.ai/artifact/R2hHfWtXaYFym2yZemswCn). Nunca peça para o dono colar a chave no chat.
