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


