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

