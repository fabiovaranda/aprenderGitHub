# 5 - Colaboração
## Objetivos

- fazer um fork de um repositório e trabalhar na tua cópia
- ligar o teu fork ao repositório original (`upstream`) e mantê-lo atualizado
- abrir um pull request e responder a comentários de revisão
- resolver um conflito num pull request
- usar issues para registar tarefas, erros e ideias
- rever o pull request de um colega com feedback útil
- contribuir para este manual

## Conceitos

### Como se contribui para um projeto que não é teu

Num projeto de outra pessoa ou equipa, não podes enviar alterações diretamente para o repositório original. Em vez disso, segues este fluxo, que é o mesmo que se usa em muitas empresas e projetos abertos:

```text
 Repositório original (upstream)
        │  1. fork (cópia na tua conta, no GitHub)
        ▼
 O teu fork (origin) ──── 2. clone ───► O teu computador
        ▲                                     │
        │      3. push do teu ramo            │ criar ramo, editar, commit
        └─────────────────────────────────────┘
        │
        │  4. pull request: "por favor, juntem isto ao original"
        ▼
 Revisão e conversa  ──►  5. merge pelo responsável do projeto
```

Dois nomes de remotos vão aparecer:

| Nome | É... |
| --- | --- |
| `origin` | o **teu fork**, onde podes fazer push |
| `upstream` | o repositório **original**, onde só consegues ler |

> Se fores colaborador do repositório (porque o responsável te convidou), não precisas de fork: crias ramos diretamente no repositório e abres o PR a partir deles. 

## Passo a passo

### 1. Fork

1. Abre a página do repositório `[aprenderGitHub-colaboracao](https://github.com/fabiovaranda/aprenderGitHub-colaboracao)` no GitHub.
2. Clica em **Fork**, no canto superior direito.
3. Mantém as opções por defeito e clica em **Create fork**.

Ficas na tua cópia: o endereço agora é `github.com/o-teu-utilizador/aprenderGitHub-colaboracao`, e por baixo do nome diz *forked from …*.

### 2. Clonar o teu fork

Clona o **teu** fork (não o original):

```bash
cd ~/Desktop
git clone https://github.com/o-teu-utilizador/aprenderGitHub-colaboracao.git
cd aprenderGitHub-colaboracao
```
### 3. Ligar ao repositório original

```bash
git remote add upstream https://github.com/fabiovaranda/aprenderGitHub-colaboracao.git
git remote -v
```

```text
origin	https://github.com/o-teu-utilizador/aprenderGitHub-colaboracao.git (fetch)
origin	https://github.com/o-teu-utilizador/aprenderGitHub-colaboracao.git (push)
upstream	https://github.com/fabiovaranda/aprenderGitHub-colaboracao.git (fetch)
upstream	https://github.com/fabiovaranda/aprenderGitHub-colaboracao.git (push)
```

### 4. Criar um ramo para a tua alteração

Nunca trabalhes diretamente no `main` do teu fork. Cria um ramo com um nome que descreva o que vais fazer:

```bash
git switch -c adicionar-o-meu-nome
```

### 5. Fazer a alteração e o commit

Abre `alunos.md`, acrescenta o teu nome, turma e ano letivo no fim da lista e grava:

```text
- O Teu Nome, turma, ano letivo
```

```bash
git add alunos.md
git commit -m "Adicionar os meus dados à lista de participantes"
```

### 6. Enviar o ramo para o teu fork

```bash
git push -u origin adicionar-o-meu-nome
```

### 7. Abrir o pull request

1. Vai à página do **teu fork** no GitHub. Aparece uma faixa amarela com **Compare & pull request**. Clica nela.
2. Confirma o destino: o **base repository** deve ser o original (`fabiovaranda/aprenderGitHub-colaboracao`), com o **base** `main`. A origem (**head**) é o teu ramo.
3. Escreve um **título** curto e uma **descrição**: o que mudaste e porquê. 
4. Clica em **Create pull request**.

Pronto: o pull request está aberto e os colegas e o professor podem vê-lo.

### 8. Rever o pull request de um colega

Rever é ler o trabalho de outra pessoa e ajudar a melhorá-lo. É metade do que se faz numa equipa.

1. Abre um pull request de um colega e clica no separador **Files changed**.
2. Passa o rato por cima de uma linha e clica no **+** azul para deixar um comentário nessa linha.
3. Quando terminares, clica em **Review changes** e escolhe:
   - **Comment**: só comentários, sem decisão;
   - **Approve**: está bom para entrar;
   - **Request changes**: é preciso mudar algo antes.

**Como dar bom feedback:**

- Sê **concreto**: diz que linha e porquê.
- Começa pelo que está bem.
- Faz **perguntas** em vez de ordens: "Podemos usar o mesmo formato que os outros alunos?"
- Critica o **código**, não a pessoa.

**Como receber feedback:** agradece, responde, e se concordares faz a correção no **mesmo ramo**, com um novo commit e `git push`. O pull request atualiza-se sozinho.

### 9. Resolver um conflito no pull request

Quando várias pessoas acrescentam uma linha no fim do mesmo ficheiro, o Git não sabe a ordem e dá conflito. No pull request podes ver:

```text
This branch has conflicts that must be resolved
```

Para resolver, atualiza o teu ramo com o que entretanto entrou no original:

```bash
git switch main
git fetch upstream
git merge upstream/main
git switch adicionar-o-meu-nome
git merge main
```

```text
Auto-merging alunos.md
CONFLICT (content): Merge conflict in alunos.md
Automatic merge failed; fix conflicts and then commit the result.
```

Resolve o conflito como aprendeste no capítulo 4: abre o ficheiro, **mantém as duas linhas** (a tua e a dos colegas), apaga as marcas `<<<<<<<`, `=======` e `>>>>>>>`, depois:

```bash
git add alunos.md
git commit -m "Resolver conflito com as alterações do main"
git push
```

O pull request atualiza-se e o aviso desaparece.

### 10. Depois do merge: sincronizar o fork

Quando o teu pull request for aceite, o original tem as tuas alterações mas o teu fork não. Atualiza-o:

**No GitHub:** na página do teu fork, clica em **Sync fork** e depois em **Update branch**.

**No terminal:**

```bash
git switch main
git fetch upstream
git merge upstream/main
git push origin main
```

```text
From https://github.com/fabiovaranda/aprenderGitHub-colaboracao
 * [new branch]      main       -> upstream/main
Updating 2c1bf7f..b7d4bb6
Fast-forward
 alunos.md | 1 +
 1 file changed, 1 insertion(+)
```

Apaga o ramo que já cumpriu a sua função:

```bash
git branch -d adicionar-o-meu-nome
git push origin --delete adicionar-o-meu-nome
```

> **Hábito a criar:** antes de começares qualquer alteração nova, sincroniza o fork e cria o ramo a partir de um `main` atualizado.

### 11. Usar issues

Uma **issue** é uma conversa à volta de um problema ou ideia. Para criar uma:

1. No separador **Issues** do repositório, clica em **New issue**.
2. Escreve um título claro (por exemplo, "O capítulo 2 diz `git add` mas devia dizer `git commit`") e explica o problema: onde está, o que esperavas, o que aconteceu.
3. Clica em **Submit new issue**.

Para ligar um pull request a uma issue, escreve na descrição do PR `Closes #12` (com o número da issue). Quando o PR for aceite, a issue fecha-se sozinha.

## Exercício

No repositório de treino.** Segue os passos 1 a 7 com o `aprenderGitHub-colaboracao`: fork, clone, ramo, acrescenta os teus dados, push e pull request. Depois revê o pull request de **dois** colegas (passo 8). Se aparecer um conflito, resolve-o (passo 9).

**Como verificar:**

- os teus dados estão em `alunos.md` do repositório original, e deixaste pelo menos 2 revisões em pull requests de colegas.
