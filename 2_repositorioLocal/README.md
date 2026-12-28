# 2 - Repositório local
## Objetivos 

- Navegar entre pastas no terminal
- Criar um repositório Git no computador
- Perceber as três zonas do Git e fazer commits
- Consultar o histórico e ver o que mudou
- Desfazer alterações que ainda não foram gravadas
- Ignorar ficheiros com o `.gitignore`

### Antes de começar
Neste capítulo trabalhas sempre no *Git Bash*. Os comandos de terminal que vais precisar são estes:

| Comando | Para que serve |
| --- | --- |
| `pwd` | Mostra em que pasta estás |
| `ls` | Lista os ficheiros da pasta (`ls -a` mostra também os escondidos) |
| `cd <pasta>` | Entra numa pasta (`cd ..` volta à pasta anterior) |
| `mkdir <pasta>` | Cria uma pasta |
| `cat <ficheiro>` | Mostra o conteúdo de um ficheiro |

Dica: a tecla `Tab` completa os nomes das pastas e ficheiros e a seta para cima repete o último comando.

### As três zonas do Git
Vai ao [Glossário](../GLOSSARIO.md) e lê os conceitos de Repositório, Staging area e Hash.

O Git divide o trabalho em três zonas:

```text
  Pasta de trabalho                Staging area                 Repositório
 (os teus ficheiros)  ──►  (o que vai no próximo commit)   ──► (o histórico)
```

Pensa numa fotografia de grupo:
 - a pasta de trabalho são todas as pessoas que estão na sala
 - a staging area são as pessoas que escolhes para a foto (`git add`)
 - o commit é tirar a foto, que fica guardada no álbum, ou seja, no repositório

A staging area serve para escolheres o que gravas. Assim podes gravar só a correção de um erro e deixar de fora algo que ainda está a meio.

### Criar a pasta do projeto
Abre o *Git Bash* e cria uma pasta no Ambiente de Trabalho:
```bash
cd ~/Desktop
mkdir meuProjeto
cd meuProjeto
pwd
```

O resultado deve ser parecido com: */c/Users/o-teu-nome/Desktop/meuProjeto*

### Criar o repositório
```bash
git init
```

Deves ver:
```text
Initialized empty Git repository in /c/Users/o-teu-nome/Desktop/meuProjeto/.git/
```

O Git criou a pasta escondida `.git`, onde guarda todo o histórico. Podes vê-la com `ls -a`. Nunca apagues esta pasta nem mexas no que está lá dentro.

### Ver o estado do repositório
```bash
git status
```

```text
On branch main

No commits yet

nothing to commit (create/copy files and use "git add" to track)
```

O `git status` é muito usado. Sempre que tiveres dúvidas sobre o ponto em que estás, corre este comando.

### Criar o primeiro ficheiro
No VS Code, cria o ficheiro `index.html` dentro da pasta `meuProjeto`:
```html
<!DOCTYPE html>
<html lang="pt">
<head>
  <meta charset="UTF-8">
  <title>A minha página</title>
</head>
<body>
  <h1>Olá, mundo!</h1>
</body>
</html>
```

Volta ao *Git Bash* e corre `git status`. O ficheiro aparece em *Untracked files*, ou seja, o Git vê o ficheiro mas ainda não o está a acompanhar.

### Preparar o ficheiro (staging)
```bash
git add index.html
git status
```

O ficheiro passa a aparecer em *Changes to be committed*. Está na staging area e entra no próximo commit.

### Fazer o primeiro commit
```bash
git commit -m "Criar página inicial"
```

O resultado deve ser parecido com:
```text
[main (root-commit) 3646f15] Criar página inicial
 1 file changed, 10 insertions(+)
 create mode 100644 index.html
```

O `-m` serve para escreveres a mensagem no próprio comando. Se te esqueceres dele, o Git abre um editor de texto (vê os Erros comuns).

### Mensagens de commit
A mensagem deve dizer o que mudou, de forma curta. Daqui a uns meses vais agradecer, tu e quem trabalhar contigo. 
A frase tem de fazer sentido com a tua mensagem.

| Evita | Prefere |
| --- | --- |
| `alterações` | `Adicionar formulário de contacto` |
| `asdf` | `Corrigir erro no cálculo do IVA` |
| `versão final` | `Mudar a cor do cabeçalho para azul` |
| `corrigi coisas` | `Corrigir link do menu que não funcionava` |


### Ver o histórico
```bash
git log
```

```text
commit 3646f15a24869ba09861529ea1fa7951ba6b7fb4 (HEAD -> main)
Author: O Teu Nome <o.teu.email@exemplo.pt>
Date:   Tue Dec 15 21:32:47 2026 +0000

    Criar página inicial
```

Para ver um commit por linha:
```bash
git log --oneline
```

Se a lista for grande, para sair carrega na tecla `q`

### Alterar o ficheiro e fazer novo commit
No `index.html`, troca `Olá, mundo!` por `Olá, sou o <o teu nome>!` e guarda. Vê o que mudou:
```bash
git diff
```

```text
-  <h1>Olá, mundo!</h1>
+  <h1>Olá, sou o Aluno!</h1>
```

A linha com `-` foi o que saiu e a linha com `+` foi o que entrou. Faz o commit:
```bash
git add index.html
git commit -m "Apresentar o autor na página"
git log --oneline
```

```text
1e6b2cd Apresentar o autor na página
3646f15 Criar página inicial
```

Tens dois commits no histórico e podes voltar a qualquer um deles.

### Desfazer alterações que ainda não gravaste
Para voltares à versão do último commit:
```bash
git restore index.html
```

Atenção: isto apaga as alterações que não gravaste e não as consegues recuperar. Usa primeiro o `git diff` para teres a certeza.

Se fizeste `git add` a um ficheiro por engano, tira-o da staging area sem perder o trabalho:
```bash
git restore --staged index.html
```

### Ignorar ficheiros com o `.gitignore`
Há ficheiros que não devem ir para o repositório: notas pessoais, palavras-passe, ficheiros temporários. Cria o ficheiro `.gitignore` e escreve um ficheiro ou padrão por linha:
```text
notas-privadas.txt
*.log
tmp/
```

Testa:
```bash
echo "lembrete" > notas-privadas.txt
git status
```

Só aparece o `.gitignore`, o `notas-privadas.txt` é ignorado. Faz o commit do `.gitignore`:
```bash
git add .gitignore
git commit -m "Adicionar .gitignore"
```

Atenção: o `.gitignore` só funciona para ficheiros que ainda não estão em nenhum commit. Por isso cria-o logo no início do projeto.

### Ver uma versão antiga
Vê o *hash* do commit com `git log --oneline` e depois:
```bash
git switch --detach 3646f15
```

Os ficheiros ficam como estavam nesse commit. O Git avisa que estás em *detached HEAD*: estás só a ver uma versão antiga, não faças alterações aqui. Para voltares à versão atual:
```bash
git switch main
```

### Verificação 
```bash
git log --oneline
git status
```

Confirma que aparecem os teus commits e que o `git status` devolve `nothing to commit, working tree clean`.


### Erros comuns 
- `fatal: not a git repository`: não estás na pasta do repositório ou não fizeste `git init`. Vê onde estás com `pwd` e entra na pasta certa com `cd`.

- `nothing to commit, working tree clean` quando contavas ter alterações: não guardaste o ficheiro no editor ou já fizeste commit de tudo.

- O commit não tem o ficheiro que alteraste: faltou o `git add` antes do `git commit`.

- `fatal: pathspec 'ficheiro' did not match any files`: o nome do ficheiro está errado ou estás na pasta errada. Confirma com `ls` e usa o `Tab` para completar o nome.

- Abriu-se o editor `vim` ao fazer commit: fizeste `git commit` sem o `-m`. Carrega em `Esc`, escreve `:q!` e carrega em Enter. Depois repete com `git commit -m "mensagem"`.

- `warning: ... LF will be replaced by CRLF`: o Windows e o Git marcam o fim das linhas de forma diferente. É só um aviso, podes ignorar.

- O `git status` mostra ficheiros que não são do teu projeto: fizeste `git init` na pasta errada (por exemplo, no Ambiente de Trabalho). Confirma com `pwd`.

- Um ficheiro que devia ser ignorado continua a aparecer: já estava num commit antes de o pores no `.gitignore`.

### Exercício 
Criar uma página web pessoal e guardar a sua evolução em commits.

1. Abre a página principal do repositório, não uma pasta.
2. Clica em Code → Download ZIP.
3. Extrai o ZIP.
4. Usa a pasta 2_repositorioLocal/exercicio/paginaPessoal para o exercício.
5. Entra na pasta que copiaste, cria o repositório e faz o primeiro commit com os ficheiros que lá estão.
6. Escreve o teu nome e a tua turma no `index.html` e faz o segundo commit.
7. Cria o ficheiro `notas-privadas.txt` com um texto qualquer e um `.gitignore` que o ignore. Confirma com `git status` que as notas não aparecem e faz o terceiro commit, só com o `.gitignore`.
8. Muda uma cor no `estilo.css`, vê a alteração com `git diff` e faz o quarto commit.

No fim, o `git log --oneline` deve mostrar pelo menos 4 commits com mensagens que explicam o que mudou e o `git status` deve devolver `nothing to commit, working tree clean`.