# CLAUDE.md

Lido no início de cada sessão. Rascunho inicial: só a ideia está registrada. As demais
seções do template (Mantenedor, Stack, Release, Segredos etc.) entram quando o
mantenedor liberar a criação da estrutura. Segue o documento de estrutura de 20/11/2026.

## Projeto
Nergence — ambiente Linux "plug and play" para Android: Termux + X11 num só app.
- Tipo: público · Público-alvo: global (README/CHANGELOG em inglês) · Licença: GPL-3.0
- Nome nos arquivos: `nergence` · Pacote (Android): `com.nergence.app` (fixo)

## Ideia (em construção, sem plano fechado)
- Não é um Termux padrão: nasce com um **PRoot Debian já ativo**, de fábrica, com
  todas as dependências necessárias instaladas. Nada de configurar na mão.
- **Termux + X11 integrados** no mesmo app (terminal e servidor gráfico juntos).
- **Áudio de dentro do PRoot para o aparelho**: o som sai do Debian e toca no
  dispositivo, sem configuração.
- Eixo do projeto: **plug and play**. Abriu o app, o ambiente completo funciona.
- Meta: uma ferramenta mais poderosa que o Termux normal, ou deixá-la pronta para uso.

## Pontos técnicos a decidir (pesquisados em 28/11/2026)
- Pacote `com.nergence.app` exige bootstrap e pacotes compilados para esse pacote
  (o repositório oficial do Termux só publica para `com.termux`). Caminho:
  `scripts/build-bootstraps.sh` do termux-packages com `TERMUX_APP_PACKAGE` próprio
  (ou o gerador `termux-generator`, de terceiros).
- Licenças: termux-app e Termux:X11 são GPLv3; o Nergence fica em GPL-3.0.

## Contexto atual
- Foco: construção da ideia. Nenhum código nem workflow criados ainda.
- Pendente do mantenedor: nome público, e-mail, link de apoio, país, local dos segredos.
