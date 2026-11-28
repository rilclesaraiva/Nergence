# CLAUDE.md

Lido no início de cada sessão. Em conflito entre uma instrução antiga do chat e este
arquivo, vale este arquivo. Decisão nova que mude algo aqui entra neste arquivo no
mesmo commit. Segue o documento de estrutura de 20/11/2026.

## Projeto
Nergence — Termux + X11 num só app Android, com um Debian em PRoot que se instala e
se configura sozinho na primeira abertura ("plug and play").
- Tipo: público · Público-alvo: global (README e CHANGELOG em inglês)
- Nome nos arquivos: `nergence` (ex: nergence_v0.1.0.apk; título da Release: "Nergence v0.1.0")
- Base: código do [termux-app](https://github.com/termux/termux-app) (GPLv3), importado
  em 28/11/2026. Termux:X11 (GPLv3) está planejado, mas pausado (ver *Contexto atual*).

## Mantenedor
- Nome: rilclesaraiva · Contato: saraivarilcle@gmail.com
- Apoio: https://buymeacoffee.com/saraivarilcle · Licença: GPL-3.0
- País (assinatura, `C=`): BR
- Segredos ficam em: local privado do mantenedor (já guardados; os 4 secrets do
  Actions já estão cadastrados). Nunca gerar outro keystore sem perguntar.

## Stack
- Stack: Android, Java/C (código do Termux), build Gradle em Groovy
- Build: `./gradlew assembleRelease` · Testes: `./gradlew testDebugUnitTest`
- Mapa: o layout do Termux foi mantido (regra 5 da seção 2: sem reestruturar).
  core → `termux-shared/` · data → `termux-shared/` + `terminal-emulator/` ·
  features → `app/src/main/java/com/termux/app` · terminal → `terminal-view/`.
  Código novo do Nergence vai em `app/src/main/java/com/termux/nergence/{core,data,features}`.
- Versão: `APP_VERSION` em `gradle.properties` · lida no CI por `VERSION_CMD`
  (versionCode = MAJOR*10000 + MINOR*100 + PATCH, nunca desce)
- Versionamento: SemVer (regra; o número é calculado pelo [Unreleased], nunca escolhido)
- Release: `./gradlew assembleRelease` → `app/build/outputs/apk/release/*.apk`
- Pacote (Android): `com.termux`, fixo (exceção, ver *Decisões mantidas*) ·
  R8 ativo no release (sem ofuscação, `-dontobfuscate`), nunca desligar
- Ícone: `app/src/main/res/drawable/ic_foreground.xml` (adaptativo, com camada
  monocromática) e PNGs legados em `mipmap-*`; só muda se o mantenedor pedir
- Ajustes e Sobre: ver seção 9 do documento de estrutura. Tela Sobre e aviso de
  atualização ainda não existem (ver *Contexto atual*).
- Atualizações: sim, via Releases públicas (pendente de implementar)

## Arquitetura
- O app é o Termux: `app` (atividade, serviços), `termux-shared` (base comum),
  `terminal-emulator` e `terminal-view`. O bootstrap oficial do Termux é baixado
  no build por `downloadBootstraps` (com checksum) e vem dentro do APK.
- Primeira abertura e atualizações (setup versionado; a base foi vistoriada em
  28/11/2026, a versão com atualização por cima ainda não): a cada abertura do app,
  `TermuxInstaller.installNergenceSetup` regrava `$PREFIX/bin/nergence-setup` e
  `nergence-session` e o bloco do `~/.bashrc` (assets em `app/src/main/assets/`),
  então um APK instalado por cima recebe os scripts novos. O `nergence-setup` tem
  `SETUP_VERSION` (histórico no próprio arquivo) e lê `~/.nergence/setup-version`
  (instalações antigas com `setup-done` contam como versão 1): na primeira vez instala
  `proot-distro` e `pulseaudio`, instala `debian:stable-slim` (rootfs do Docker Hub,
  via proot-distro 5, em Python); sempre que a versão está atrás, roda a configuração do
  Debian (locale en_US.UTF-8, alsa-utils, openssh-client, fastfetch, tmux, zip, unzip,
  iproute2, dnsutils, python3). Mudou algo no Debian: subir `SETUP_VERSION` e anotar o
  histórico. O `nergence-session` roda a cada sessão: chama o setup, sobe o PulseAudio e
  abre o Debian (`proot-distro login debian --shared-tmp`); `~/.nergence/no-autologin`
  desliga. Atualização tenta uma vez só (offline não trava a sessão). O progresso
  aparece no próprio terminal, não numa tela separada.
- Áudio (feito, vistoriado em 28/11/2026): o `.bashrc` sobe o PulseAudio do Termux com TCP só em
  127.0.0.1; o proot-distro já exporta `PULSE_SERVER=127.0.0.1` para o Debian.
- X11: ainda não existe.

## Regras de estrutura
- Feature não importa outra feature; o compartilhado sobe para core/data (vale para o
  código novo; o código importado do Termux segue o layout dele).
- Navegação entre features passa pela entrada (rotas registradas lá).
- Banco, APIs e arquivos só via data. Core sem regra de negócio.
- Seguir as convenções da stack. Nenhuma dependência nova sem justificar; antes de
  usar uma versão nova, conferir na documentação oficial que ela existe e o que exige.
- Dados da pessoa já guardados: mudança de formato sempre com migração escrita e
  testada; nunca apagar dados para "começar limpo".
- Código do Termux mantém os avisos de copyright originais. Não remover.

## Limites do produto (não mudam)
- Sem analytics, anúncios ou SDK de rastreamento. A rede só serve ao bootstrap e aos
  pacotes do Termux, ao download do rootfs Debian (Docker Hub, via proot-distro) e à
  consulta de atualização no GitHub. Qualquer outra coisa só com o mantenedor.

## Fluxo de trabalho
- Todo pedido vira tarefa na lista de tarefas da sessão (a ferramenta de tarefas,
  não a memória), antes de começar: um item por pedido, mesmo pequeno. Mensagem com
  6 pedidos = 6 itens. Um item só é marcado como feito quando está feito.
- Antes de dizer que terminou: reler a mensagem original do mantenedor e conferir
  item por item contra a lista. Se a sessão acabar antes, o que ficou pendente vai
  para *Contexto atual* (ou vira issue), para a próxima sessão continuar.
- Uma tarefa por vez, mudanças pequenas. Não refatorar fora do escopo.
- Tudo direto na `main`: sem branches (`wip/`, `feature/`…) e sem PR. Cada push
  gera o build para vistoria. Se o ambiente exigir commit ao parar, é na `main`.
- Rodar build e testes antes do push quando o ambiente permitir. Se a sessão não
  consegue compilar (ex: nuvem sem SDK ou sem acesso às dependências), o CI é a
  única prova, e a IA diz isso em vez de afirmar que testou.
- Só dizer que terminou quando o CI daquele commit passar no GitHub.
  CI vermelho é corrigido antes de qualquer tarefa nova. Quando falha, o CI posta o
  erro como comentário no commit: `gh api repos/OWNER/REPO/commits/<sha>/comments`.
- Achados de revisão e hipóteses ainda não provadas vão para `ACHADOS.md`, nunca
  para este arquivo; ao provar, anotar ao lado (provado / refutado / corrigido,
  data e commit), sem apagar. Não agir sobre eles sem o mantenedor pedir.
- Registrar toda mudança em [Unreleased] no CHANGELOG.md. Ler só o topo dele (até a
  primeira versão publicada); arquivos de `changelog/` só se o mantenedor perguntar
  sobre uma versão antiga, e só o arquivo dessa versão.
- Preferir remover a acumular: o que não é usado sai.
- Na dúvida, perguntar. Nunca inventar API.
- Bug que a IA não consegue reproduzir: log primeiro, correção depois. Pedir o
  registro (ou criar um modo de registrar) antes de mexer no código; só chamar de
  causa o que o log sustentar, o resto é hipótese e é dito como hipótese. Vale
  perguntar se outro app tem o mesmo sintoma (pode ser do sistema, não do app).
- Bloqueio de segurança do ambiente (proxy, permissão, leitura de credencial) nunca
  é contornado: o passo vai para o CI ou para o mantenedor.

## Release (regra absoluta)
- Só com confirmação explícita do mantenedor citando a versão
  ("confirmo release v1.2.0"), na conversa.
  "Ok", "beleza" ou silêncio não contam.
- A versão é calculada pelo [Unreleased]: só Fixed/Security → PATCH; Added,
  Changed ou Deprecated → MINOR; quebra de compatibilidade → MAJOR. Subir um número
  zera os seguintes (1.8.0 → 1.8.1 / 1.9.0 / 2.0.0). Número pedido fora da regra:
  explicar o número certo e esperar a confirmação com ele.
- Passos após a confirmação: (1) revisão com contexto limpo: um subagente lê só este
  arquivo e o diff desde o último release e aponta falhas; o mantenedor decide se
  corrige antes; o que não for corrigido vai para `ACHADOS.md`. (2) mover
  [Unreleased] para `## [X.Y.Z] - data`. (3) se o CHANGELOG.md passar de 300 linhas,
  mover as versões anteriores (menos a nova) para `changelog/vA-vB.md`, que nunca
  mais muda, e terminar o CHANGELOG.md com `## [Earlier versions]` e o link para
  `changelog/` (o título impede o link de entrar nas notas da Release). (4) subir a
  versão. (5) commit `chore(release): vX.Y.Z` na main.
- Sem confirmação: nada de bump de versão ou mover [Unreleased]. A versão atual
  (0.1.0) ainda não tem seção no CHANGELOG, então o CI não publica nada.
- A IA nunca cria tag nem Release: o commit `chore(release): vX.Y.Z` na main basta,
  e o CI cria a tag e publica quando vê versão nova com seção no CHANGELOG.
- Toda atualização vai para os artefatos do Actions (build para vistoria) e a IA
  avisa com o link da execução do workflow `CI` **daquele commit** (conferir o nome
  do workflow e o commit; nunca a do "pages build and deployment", que também
  aparece na lista quando `docs/` muda). O mantenedor vistoria e só então pede o
  release público.
- Ferramenta temporária de teste ou diagnóstico (registro de log, botão de teste)
  nunca sai em release pública: antes do commit de release ela é removida por
  inteiro, o que gera nova build e nova vistoria.
- Entre a vistoria e o commit de release, só mudam versão e CHANGELOG; mudou código, nova vistoria.

## Segredos
- Nunca commitar chaves, keystores, senhas ou .env.
- Secrets de assinatura: a IA gera e envia os arquivos direto ao mantenedor, sem
  nunca ler ou exibir o conteúdo. Aqui já existem; não gerar outros.
- Cadastrar secrets no GitHub é sempre tarefa manual do mantenedor.

## Idioma
- README e CHANGELOG: inglês (projeto global).
- Textos visíveis do app sempre nos arquivos de idioma, nunca escritos no código.

## Projeto público
- README com a seção de transparência sobre IA (nunca remover) e, no fim, a de
  apoio e contato com os dados de *Mantenedor*.
- No app: nunca citar doação ou pagamento. Só "Quer apoiar o projeto? Entre no
  repositório do projeto" com link para o repo.
- Páginas legais em `docs/` (privacidade, termos, licenças), publicadas no GitHub
  Pages e linkadas no README e em Sobre → Legal. Sempre abrem no navegador.
  Biblioteca ou serviço novo → `docs/licenses.md` no mesmo commit.
- Coleta nova (SDK, permissão, chamada de rede, cookie) → atualizar a política
  no mesmo commit.
- Nenhuma afirmação sem respaldo: o que README, loja e páginas legais dizem
  precisa ser verdade no código. Na dúvida, não afirmar.

## Decisões mantidas (não propor mudar sem o mantenedor pedir)
- Pacote `com.termux` em vez de `com.nergence.app` (28/11/2026): o bootstrap e os
  repositórios oficiais do Termux só servem para esse pacote. Consequência aceita: não
  convive instalado com o Termux oficial (assinatura diferente).
- `targetSdkVersion=28` herdado do Termux (28/11/2026): exigido para executar
  binários da pasta de dados do app. Por isso não há Play Store; só Releases do GitHub.
- `sharedUserId` herdado do Termux (28/11/2026): plugins oficiais assinados por outra
  chave não instalam junto. Plugins precisariam ser recompilados e assinados aqui.
  Não dá para mudar depois de publicado: decidir antes da primeira Release.
- Só arm64-v8a (28/11/2026): o APK embute um bootstrap por arquitetura, e o universal
  passava de 119 MB. Sem suporte a ARM 32 bits nem x86. `ndk.abiFilters` não convive
  com ABI splits (desligados por padrão).
- `shrinkResources false` e um APK universal único (28/11/2026): herdado do Termux
  (build reproduzível) e necessário para o CI achar exatamente um APK.

## Decisões recusadas (não propor de novo sem o mantenedor pedir)
- Recompilar bootstrap e pacotes com pacote próprio `com.nergence.app` (28/11/2026):
  custo alto (builds de ~3 h por arquitetura e um repo apt só nosso).

## Contexto atual
- Foco: build 1 (v0.1.0-build1, CI verde, assinado, R8) vistoriado em aparelho real em
  28/11/2026: abre, o bootstrap instala e a segunda etapa termina sem erro.
- **Tela Sobre e aviso de atualização: PAUSADOS por ordem do mantenedor (28/11/2026)
  até segunda ordem.** Não implementar nem propor.
- **Integração do Termux:X11: PAUSADA por ordem do mantenedor (28/11/2026) até
  segunda ordem.** Não implementar nem propor.
- Vistoria em aparelho real (28/11/2026): o instalador do Debian (etapa 3) funciona;
  `debian:stable-slim` resolveu para Debian 13 (trixie) aarch64, fastfetch roda dentro.
  O áudio (etapa 4) também funciona: `paplay` dentro do Debian toca no aparelho.
  Nenhuma fase nova está liberada além da correção do que a vistoria apontar.
- Problemas conhecidos: branding "Termux" restante em `termux-shared` (constantes) e em
  outros idiomas. Instalações já feitas com o build 1 ainda mostram a mensagem de
  boas-vindas do Termux (o `.hushlogin` só é criado em instalação nova do bootstrap).
