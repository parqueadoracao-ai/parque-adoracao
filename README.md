# Parque Adoração

Projetos do Ministério de Louvor Parque Adoração, criados com a ajuda do Claude.

## O que tem aqui

| Pasta | O que é | Situação |
|---|---|---|
| `apps/cifras-worship-pro/` | **Cifras Worship Pro (Músico)**: app dos músicos (cifras, playlists, transposição, rolagem, metrônomo, afinador, caneta, modo DM pelo Firebase). É o pacote publicado no **Netlify** (`index.html`, `sw.js`, `manifest.webmanifest`, ícones). `firebase-regras.json` = regras do Firebase. | Versão 2.2.4. Versões 1.1, 1.8 e 1.9 em `versoes-antigas/`. |
| `apps/cifras-editor/` | **Cifras Worship Pro · Editor** (ferramenta do DM): editor de cifras com PDF em A4, biblioteca e cadastro de acordes (com pestana) sincronizados pelo Firebase. Publicado no Netlify em https://super-sopapillas-a98e8c.netlify.app/ (com senha). | Versão 2.1.1. A 1.8 está em `versoes-antigas/`. |
| `apps/parque-adoracao/` | **Parque Adoração**: site do ministério (instalável no celular), com dados no **Supabase**. | Versão 1.2. A versão antiga, feita como Artefato do Claude, está em `versoes-antigas/`. |
| `apps/lumen/` | **Lumen**: app de projeção para o culto (estilo Holyrics), com letras, Bíblia, mídias, temas animados, cronômetro, avisos e telas de projeção e de retorno. Feito para o computador. | Versão 2.6.0. |
| `apps/lumina-wave/` | **Lumina Wave**: editor de áudio para preparar músicas (cortar, fades, volume, normalizar, limiter, espectro) e exportar. Feito para o computador. | Versão 1.0.1. |
| `apps/lumina-cut/` | **Lumina Cut**: editor de vídeo para o computador, com projetos horizontais (1920×1080) ou verticais (1080×1920). | Versão 1.0.10. A 1.0.3 está em `versoes-antigas/`. |
| `apps/lumina-tracks/` | **Lumina Tracks**: player de multitracks para o culto, com setlist, músicas salvas, mixer com saída L (fones dos músicos: click e guia) e tracks no centro, buses, mapa da música, voz guia, voz de dinâmica e botão de pânico. Antes se chamava **Tracks Worship Pro**; o logo e o ícone originais estão em `marca-original/`. | Versão 1.0.1. As anteriores estão em `versoes-antigas/`. |
| `icones/` | **Ícones** de todos os apps, no mesmo modelo, prontos para a Mesa do Mac e para o celular. | Aprovados em 24/11/2026. |
| `dados/cifras/` | **Cifras editadas** no Editor de cifras (arquivos `.html` que o app do músico abre). Os PDFs não ficam aqui porque dá para gerar de novo pelo Editor. | 10 cifras. |
| `dados/temas-lumen/` | Temas exportados do Lumen. | 1 tema. |
| `design/player-multitracks/` | **Player Multitracks**: protótipo visual (versão PC) de um player de multitracks com mixer e roteamento L/R. | Só o desenho. O app ainda não foi construído. |

## Publicação no Netlify (automática)

Os dois sites do Cifras estão ligados a este repositório e **publicam sozinhos** quando um pull request entra na `main`:

| Site no Netlify | Pasta publicada |
|---|---|
| Editor (DM): https://super-sopapillas-a98e8c.netlify.app/ (com senha) | `apps/cifras-editor` |
| App do músico | `apps/cifras-worship-pro` |

Não é preciso gerar nem arrastar ZIP. Cada pull request também ganha um link de teste do Netlify antes do merge.

## Organizar os apps no Mac (atalhos com ícone)

Na pasta baixada do GitHub (**Code › Download ZIP**), abra **`Organizar apps (Mac).command`** com o botão direito › **Abrir** › **Abrir**. Ele:

- cria `Documentos › 07 - LUMINA CUT` (com as subpastas `01 - PROJETOS` e `02 - VÍDEOS EXPORTADOS`);
- cria o atalho **Cifras Editor**, que abre o editor no Netlify (ele precisa de internet e do login do Google);
- copia a versão do GitHub de cada app para a pasta dele: `Lumina Cut.html` e `Lumina Wave.html` (em `05 - LUMINA WAVE`) e `Lumina Tracks.html` (em `08 - LUMINA TRACKS`);
- cria na Mesa os atalhos **Lumina Cut**, **Cifras Editor**, **Lumina Wave** e **Lumina Tracks** já com os ícones.

Ele não apaga nem move nenhum arquivo. Para **atualizar** esses apps depois, baixe o ZIP de novo e rode o organizador outra vez: os arquivos são trocados pela versão nova e os atalhos continuam funcionando.

O Lumen e o Louvor Play não são copiados (o Lumen tem o abridor próprio na pasta `projeção` e o Louvor Play está no repositório `louvor-play`), mas se existirem atalhos chamados **Lumen** e **Louvor Play** na Mesa, o organizador reaplica os ícones deles.

## Lumen: montar num computador novo

A pasta `apps/lumen/` tem tudo o que o Lumen precisa: o app (`index.html`), o servidor das TVs (`server.js` e `tela.html`), os instaladores e o guia do operador.

1. Baixe a pasta `apps/lumen/` do GitHub (botão **Code › Download ZIP** na página inicial do repositório) e coloque o conteúdo de `apps/lumen/` em **Documentos › projeção**.
2. **Renomeie `index.html` para `Lumen_vX.html`** (ex.: `Lumen_v2.4.0.html`). O atalho só abre arquivos com "Lumen" no nome e escolhe sempre o mais novo.
3. Siga o `LEIA-ME.txt` (instalar o Node.js e rodar o "Instalar" do Mac ou do Windows).

Para **atualizar** o Lumen num computador que já funciona: baixe o `index.html` novo, renomeie para `Lumen_vX.html` com a versão nova e coloque na pasta **projeção**.

## De onde veio

Tudo foi recuperado dos Artefatos publicados no chat do Claude em 24/11/2026:

| Projeto | Artefato original |
|---|---|
| Cifras Worship Pro 1.8 | https://claude.ai/artifact/TdDHAgMBfD4BkxJLtK4AdV |
| Cifras Worship Pro 1.9 (teste) | https://claude.ai/artifact/GB8btvmND58aUfxRxkTRJ9 |
| Editor (Cifras Worship Pro 2026) | https://claude.ai/artifact/AmXcEjTRfMtrALLctPxuhs |
| Parque Adoração | https://claude.ai/artifact/VJcz8D7bMGKeLUGDMxcnbS |
| Player Multitracks (design) | https://claude.ai/artifact/K579MFsqMB9Wu6XvhtgJUw |
| Lumen 2.3.0 | https://claude.ai/artifact/VXexXJRRKiB2avrdYXb1wv |
| Lumina Wave 1.0.1 | https://claude.ai/artifact/R2hHfWtXaYFym2yZemswCn |
| Editor de Vídeo 1.0.3 (antigo) | https://claude.ai/artifact/Rib4XF1GRJy6bhKTBPJnBJ |
| Cifras 2.2.2, Lumina Cut 1.0.10, Lumina Tracks 1.0, site Parque Adoração 1.2 | Resgatados da pasta Downloads do Mac em 24/11/2026 |

## Pendências conhecidas

- Ícones: todos os apps têm ícone padrão na pasta `icones/` (veja `icones/README.md`). O app do músico já ganhou `manifest.webmanifest`, `apple-touch-icon.png`, `icon-192.png` e `icon-512.png`.
- O app do músico usa o Firebase (projeto `cifras-worship-pro`) para o modo DM. A configuração já está no código.
