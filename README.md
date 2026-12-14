# Parque Adoração

Projetos do Ministério de Louvor Parque Adoração, criados com a ajuda do Claude.

## O que tem aqui

| Pasta | O que é | Situação |
|---|---|---|
| `apps/cifras-worship-pro/` | **Cifras Worship Pro (Músico)**: app dos músicos (cifras, playlists, transposição, rolagem, metrônomo, afinador, caneta, modo DM pelo Firebase). Publicado no **Firebase Hosting** em https://cifras-worship-pro.web.app/musico/ pela ação do GitHub (`editor-firebase.yml`). Os músicos abrem o endereço de sempre do Netlify (https://cifras-worship-pro-v18.netlify.app), que desde 14/12/2026 é só uma **ponte** (`_redirects`, proxy 200) para o Firebase: ninguém reinstalou e os dados do celular ficaram. `firebase-regras.json` = regras do Firebase. | Versão 2.2.5 no GitHub (lista para escolher a playlist do culto; mantém categoria e "sem banda"). **No ar no Netlify desde 10/12/2026** (builds reativados no painel do Netlify e Trigger deploy). Próxima etapa: levar o app para o Firebase Hosting. Versões antigas em `versoes-antigas/` (até a 2.2.4). |
| `apps/cifras-editor/` | **Cifras Worship Pro · Editor** (ferramenta do DM): editor de cifras com PDF em A4, biblioteca e cadastro de acordes (com pestana) sincronizados pelo Firebase. Publicado no **Firebase Hosting** em https://cifras-worship-pro.web.app (instalável como app no Chrome; publica sozinho pelo GitHub Actions quando a pasta muda na `main`). O Netlify antigo: https://super-sopapillas-a98e8c.netlify.app/. | Versão 2.8.3 (11/12/2026): faixa "🔄 Nova versão" avisa quando sai versão nova (Atualizar/Depois; não recarrega sozinho). Desde a 2.8.2 (09/12/2026): em culto já publicado o botão vira "💾 Salvar e enviar convite". Desde a 2.8.1: a aba Escala fica sempre no modo claro, mesmo com o tema escuro. Desde a 2.8: Escala com faixa colorida por culto, tudo centralizado e caixinhas com o nome ("Ana pode", "Ana confirmou"); botão **👥 Escalar equipe** (painel do culto: podem / não responderam / não podem); **＋ Adicionar músico** e clique no nome para editar/excluir (g/eq); vezes no mês e no ano; textos de WhatsApp (lembrete de disponibilidade, lembrete de confirmação e escala do mês). Desde a 2.7: aba **Escala** — tabela músicos × cultos do mês com a disponibilidade de cada um (✓ pode, ✗ não pode, · sem resposta), clique no quadradinho para escalar (uma ou mais funções), Salvar/Publicar por culto e as confirmações (✅ ❌ ⏳); grava nos mesmos lugares da Escala do tablet do DM, sem mudar o app do músico. Desde a 2.6.3 (testada e aprovada pelo dono): envia as músicas do culto ao app Liturgia (⋯ do culto, botão no formulário ou depois de publicar), cada música uma vez só, na ordem da playlist e pelo Momento no culto da tela (vale o rascunho aberto). Desde a 2.5.1: abas Cifrar, Repertório (menu de categorias à esquerda, arrastar para ordenar) e Culto (monta e publica a playlist do culto no mesmo lugar do DM; botão direito/⋯ com duplicar, WhatsApp, sem banda, excluir playlist/culto); abertura animada de 5 s. Versões antigas em `versoes-antigas/` (até a 2.8.2). |
| `apps/parque-adoracao/` | **Parque Adoração**: site do ministério (instalável no celular), com dados no **Supabase**. | Versão 1.2. A versão antiga, feita como Artefato do Claude, está em `versoes-antigas/`. |
| `apps/lumen/` | **Lumen**: app de projeção para o culto (estilo Holyrics), com letras, Bíblia, mídias, temas animados, cronômetro, avisos e telas de projeção e de retorno. Feito para o computador. | Versão 2.16.0 (recebe a **Ordem do culto do app Liturgia Parque**: escuta `liturgia/lumen` no Firebase do Cifras, sem login; aviso no alto da Ordem do culto com **Usar agora** / **Agora não**; ao usar, troca a coluna 2 inteira, mantém o Pré-culto e os ids das seções de mesmo nome, e guarda a anterior no **Desfazer**; liga/desliga em Config › Cifras Worship Pro). Antes, 2.13.2 (ficha do app com nome novo, `lumen.webmanifest`, e sempre lida da internet: o Chrome não confunde mais o Lumen com o Lumina Cut). Antes, 2.13.1 (corrige o "id" do app, que fazia o ícone do Lumina Cut abrir o Lumen). Antes, 2.13.0 (Lumen como **app instalável** pelo site, com ícone próprio e modo offline; veja "Lumen como app instalável"). Antes, 2.12.0 (Saída para a live no OBS, em Conectividade, e relógio Ponteiros no Contador). Antes, 2.11.0 (Player com Caixas e Fone novos e o estilo Tocador; Contador com o Anel digital e as Caixinhas virando só o número que muda). Antes, 2.10.1 (contorno da área toda junto da aba; Comparar com o período mais antigo sempre em azul e atalhos contra o ano anterior e o período anterior). Antes, 2.10.0 (Contador com Caixinhas e Relógio + clima de Natal/RN, ampulheta nova; Player com Caixas e Fone; 4 temas da Bíblia; Comparar períodos nos Relatórios; estilos da aba selecionada; vigia do telão; um Lumen só também entre navegadores. Backup e restauração na Config desde a 2.8.1). |
| `apps/lumina-wave/` | **Lumina Wave**: editor de áudio para preparar músicas (cortar, fades, volume, normalizar, limiter, espectro) e exportar em MP3 ou WAV. Tem o **click inteligente**: detecta o BPM e os tempos da música (sem internet) e exporta o click alinhado em WAV. Tem também o **Click Manual** (você marca o tempo 1 com a tecla M), o botão **Pré-roll** (contagem com voz e voz guia antes da música, sem mexer na timeline) e o botão **Louvor Play** (WAVs alinhados e mapa de tempos). Feito para o computador. | Versão 1.4.2 (Click Manual, Pré-roll com voz guia no lugar do “1”, exportar para o Louvor Play). |
| `apps/lumina-cut/` | **Lumina Cut**: editor de vídeo para o computador, com projetos horizontais (1920×1080) ou verticais (1080×1920). | Versão 1.0.10. A 1.0.3 está em `versoes-antigas/`. |
| `apps/lumina-tracks/` | **Lumina Tracks**: player de multitracks para o culto, com setlist, músicas salvas, mixer com saída L (fones dos músicos: click e guia) e tracks no centro, buses, mapa da música, voz guia, voz de dinâmica e botão de pânico. Antes se chamava **Tracks Worship Pro**; o logo e o ícone originais estão em `marca-original/`. | Versão 1.0.2 (ícone novo + janela Ensaio, que exporta mix aumentada e mix diminuída de cada instrumento em MP3). As anteriores estão em `versoes-antigas/`. |
| `icones/` | **Ícones** de todos os apps, no mesmo modelo, prontos para a Mesa do Mac e para o celular. | Aprovados em 24/11/2026. |
| `dados/cifras/` | **Cifras editadas** no Editor de cifras (arquivos `.html` que o app do músico abre). Os PDFs não ficam aqui porque dá para gerar de novo pelo Editor. | 10 cifras. |
| `dados/temas-lumen/` | Temas exportados do Lumen. | 1 tema. |
| `dados/acordes/` | **Acordes de todos os apps** (`acordes.json`): digitação, dedos e pestana editados à mão. Veja o README da pasta. | Desde 28/11/2026 (Louvor Play 1.7.0). |
| `design/player-multitracks/` | **Player Multitracks**: protótipo visual (versão PC) de um player de multitracks com mixer e roteamento L/R. | Só o desenho. O app ainda não foi construído. |

## Publicação (Firebase Hosting, automática)

Desde 14/12/2026 os dois apps do Cifras saem pelo **Firebase Hosting**, publicados sozinhos pela ação do GitHub `editor-firebase.yml` quando a pasta muda na `main`:

| App | Endereço | Pasta |
|---|---|---|
| Editor (DM) | https://cifras-worship-pro.web.app | `apps/cifras-editor` |
| App do músico | https://cifras-worship-pro-v18.netlify.app (ponte do Netlify → https://cifras-worship-pro.web.app/musico/) | `apps/cifras-worship-pro` |

O Netlify do músico (equipe edson-alves-8-6wctg, projeto cifras-worship-pro-v18) virou só uma **ponte**: o `_redirects` da pasta busca tudo no Firebase. Deixe os builds do Netlify parados; só é preciso publicar lá de novo se o `_redirects` mudar (Active builds + Trigger deploy, 15 créditos). Não gere ZIP.

## Organizar os apps no Mac (atalhos com ícone)

Na pasta baixada do GitHub (**Code › Download ZIP**), abra **`Organizar apps (Mac).command`** com o botão direito › **Abrir** › **Abrir**. Ele:

- cria `Documentos › 07 - LUMINA CUT` (com as subpastas `01 - PROJETOS` e `02 - VÍDEOS EXPORTADOS`);
- cria o atalho **Cifras Editor**, que abre o editor no Firebase (https://cifras-worship-pro.web.app; precisa de internet e do login do Google);
- copia a versão do GitHub de cada app para a pasta dele: `Lumina Cut.html` e `Lumina Wave.html` (em `05 - LUMINA WAVE`) e `Lumina Tracks.html` (em `08 - LUMINA TRACKS`);
- cria na Mesa os atalhos **Lumina Cut**, **Cifras Editor**, **Lumina Wave** e **Lumina Tracks** já com os ícones.

**Lumina Wave com atualização automática (desde a 1.1.0):** o atalho **Lumina Wave** da Mesa abre o `Abrir Lumina Wave (Mac).command` (copiado para `05 - LUMINA WAVE`), que funciona igual ao do Lumina Tracks logo abaixo: confere a `main` do GitHub, baixa a versão nova, guarda a anterior em **05 - LUMINA WAVE › Versões antigas** e usa a mesma chave do Lumen. Para ligar, rode o `Organizar apps (Mac).command` uma vez.

**Lumina Tracks com atualização automática:** o atalho **Lumina Tracks** da Mesa abre o `Abrir Lumina Tracks (Mac).command` (copiado para `08 - LUMINA TRACKS`). Antes de abrir o app, ele confere a `main` do GitHub e, se tiver versão nova, baixa sozinho, guarda a anterior em **08 - LUMINA TRACKS › Versões antigas** e mostra um aviso no canto da tela. Ele usa **a mesma chave do Lumen** (`02 - Lumen/.chave-github`, veja "Atualização automática" abaixo): não precisa configurar nada a mais. Sem internet ou sem a chave, abre a versão que já está no Mac.

Ele não apaga nenhum arquivo. Para **atualizar** esses apps depois, baixe o ZIP de novo e rode o organizador outra vez: os arquivos são trocados pela versão nova e os atalhos continuam funcionando.

O organizador também cuida do **Lumen**, do mesmo jeito que o `Organizar Lumen (Mac).command` (veja abaixo). O Louvor Play não é copiado, porque está no repositório `louvor-play`, mas se existir um atalho chamado **Louvor Play** na Mesa, o organizador reaplica o ícone dele.

## Lumen como app instalável (desde a 2.13.0)

O Lumen também abre pelo site, igual ao Lumina Cut: **https://parqueadoracao-ai.github.io/parque-adoracao/apps/lumen/**

1. Abra o link no Chrome e clique em **Instalar app** (no alto do Lumen) ou no ícone de instalar na barra de endereço.
2. Pronto: o Lumen ganha ícone próprio (no Launchpad/Dock do Mac e no Menu Iniciar do Windows), abre em janela só dele e **funciona sem internet**.
3. Ele se atualiza sozinho: com internet, cada vez que abre ele busca a versão nova (espera no máximo 4 segundos; se a internet estiver lenta, abre a guardada e atualiza na próxima vez).

Importante:

- As músicas, temas e ajustes ficam guardados por endereço. O app instalado começa **vazio**: no Lumen antigo (ícone da Mesa), faça **Config › Backup e restauração › Fazer backup agora** e, no app instalado, **Restaurar de um arquivo**. O Lumen antigo continua intacto. Depois, reconecte a pasta de mídias, se usar.
- O **servidor das TVs** (Retorno, Outra tela e Live) continua o mesmo, instalado no computador. Na primeira vez o Chrome pode perguntar se o Lumen pode acessar dispositivos da rede local: responda **Permitir**.
- Para funcionar, o GitHub Pages precisa estar ligado neste repositório (Settings › Pages › Deploy from a branch › `main` / `/ (root)`).

## Lumen: pasta no Mac (Documentos › 02 - Lumen)

No Mac, **tudo do Lumen fica em Documentos › 02 - Lumen**. Quem coloca os arquivos lá é o **`Organizar Lumen (Mac).command`**, na raiz deste repositório:

1. Baixe o ZIP do GitHub (**Code › Download ZIP**) e abra a pasta baixada.
2. Botão direito em **`Organizar Lumen (Mac).command`** › **Abrir** › **Abrir**. Ele:
   - copia o app já com o nome da versão (ex.: `Lumen_v2.7.0.html`), o servidor das TVs (`server.js` e `tela.html`), os instaladores, o `LEIA-ME.txt` e o guia em PDF;
   - copia os temas de `dados/temas-lumen/` para a subpasta **Temas**;
   - guarda as versões antigas do app na subpasta **Versões antigas** (não apaga nada);
   - religa o servidor das TVs e refaz o ícone **Lumen** na Mesa, apontando para a pasta nova.
3. Na primeira vez, o Node.js precisa estar instalado (veja o `LEIA-ME.txt`).

### Atualização automática (Mac)

Com a chave configurada, **o ícone Lumen da Mesa se atualiza sozinho**: ao abrir, ele compara com a `main` do GitHub e baixa o que mudou (o app e o servidor das TVs). Guarda a versão anterior em **Versões antigas** e mostra um aviso no canto da tela. Sem internet, abre a versão que já está no Mac.

Para configurar (uma vez só por Mac):

1. No GitHub: foto (canto de cima à direita) › **Settings** › **Developer settings** › **Personal access tokens** › **Fine-grained tokens** › **Generate new token**.
2. Preencha: nome **Lumen Mac**; **Expiration**: o maior prazo que aparecer; **Repository access**: *Only select repositories* › **parque-adoracao**; **Permissions** › **Contents**: **Read-only**. Clique em **Generate token** e copie a chave (começa com `github_pat_`). Não cole a chave em chat nenhum.
3. Em **Documentos › 02 - Lumen**, botão direito em **Configurar atualização automática (Mac)** › **Abrir** › **Abrir**, cole a chave e aperte Enter.

A chave só consegue **ler** este repositório e fica no arquivo escondido `.chave-github` dentro de 02 - Lumen. Quando ela vencer, o Lumen avisa: é só criar outra e rodar o configurador de novo. Para desligar, rode o configurador e aperte Enter sem colar nada.

Sem a chave, para **atualizar** o Lumen: baixe o ZIP novo e rode o `Organizar Lumen (Mac)` (ou o `Organizar apps (Mac)`, que faz o mesmo junto com os outros apps).

A pasta antiga **Documentos › projeção** não é apagada: depois de conferir que o Lumen abre certo pela Mesa, pode apagá-la. As músicas, a ordem do culto e os ajustes ficam guardados no Chrome, não na pasta.

**Cópia de segurança nos Artefatos:** a versão mais nova do Lumen também fica publicada em https://claude.ai/artifact/VXexXJRRKiB2avrdYXb1wv (sempre o mesmo link; o histórico de versões fica no próprio Artefato). Ela serve só para guardar e consultar: para o culto use o arquivo do Mac, que abre as telas e fala com o servidor das TVs.

### Windows

No Windows, coloque o conteúdo de `apps/lumen/` numa pasta fixa (ex.: Documentos › Lumen), **renomeie `index.html` para `Lumen_vX.html`** (ex.: `Lumen_v2.7.0.html`) e siga o `LEIA-ME.txt`. Para atualizar, troque só o arquivo `Lumen_vX.html` pelo novo.

## De onde veio

Tudo foi recuperado dos Artefatos publicados no chat do Claude em 24/11/2026:

| Projeto | Artefato original |
|---|---|
| Cifras Worship Pro 1.8 | https://claude.ai/artifact/TdDHAgMBfD4BkxJLtK4AdV |
| Cifras Worship Pro 1.9 (teste) | https://claude.ai/artifact/GB8btvmND58aUfxRxkTRJ9 |
| Editor (Cifras Worship Pro 2026) | https://claude.ai/artifact/AmXcEjTRfMtrALLctPxuhs |
| Parque Adoração | https://claude.ai/artifact/VJcz8D7bMGKeLUGDMxcnbS |
| Player Multitracks (design) | https://claude.ai/artifact/K579MFsqMB9Wu6XvhtgJUw |
| Lumen 2.3.0 (hoje atualizado com a versão mais nova) | https://claude.ai/artifact/VXexXJRRKiB2avrdYXb1wv |
| Lumina Wave 1.4.2 | https://claude.ai/artifact/R2hHfWtXaYFym2yZemswCn |
| Editor de Vídeo 1.0.3 (antigo) | https://claude.ai/artifact/Rib4XF1GRJy6bhKTBPJnBJ |
| Cifras 2.2.2, Lumina Cut 1.0.10, Lumina Tracks 1.0, site Parque Adoração 1.2 | Resgatados da pasta Downloads do Mac em 24/11/2026 |

## Pendências conhecidas

- Ícones: todos os apps têm ícone padrão na pasta `icones/` (veja `icones/README.md`). O app do músico já ganhou `manifest.webmanifest`, `apple-touch-icon.png`, `icon-192.png` e `icon-512.png`.
- O app do músico usa o Firebase (projeto `cifras-worship-pro`) para o modo DM. A configuração já está no código.
- **Próximos passos (retomar na segunda, 14/12/2026):** 1) ~~publicar o app do músico 2.2.5 no Netlify~~ FEITO em 10/12/2026 (créditos renovados: 300 até 09/01/2027; cada deploy gasta 15; depois o dono parou os builds de novo para não gastar créditos; para a próxima versão do músico no Netlify: Activate builds + Trigger deploy); 2) migrar o app do músico para o Firebase Hosting de vez (mostrar plano curto e esperar o OK).
- **ESTADO 14/12/2026 ~09:20: MIGRAÇÃO FEITA.** O dono ligou a ponte no Netlify (equipe edson-alves-8-6wctg, projeto cifras-worship-pro-v18; Active builds + Trigger deploy, depois builds parados de novo). Conferido: o endereço do Netlify entrega a **2.4.2** vinda do Firebase (a página de erro é a do Firebase). Daqui em diante, versão nova do músico = commit em `apps/cifras-worship-pro` na `main` → o GitHub publica no Firebase em ~30 s, sem gastar créditos de deploy do Netlify. Pasta de teste apagada.
- **ESTADO 11/12/2026 ~11:50:** músico **2.4** (Minhas cifras + alerta do palco) e Lumen 2.17.0 na `main`. O músico já está no Firebase em https://cifras-worship-pro.web.app/musico/ (testado pelo dono), mas **os músicos continuam na 2.2.5 do Netlify até a ponte**. **Segunda, 14/12:** o dono liga a ponte no Netlify (Active builds + Trigger deploy, 15 créditos, depois parar os builds). O `_redirects` já está na pasta. Depois, conferir o endereço do Netlify (2.4) e apagar `apps/cifras-worship-pro-teste`.
- **ESTADO 10/12/2026 ~12:40 (retomar na segunda, 14/12/2026):**
  - No ar para os músicos: app do músico **2.2.5** no Netlify (builds parados de propósito; o culto de domingo 13/12 usa esta versão).
  - **Músico 2.3 com "Minhas cifras" PRONTO e NÃO publicado**: código no ramo `musico-2.3-minhas-cifras`. Cópia de teste em https://parqueadoracao-ai.github.io/parque-adoracao/apps/cifras-worship-pro-teste/ (pasta `apps/cifras-worship-pro-teste`). O dono testou no computador e funcionou; **falta testar no celular**.
  - **Migração ao Firebase SEM reinstalar ("ponte")**: criar um 2º site no projeto Firebase `cifras-worship-pro` só para o músico (firebase.json com targets + ação do GitHub igual à do Editor); no Netlify, um `_redirects` em `apps/cifras-worship-pro` com `/*  https://<site-do-músico>.web.app/:splat  200!` (proxy). O endereço do Netlify continua, o app instalado e os dados do celular ficam, e o conteúdo vem do Firebase. Custa 1 deploy no Netlify (15 créditos) e depois só o uso (estimado < 5 créditos/mês).
  - Segunda, com o OK do dono: juntar o ramo na `main`, montar a ponte, conferir e depois apagar a pasta de teste.
- **Autoatualização (11/12/2026):** Músico 2.4.2 no ar e Editor 2.8.3 no ar (publicado com o OK do dono). A cada 10 min, ao voltar para o app e ao reconectar, o app pergunta ao servidor se o `index.html` mudou; se houver versão maior, aparece no topo a faixa verde "🔄 Nova versão X" com **Atualizar** e **Depois**. Nunca recarrega sozinho. O Editor lê a versão do `<title>Cifras Editor X</title>` e o músico do `const VER='X'`: mantenha esses formatos. O Lumen não muda (já se atualiza ao abrir no Mac).
- **Músico 2.4.1 (11/12/2026, tarde):** alertas com lista "de quem?" (Subir/Baixar volume, Subir/Baixar retorno, Falta voz nos fones com Todos, Microfone/Instrumento sem som → Mic ministro, Mic ministra, Mic backvocal, Teclado, Violão, Guitarra, Baixo, Bateria) e recados novos (Tela de retorno sem letra, púlpito para o palco, Pilhas pro DM, Aumentar/Diminuir retorno de chão, chiado, playback, luz, "Som está bom"). O recado vai como texto (ex.: "🎧 Baixar retorno: Teclado"); o Lumen não muda.
- **ALERTA DO PALCO PARA A HOUSE MIX (11/12/2026) — PRONTO E NÃO PUBLICADO**, ramo `alerta-lumen` (feito em cima do `musico-2.3-minhas-cifras`, então já inclui o Minhas cifras):
  - **Músico 2.4**: no modo DM aparece o botão **📣 House** no menu de baixo. 8 recados prontos de um toque (Subir/Baixar meu retorno, Microfone sem som, Instrumento sem som, Baixar o volume, Falta voz no PA, Microfonia!, Venha ao palco), campo livre (até 140 letras) e **Tirar da tela**. Grava em `g/<código>/al = {id, m, t}` (o `g/` já é leitura livre e só o DM grava: **não precisa regra nova no Firebase**).
  - **Lumen 2.17.0**: escuta `g/<código>/al` com o mesmo código do grupo da Biblioteca. Mostra o **sino do Contador regressivo no centro, em 75% da tela, por 5 segundos**, e uma **faixa vermelha no alto** com bipe (repete a cada 20 s, até 4 vezes) até clicar **Visto**. Só na tela do operador: nunca no telão, retorno ou live. Recado com mais de 15 min não aparece ao abrir. Config › Cifras Worship Pro › Alertas do palco (Ligado, Bipe, Testar como aparece).
  - Testado: Lumen no navegador (sino, faixa, Visto, recado velho, texto livre, conexão real com o Firebase) e a janela do músico (envio simulado, sem gravar no Firebase).
  - **Para publicar (só com o OK do dono, depois do culto de 13/12):** juntar `alerta-lumen` na `main` (o Lumen do Mac se atualiza sozinho ao abrir; o músico sai junto com a ponte do Firebase). Conferir que o Lumen do Mac tem o código do grupo em Config › Cifras Worship Pro. Para o "Visto" voltar ao tablet, precisa regra nova no Firebase (etapa 2, ainda não feita).
- **Plano aprovado (09/12/2026): "Minhas cifras" no app do músico — fazer junto com a migração para o Firebase.** Botão "＋ Minha cifra" abre uma ficha (nome, autor, tom, BPM, YouTube, categoria) e depois a caixa da cifra (digitar ou colar). Fica só no celular do músico, numa aba própria "Minhas cifras" (não vai para a Biblioteca). Aceita acordes em cima da letra e `[C]` no texto. Pode editar, excluir e usar nas playlists dele. Backup: Exportar/Importar arquivo, com exportar pelo Compartilhar do celular para o e-mail que o músico escolher. "Sugerir ao DM" fica para depois.
