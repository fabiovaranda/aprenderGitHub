# Nível 3: GitHub
## Objetivos

- criar um repositório no GitHub e ligá-lo ao teu projeto local (`git remote add`)
- enviar os teus commits para o GitHub (`git push`)
- trazer para o teu computador as alterações que estão no GitHub (`git pull`)
- copiar um repositório do GitHub com o histórico completo (`git clone`)
- escrever um `README.md` em Markdown
- decidir o que deve e o que não deve ser público no teu portfólio

## Pré-requisitos 
Ter concluído o exercício do capítulo 2. 

## Conceitos

### Local e remoto

Até agora o teu repositório vive só no teu computador. Um **repositório remoto** é uma cópia do mesmo repositório guardada noutro sítio, neste caso no GitHub. Normalmente chama-se `origin`.

```text
   O teu computador                          GitHub
  ┌────────────────────┐   git push  ──►  ┌────────────────────┐
  │ repositório local  │                  │ repositório remoto │
  │                    │   ◄──  git pull  │      (origin)      │
  └────────────────────┘                  └────────────────────┘
```

- `git push` **envia** os teus commits para o GitHub.
- `git pull` **traz** para o teu computador os commits que lá estão e tu ainda não tens.
- `git clone` **copia** um repositório do GitHub para o teu computador pela primeira vez, já com todo o histórico e já ligado ao `origin`.

### Porquê usar o GitHub

- **Cópia de segurança:** se o computador avariar, o trabalho está a salvo.
- **Acesso a partir de qualquer local:** podes continuar em casa o que começaste na escola.
- **Portfólio:** os teus projetos ficam visíveis para professores e empresas.
- **Colaboração:** é a base do trabalho em equipa.

### Público ou privado

Ao criares um repositório escolhes quem o pode ver:

- **Public**: qualquer pessoa na internet.
- **Private**: só tu e quem convidares.

## Passo a passo

### 1. Criar um repositório no GitHub

1. No GitHub, clica no **+** no canto superior direito e escolhe **New repository**.
2. Em **Repository name** escreve `pagina-pessoal`. Usa letras minúsculas e hífenes, sem espaços nem acentos.
3. Em **Description** escreve uma frase curta sobre o projeto.
4. Escolhe **Public** (ou **Private**, se preferires).
5. **Não** marques *Add a README file*, *Add .gitignore* nem *Choose a license*. Já tens um projeto com histórico no teu computador e o repositório novo tem de estar vazio.
6. Clica em **Create repository**.

O GitHub mostra uma página com instruções. Vais precisar do endereço do repositório, algo como `https://github.com/o-teu-utilizador/pagina-pessoal.git`.

### 2. Ligar o projeto local ao GitHub

No Git Bash, dentro da pasta do projeto:

```bash
git remote add origin https://github.com/o-teu-utilizador/pagina-pessoal.git
git remote -v
```

```text
origin	https://github.com/o-teu-utilizador/pagina-pessoal.git (fetch)
origin	https://github.com/o-teu-utilizador/pagina-pessoal.git (push)
```

Essencialmente, acabaste de informar o Git de que o repositório remoto, a que vou chamar `origin`, está nesse endereço.


### 3. Enviar os commits (PUSH)

```bash
git push -u origin main
```

Na primeira vez, o Windows abre uma janela do browser para iniciares sessão no GitHub e autorizares o Git. Faz o login e autoriza. Esta autorização fica guardada no computador.

> **Computador partilhado?** Se estás num computador da escola, as tuas credenciais ficam guardadas nele. Segue os 4 passos seguintes:

1. Remover credenciais HTTPS
```bash 
printf "protocol=https\nhost=github.com\n" | git credential-manager reject
```
2. Limpar o ssh-agent (se usaste chaves SSH)
```bash 
ssh-add -D
```

3. Remover identidade global (opcional, mas recomendado)
```bash 
git config --global --unset user.name
git config --global --unset user.email
```

4. Fecho da sessão no PC da escola
• Faz logout do browser (GitHub/GitLab/SSO) e limpa a pasta local do projeto se contiver .env, tokens ou ficheiros temporários.
• Confirma se o credential.helper global não ficou apontado para um ficheiro local com credenciais em texto limpo (~/.git-credentials); se existir, apaga-o.

Depois deves ver algo como:

```text
Enumerating objects: 12, done.
Counting objects: 100% (12/12), done.
Writing objects: 100% (12/12), 1.85 KiB | 1.85 MiB/s, done.
Total 12 (delta 2), reused 0 (delta 0), pack-reused 0
To https://github.com/o-teu-utilizador/pagina-pessoal.git
 * [new branch]      main -> main
branch 'main' set up to track 'origin/main'.
```

O `-u` diz ao Git para se lembrar de que o teu `main` está ligado ao `origin/main`. Só precisas dele da primeira vez. Nas seguintes basta `git push`.

### 4. Ver o resultado no GitHub

Atualiza a página do repositório no browser. Consegues ver os teus ficheiros o número de commits, consegues também aceder ao histórico, tal como na instrução `git log`.

### 5. Trazer alterações do GitHub (PULL)

O GitHub também permite editar ficheiros. Vamos simular uma alteração:

1. No GitHub, abre o ficheiro `index.html` e clica no ícone do lápis (**Edit this file**).
2. Muda uma palavra qualquer.
3. Clica em **Commit changes…**, escreve uma mensagem e confirma.

O teu computador não sabe disto. Para trazer a alteração:

```bash
git pull
```

```text
remote: Enumerating objects: 5, done.
remote: Counting objects: 100% (5/5), done.
From https://github.com/o-teu-utilizador/pagina-pessoal
   1e6b2cd..9a3c4f1  main       -> origin/main
Updating 1e6b2cd..9a3c4f1
Fast-forward
 index.html | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
```

Confirma com `git log --oneline`: o commit feito no GitHub já lá está.

> **Importante:** faz `git pull` **antes** de começares a trabalhar e `git push` **depois** de gravares commits. Assim evitas a maior parte dos problemas.

### 6. Clonar um repositório

Para copiar um repositório que já está no GitHub, usa `git clone`. Fá-lo fora de qualquer outra pasta com `.git`:

```bash
cd ~/Desktop
git clone https://github.com/o-teu-utilizador/pagina-pessoal.git copia-pagina
cd copia-pagina
git log --oneline
```

Ficas com uma cópia completa, com o mesmo histórico e já ligada ao `origin`. O último argumento (`copia-pagina`) é o nome da pasta nova. Se o omitires, o Git usa o nome do repositório.

```bash
git status
```

```text
On branch main
Your branch is up to date with 'origin/main'.

nothing to commit, working tree clean
```

### 7. Escrever um README em Markdown

O `README.md` é a primeira coisa que alguém vê quando abre o teu repositório. O GitHub mostra-o formatado. O formato chama-se **Markdown**:

| Escreves | Resultado |
| --- | --- |
| `# Título` | Título grande |
| `## Subtítulo` | Subtítulo |
| `**negrito**` | **negrito** |
| `*itálico*` | *itálico* |
| `- item` | Lista com marcas |
| `1. item` | Lista numerada |
| `` `código` `` | `código` numa linha |
| três acentos graves antes e depois do código, cada um na sua linha | Bloco de código |
| `[texto](https://exemplo.pt)` | Link |
| `![descrição](imagem.png)` | Imagem |

Um bom README de projeto responde a quatro perguntas: **o que é**, **como se usa**, **que tecnologias usa** e **quem o fez**. 

### 8. Cuidado com o que publicas

Um repositório público pode ser lido por qualquer pessoa, incluindo futuros empregadores, e **tudo o que lá entrou fica no histórico**, mesmo que apagues depois.

**Nunca publiques:**

- palavras-passe, chaves de API, tokens ou ficheiros `.env`;
- daduos pessoais teus ou de otras pessoas (moradas, telefones, fotografias de colegas);
- trabalhos de outras pessoas sem autorização.

**Pensa antes de publicar:**

- O teu nome de utilizador é visível. Escolhe um que não te importes de mostrar a uma empresa.
- Se és menor, combina com o teu professor e com o teu encarregado de educação o que fica público. Podes usar repositórios **Private**.
- Usa o `.gitignore` desde o primeiro commit.

## Exercício

Vais publicar o projeto `pagina-pessoal` no GitHub, com um README, e confirmar que consegues recuperá-lo.

1. Cria o repositório `pagina-pessoal` no GitHub (vazio) e liga-o ao teu projeto local.
2. Faz o primeiro `git push -u origin main`.
3. Cria um `README.md` na pasta do projeto, com base no [modelo](exercicio/modelo-readme.md), a descrever a tua página. Faz commit e push.
4. No GitHub, edita o README (muda uma frase) e faz commit lá. De volta ao teu computador, faz `git pull` para trazer a alteração.
5. Clona o repositório para outra pasta, com `git clone`, e confirma que o histórico é o mesmo.
   
**Como verificar:**

- O repositório aparece na tua página de perfil do GitHub com o README formatado.
- No GitHub, o número de commits é pelo menos 6 (os 4 do nível 2, o README e a edição feita no site).
- `git log --oneline` na pasta clonada mostra os mesmos commits que na original.
- `git status` na pasta original diz `Your branch is up to date with 'origin/main'.`