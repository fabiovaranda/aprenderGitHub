# Anexo A - GitHub Desktop

O **GitHub Desktop** é uma aplicação com botões e janelas que faz o mesmo que as instruções na linha de comandos. Este anexo não substitui os capítulos: serve para quem prefere uma interface gráfica ou não pode usar o terminal.

> A interface do Desktop muda com frequência. Se um botão tiver outro nome, procura o equivalente na tabela e consulta a [documentação oficial](https://docs.github.com/en/desktop).

## Objetivos

- instalar o GitHub Desktop e ligá-lo à tua conta
- fazer com botões o que já fizeste com comandos: clonar, guardar alterações, enviar e trazer commits
- criar ramos, fazer merge e abrir um pull request sem escrever comandos
- saber o que o Desktop mostra de forma diferente do terminal

## Pré-requisitos

Ter concluído os capítulos [1](1_instalacaoConfiguracao/README.md) e [2](2_repositorioLocal/README.md). 

## Conceitos

### É o mesmo Git

O Desktop usa o Git que já está instalado no teu computador. Um commit feito no Desktop aparece no `git log`, e um commit feito no terminal aparece no Desktop. Podes alternar entre os dois no mesmo repositório.

### Não existe `git add`

No separador **Changes**, cada ficheiro alterado tem uma caixa. Os ficheiros com a caixa marcada entram no próximo commit. É o equivalente à área de preparação (*staging*) do capítulo 2.

### O botão que muda

À direita da barra do repositório fica um botão que muda consoante o estado do ramo:

| Botão | O que significa |
| --- | --- |
| **Fetch origin** | vai ver se há novidades no GitHub |
| **Pull origin** | há commits no GitHub que ainda não tens |
| **Push origin** | tens commits que ainda não estão no GitHub |

### Cuidado com o Copilot

Quem tem acesso ao GitHub Copilot vê no Desktop botões para gerar a mensagem do commit e para resolver conflitos. Neste manual **não os uses**: o objetivo é aprenderes a escrever boas mensagens (capítulo 2) e a ler um conflito (capítulo 4).

O Desktop lembra-se do modo de commit de cada repositório. Se ficar no modo do Copilot, abre o menu ao lado do botão de commit e escolhe **Commit** para voltar ao modo manual.

### Onde funciona

Windows 10 (64 bits) ou mais recente, e macOS 12 ou mais recente. **Não existe versão para Linux.** Quem usa Linux segue os capítulos com o terminal.

## Terminal e Desktop lado a lado

| Terminal | GitHub Desktop |
| --- | --- |
| `git clone` | **File > Clone Repository**, separador **GitHub** ou **URL**, **Choose...** para a pasta, **Clone** |
| `git status` e `git diff` | separador **Changes**: lista os ficheiros e, ao clicares num, mostra o que mudou |
| `git add` e `git commit -m` | marcar as caixas, escrever o **Summary** e clicar em **Commit to** seguido do nome do ramo |
| `git log` | separador **History**: ao clicares num commit vês o que mudou |
| `git restore ficheiro` | selecionar o ficheiro e escolher **Discard Changes** |
| `git push` | **Push origin** |
| `git fetch` | **Fetch origin** |
| `git pull` | **Pull origin** |
| `git switch -c nome` | **Current Branch > New Branch** |
| `git switch nome` | **Current Branch** e escolher o ramo |
| `git push -u origin nome` (ramo novo) | **Publish branch** |
| `git merge nome` | mudar para o ramo que recebe, **Current Branch > Choose a branch to merge into ...** |
| fork | tentar enviar para um repositório onde não tens permissão e escolher **Fork this repository** |
| abrir um pull request | **Preview Pull Request > Create Pull Request** |
| abrir uma issue | **Repository > Create Issue on GitHub** |

## Passo a passo

### 1. Instalar e iniciar sessão

1. Descarrega o instalador em [desktop.github.com](https://desktop.github.com) e instala.
2. Abre a aplicação e as definições. No Mac, **GitHub Desktop > Settings**. No Windows, **File > Options**.
3. No painel **Accounts**, inicia sessão em **GitHub.com** e segue os passos no ecrã.
4. No painel **Git** das mesmas definições, confirma o teu nome e o teu e-mail. São os que aparecem nos teus commits (capítulo 1). Se tiveres mais do que uma conta, por exemplo pessoal e da escola, confirma com que identidade o Desktop faz os commits.

### 2. Clonar um repositório (capítulo 3)

1. **File > Clone Repository**.
2. No separador **GitHub**, escolhe o repositório da lista. Para um repositório de outra pessoa, usa o separador **URL** e cola o endereço.
3. Ao lado de **Local Path**, clica em **Choose...** e escolhe a pasta onde o queres guardar.
4. Clica em **Clone**.

Também podes começar no GitHub: na página do repositório, clica em **Code > Open with GitHub Desktop**.

### 3. Publicar um projeto que já tens (capítulo 3)

1. **File > Add Local Repository**, clica em **Choose...**, escolhe a pasta do projeto e clica em **Add Repository**. Também podes arrastar a pasta para a janela do Desktop.
2. Na barra do repositório, clica em **Publish repository**.
3. Em **Name** escreve o nome do repositório (minúsculas, hífenes, sem acentos). Em **Description** escreve uma frase curta.
4. **Keep this code private** vem marcado. Desmarca-o se queres um repositório público.
5. Em **Organization**, escolhe **None** para publicar na tua conta pessoal.
6. Clica em **Publish Repository**.

### 4. Guardar alterações: o commit (capítulo 2)

1. Edita os ficheiros no teu editor e grava.
2. No separador **Changes**, clica num ficheiro para ver o que mudou. As linhas verdes foram acrescentadas e as vermelhas foram removidas.
3. Deixa marcadas as caixas dos ficheiros que queres no commit e desmarca as dos outros.
4. No campo **Summary**, escreve a mensagem do commit. As regras são as do capítulo 2. O campo **Description** é opcional.
5. Clica em **Commit to** e confirma que o nome é o do ramo certo.
6. Clica em **Push origin** para enviar o commit para o GitHub.

### 5. Ver o histórico (capítulo 2)

Abre o separador **History** e clica num commit. Vês a mensagem, o autor, a hora e as alterações desse commit.

### 6. Enviar e trazer alterações (capítulo 3)

1. Antes de começares a trabalhar, clica em **Fetch origin**.
2. Se o botão passar a **Pull origin**, clica nele para trazeres os commits que estão no GitHub.
3. Depois de fazeres commits, o botão passa a **Push origin**. Clica nele para os enviares.

### 7. Ramos e merge (capítulo 4)

**Criar um ramo**

1. Clica em **Current Branch** e depois em **New Branch**.
2. Escreve o nome do ramo.
3. Em **Create branch based on...**, escolhe o ramo de partida, normalmente `main`.
4. Clica em **Create Branch**.
5. Depois do primeiro commit, clica em **Publish branch** para o ramo aparecer no GitHub.

**Mudar de ramo**

1. Clica em **Current Branch** e escolhe o ramo.
2. Se tiveres alterações por guardar, aparece a janela **Switch Branch**. Escolhe **Leave my changes on** (ficam no ramo onde estavas) ou **Bring my changes to** (vêm contigo). Na dúvida, faz commit antes de mudares.

**Fazer merge**

1. Muda para o ramo que vai receber as alterações, normalmente `main`.
2. Clica em **Current Branch** e depois em **Choose a branch to merge into** seguido do nome do ramo.
3. Escolhe o ramo que queres juntar e clica em **Merge** seguido dos nomes dos dois ramos.
4. Clica em **Push origin**.

### 8. Conflitos (capítulo 4)

Se os dois ramos alteraram as mesmas linhas, o Desktop avisa-te que há conflitos e indica os ficheiros afetados. Ele não resolve por ti, e não deves usar o Copilot nesta fase:

1. Abre o ficheiro em conflito no teu editor.
2. Resolve como no capítulo 4: apaga as marcas `<<<<<<<`, `=======` e `>>>>>>>` e deixa só o texto final.
3. Grava o ficheiro, volta ao Desktop e faz o commit.
4. Clica em **Push origin**.

### 9. Fork e pull request (capítulo 5)

**Fork.** Podes criar o fork no site, como no capítulo 5, e depois clonar o teu fork no Desktop. O Desktop também o faz quando tentas enviar alterações para um repositório onde não tens permissão: aparece uma janela com **Fork this repository**. Em **How are you planning to use this fork?**, escolhe **To contribute to the parent project** e clica em **Continue**.

**Pull request**

1. Cria um ramo, faz commits e clica em **Publish branch**.
2. Com tudo guardado, o separador **Changes** mostra o botão **Preview Pull Request**. Clica nele.
3. Confirma que o ramo em **base:** é aquele onde queres juntar as alterações.
4. Clica em **Create Pull Request**. O GitHub abre no browser e escreves lá o título e a descrição.

**Sincronizar o fork.** No site, na página do teu fork, usa **Sync fork** (capítulo 5). Depois, no Desktop, clica em **Fetch origin** e em **Pull origin**.

**Issues.** No menu, **Repository > Create Issue on GitHub**. O GitHub abre no browser.

## Exercício

Vais repetir o exercício do [capítulo 3](3_github/README.md) só com o Desktop: publicar o projeto `pagina-pessoal` com um README e confirmar que consegues recuperá-lo.

1. Adiciona a pasta `pagina-pessoal` (a do capítulo 2) com **File > Add Local Repository** e publica-a com **Publish repository**, com o nome `pagina-pessoal`.
2. Cria um `README.md` na pasta, com base no [modelo](3_github/exercicio/modelo-readme.md). No Desktop, faz commit (com uma boa mensagem) e clica em **Push origin**.
3. No GitHub, edita o README (muda uma frase) e faz commit lá. No Desktop, clica em **Fetch origin** e depois em **Pull origin**.
4. Clona o repositório para outra pasta, com **File > Clone Repository**, e compara o histórico das duas pastas no separador **History**.

**Como verificar:**

- O repositório aparece na tua página de perfil do GitHub com o README formatado.
- No GitHub, o número de commits é pelo menos 6.
- O separador **History** da pasta clonada mostra os mesmos commits que o da original.
- Na pasta original, o botão da barra do repositório diz **Fetch origin**: não tens nada para enviar nem para trazer.

