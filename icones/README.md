# Ícones dos apps

Todos os ícones seguem o mesmo modelo: quadrado de cantos arredondados, fundo em degradê na cor do app, símbolo branco com um detalhe colorido e borda fina clara.

Página de aprovação (com todos lado a lado): https://claude.ai/artifact/J9eKR3D2Fq9EtBsS4T15eK

| Pasta | App | Cor |
|---|---|---|
| `lumen/` | Lumen (projeção) | Azul-noite com a estrela dourada |
| `lumina-wave/` | Lumina Wave (áudio) | Azul → violeta |
| `lumina-rec/` | Lumina Rec (captura de tela) | Vinho |
| `lumina-cut/` | Lumina Cut (editor de vídeo) | Roxo → rosa |
| `lumina-tracks/` | Lumina Tracks (multitracks) | Cobre |
| `cifras-musico/` | Cifras · Músico | Roxo (o original) |
| `cifras-dm/` | Cifras · DM | Vinho → laranja |
| `cifras-editor/` | Cifras · Editor | Verde-petróleo |
| `louvor-play/` | Louvor Play | Azul-marinho |
| `parque-adoracao/` | Parque Adoração | Preto-azulado |

## Arquivos em cada pasta

- `<app>-mac.png`: ícone para a Mesa do Mac (512×512, com a margem padrão do macOS).
- `<app>-mac.svg` e `<app>-celular.svg`: o desenho original, para gerar qualquer tamanho depois.
- Só nos apps de celular (`cifras-musico`, `cifras-dm`, `parque-adoracao`): `apple-touch-icon.png` (180), `icon-192.png` e `icon-512.png`, que vão até a borda porque o celular arredonda sozinho.

## Como colocar o ícone num atalho da Mesa (Mac)

1. Abra o `<app>-mac.png` (ele abre no Pré-Visualização). Aperte **⌘A** e depois **⌘C**.
2. Na Mesa, clique uma vez no atalho do app e aperte **⌘I** (Obter Informações).
3. Na janelinha que abrir, clique no **ícone pequeno lá no alto, à esquerda** (ele fica com uma borda azul) e aperte **⌘V**.

Para um app que ainda não tem atalho: no Finder, clique com o botão direito no arquivo `.html` do app › **Criar Alias**, arraste o alias para a Mesa, renomeie (ex.: "Lumina Wave") e siga os 3 passos acima.
