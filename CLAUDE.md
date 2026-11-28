# CLAUDE.md

Lido no início de cada sessão. Em conflito entre uma instrução antiga do chat e este
arquivo, vale este arquivo. Decisão nova que mude algo aqui entra neste arquivo no
mesmo commit. Segue o documento de estrutura de 20/11/2026.

## Projeto
Nergence — um comando que transforma o Termux oficial num Debian pronto (PRoot) com
áudio, no Android sem root.
- Tipo: público · Público-alvo: global (README e CHANGELOG em inglês)
- Nome nos arquivos: `nergence` (ex: nergence_v0.1.0.sh; título da Release: "Nergence v0.1.0")
- Em 28/11/2026 o projeto deixou de ser um app (fork do Termux) e virou um script de
  instalação para o Termux oficial. O código do app ficou só no histórico do Git.

## Mantenedor
- Nome: rilclesaraiva · Contato: saraivarilcle@gmail.com
- Apoio: https://buymeacoffee.com/saraivarilcle · Licença: GPL-3.0
- País: BR
- Segredos: o projeto não usa mais assinatura. Os 4 secrets de assinatura do Actions
  ficaram sem uso; o mantenedor pode apagá-los (tarefa manual).

## Stack
- Stack: shell (bash) para o Termux
- Build/testes: não há build. O CI roda `bash -n`, ShellCheck e instala o script num
  prefixo Termux falso (`PREFIX`, `HOME`, `NERGENCE_TEST=1`, `NERGENCE_SKIP_SETUP=1`),
  duas vezes, conferindo os scripts gerados e o bloco do `~/.bashrc`.
- Mapa: tudo em `install.sh` (um arquivo). Ele grava `nergence-setup` e
  `nergence-session` em `$PREFIX/bin` e um bloco no `~/.bashrc`.
- Versão: `NERGENCE_VERSION` em `install.sh` · lida no CI por `VERSION_CMD`
- Versionamento: SemVer (regra; o número é calculado pelo [Unreleased], nunca escolhido)
- Release: o próprio `install.sh` (artefato `nergence_vX.Y.Z.sh`). Quem instala usa o
  `install.sh` da `main` pelo link raw do GitHub.

## Arquitetura
- `install.sh` instala os dois scripts e o gancho e roda o `nergence-setup`.
- `nergence-setup` tem `SETUP_VERSION` (histórico no próprio arquivo) e lê
  `~/.nergence/setup-version` (`setup-done` antigo conta como versão 1). Na primeira vez:
  `pkg update/upgrade`, `proot-distro` e `pulseaudio`, `debian:stable-slim` (rootfs do
  Docker Hub, via proot-distro 5, em Python). Sempre que a versão está atrás: configura o
  Debian (locale en_US.UTF-8, alsa-utils, openssh-client, fastfetch, tmux, zip, unzip,
  iproute2, dnsutils, python3). Mudou algo no Debian: subir `SETUP_VERSION` e anotar o
  histórico. Atualização tenta uma vez só (offline não trava a sessão).
- `nergence-session` roda a cada sessão interativa: chama o setup, sobe o PulseAudio
  (TCP só em 127.0.0.1; o proot-distro já exporta `PULSE_SERVER=127.0.0.1`) e abre o
  Debian (`proot-distro login debian --shared-tmp --env LANG=en_US.UTF-8`).
  `~/.nergence/no-autologin` desliga.
- Atualizar = rodar o `install.sh` de novo (não há mais app que se atualize sozinho).
- Os scripts instalados não podem depender de nada fora do Termux oficial.

## Regras de estrutura
- Seguir as convenções da stack. Nenhuma dependência nova sem justificar; antes de
  usar uma versão nova de algo, conferir na documentação oficial que ela existe e o que exige.
- Dados da pessoa já guardados (`~/.nergence`, o Debian): mudança de formato sempre com
  migração escrita e testada; nunca apagar dados para "começar limpo".
- O script nunca pede permissões extras nem usa root.

## Limites do produto (não mudam)
- Sem analytics, anúncios ou rastreamento. A rede só serve aos pacotes do Termux, ao
  rootfs Debian (Docker Hub, via proot-distro), aos pacotes do Debian e ao download do
  próprio `install.sh` no GitHub. Qualquer outra coisa só com o mantenedor.

## Fluxo de trabalho
- Todo pedido vira tarefa na lista de tarefas da sessão (a ferramenta de tarefas,
  não a memória), antes de começar: um item por pedido, mesmo pequeno. Mensagem com
  6 pedidos = 6 itens. Um item só é marcado como feito quando está feito.
- Antes de dizer que terminou: reler a mensagem original do mantenedor e conferir
  item por item contra a lista. Se a sessão acabar antes, o que ficou pendente vai
  para *Contexto atual* (ou vira issue), para a próxima sessão continuar.
- Uma tarefa por vez, mudanças pequenas. Não refatorar fora do escopo.
- Tudo direto na `main`: sem branches e sem PR. Cada push gera o artefato para vistoria.
- Rodar `bash -n` e ShellCheck antes do push. Quem prova que funciona de verdade é o
  aparelho do mantenedor: o CI não roda Termux nem PRoot, e a IA diz isso em vez de
  afirmar que testou no aparelho.
- Só dizer que terminou quando o CI daquele commit passar no GitHub.
  CI vermelho é corrigido antes de qualquer tarefa nova. Quando falha, o CI posta o
  erro como comentário no commit: `gh api repos/OWNER/REPO/commits/<sha>/comments`.
- Achados de revisão e hipóteses ainda não provadas vão para `ACHADOS.md`, nunca
  para este arquivo. Não agir sobre eles sem o mantenedor pedir.
- Registrar toda mudança em [Unreleased] no CHANGELOG.md.
- Preferir remover a acumular: o que não é usado sai.
- Na dúvida, perguntar. Nunca inventar API ou opção de comando: conferir na documentação
  (o proot-distro 5 mudou muito; o README dele está no GitHub).
- Bug que a IA não consegue reproduzir: log primeiro, correção depois. Pedir a saída do
  terminal antes de mexer; só chamar de causa o que o log sustentar.
- Bloqueio de segurança do ambiente (proxy, permissão, leitura de credencial) nunca
  é contornado: o passo vai para o CI ou para o mantenedor.

## Release (regra absoluta)
- Só com confirmação explícita do mantenedor citando a versão
  ("confirmo release v1.2.0"), na conversa. "Ok", "beleza" ou silêncio não contam.
- A versão é calculada pelo [Unreleased]: só Fixed/Security → PATCH; Added,
  Changed ou Deprecated → MINOR; quebra de compatibilidade → MAJOR (em 0.x, a regra
  vale do mesmo jeito). Número pedido fora da regra: explicar o número certo e esperar
  a confirmação com ele.
- Passos após a confirmação: (1) revisão com contexto limpo: um subagente lê só este
  arquivo e o diff desde o último release e aponta falhas; o mantenedor decide. (2) mover
  [Unreleased] para `## [X.Y.Z] - data` (CHANGELOG com mais de 300 linhas: fechar as
  versões antigas em `changelog/vA-vB.md`, terminando com `## [Earlier versions]`).
  (3) subir `NERGENCE_VERSION`. (4) commit `chore(release): vX.Y.Z` na main.
- Sem confirmação: nada de bump de versão ou mover [Unreleased]. A versão atual
  (0.1.0) ainda não tem seção no CHANGELOG, então o CI não publica nada.
- A IA nunca cria tag nem Release: o CI cria a tag e publica quando vê versão nova com
  seção no CHANGELOG.
- Toda atualização vai para os artefatos do Actions e a IA avisa com o link da execução
  do workflow `CI` **daquele commit** (nunca a do "pages build and deployment").
- Entre a vistoria e o commit de release, só mudam versão e CHANGELOG.

## Segredos
- Nunca commitar chaves, senhas ou .env. Cadastrar secrets no GitHub é tarefa do mantenedor.

## Idioma
- README e CHANGELOG: inglês (projeto global). Mensagens do script: inglês.

## Projeto público
- README com a seção de transparência sobre IA (nunca remover) e, no fim, a de
  apoio e contato com os dados de *Mantenedor*.
- Páginas legais em `docs/` (privacidade, termos, licenças), publicadas no GitHub Pages
  e linkadas no README. Software novo instalado pelo script → `docs/licenses.md` no mesmo commit.
- Coleta ou download novo → atualizar a política no mesmo commit.
- Nenhuma afirmação sem respaldo: o que README e páginas legais dizem precisa ser
  verdade no código. Na dúvida, não afirmar.

## Decisões mantidas (não propor mudar sem o mantenedor pedir)
- Usar o Termux oficial, sem fork (28/11/2026): o app próprio não convivia com o Termux
  nem com os plugins (assinatura e `sharedUserId`) e custava manutenção demais.
- Debian via `proot-distro` com `debian:stable-slim` (28/11/2026), abrindo direto no
  Debian a cada sessão, com opt-out `no-autologin`.

## Decisões recusadas (não propor de novo sem o mantenedor pedir)
- Recompilar bootstrap e pacotes com pacote próprio `com.nergence.app` (28/11/2026):
  custo alto (builds de ~3 h por arquitetura e um repo apt só nosso).
- App Android próprio (fork do Termux) (28/11/2026): um script entrega o mesmo com
  menos manutenção. Só voltaria se o objetivo virasse distribuir para quem não usa terminal.
- Transformar em "Flipper Zero" no celular (28/11/2026): o celular não tem sub-GHz nem
  RFID 125 kHz, e sem root o NFC, o Wi-Fi e o Bluetooth são limitados. Se quiser, seria
  um projeto separado.

## Contexto atual
- Foco: converter o app em script (feito em 28/11/2026). A base do setup (Debian + áudio)
  foi vistoriada em aparelho real quando ainda era app; o `install.sh` em si ainda não
  foi rodado num aparelho.
- **Integração do X11 (Termux:X11): PAUSADA por ordem do mantenedor (28/11/2026) até
  segunda ordem.** Não implementar nem propor.
- Nenhuma fase nova está liberada além da correção do que a vistoria apontar.
