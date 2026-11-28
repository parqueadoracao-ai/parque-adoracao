# Acordes "de todos"

O arquivo `acordes.json` guarda os acordes editados à mão (digitação, dedos e pestana).
Ele é **um só para todos os apps** que mostram cifras: quem edita um acorde em um app
faz ele aparecer igual nos outros.

- Hoje quem lê e grava aqui: **Louvor Play** (desde a 1.7.0, botão 🎸 Editar acordes).
- Falta ensinar o **Cifras Worship Pro** (Editor e app do músico) a ler este arquivo:
  hoje eles ainda usam os acordes cadastrados no Firebase.

## Formato

```json
{
 "formato": "parque-adoracao/acordes",
 "versao": 1,
 "atualizado": "2026-11-28T23:30:00.000Z",
 "acordes": {
  "4||8": { "n": "E/G#", "s": "4(2)x2(1)4(3)5(4)0", "b": "", "u": 1795908600000, "app": "Louvor Play" }
 }
}
```

| Campo | O que é |
|---|---|
| `n` | Nome do acorde, do jeito que você escreve (cifragem usada no Brasil, ex.: `E/G#`). |
| `s` | Digitação das 6 cordas, da 6ª (mais grave) para a 1ª. `x` = não toca, `0` = solta. Casa 10 ou mais entre parênteses: `(10)`. O **dedo** vai entre parênteses logo depois da casa: `(1)` indicador, `(2)` médio, `(3)` anelar, `(4)` mínimo, `(T)` polegar. |
| `b` | Pestana (opcional): `casa:da corda-até a corda`, ex.: `1:6-1` (F com pestana) ou `1:2-1` (mini pestana do Dm7). |
| `u` | Quando foi salvo (milissegundos). |
| `app` | Qual app salvou por último. |

A chave de cada acorde (ex.: `4||8`) é `fundamental|qualidade|baixo` em números de 0 a 11
(C=0 … B=11), para que `E/G#` e `E/Ab` caiam no mesmo desenho. Para procurar um acorde,
os apps calculam essa chave pelo `n`.

## Netlify

Os apps gravam aqui com `[skip netlify]` na mensagem do commit, para **não publicar nada
nem gastar créditos** do Netlify.
