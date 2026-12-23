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
