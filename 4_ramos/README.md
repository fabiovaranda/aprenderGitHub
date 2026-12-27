# 4 - Ramos / Branch
## Objetivos

- [ ] explicar o que é um ramo e porque se trabalha em ramos e não diretamente no `main`
- [ ] criar um ramo e mudar entre ramos (`git branch`, `git switch`)
- [ ] juntar o trabalho de um ramo noutro (`git merge`)
- [ ] ler as marcas de um conflito
- [ ] ver o histórico de ramos desenhado (`git log --graph`)
- [ ] enviar um ramo para o GitHub

## Requisitos
Vais usar o teu projeto `pagina-pessoal`, com o histórico dos níveis anteriores e já ligado ao GitHub.

## Conceitos

### O que é um ramo

Um **ramo** (*branch*) é uma linha de trabalho paralela. Permite-te experimentar uma ideia, corrigir um erro ou desenvolver uma funcionalidade nova **sem mexer** na versão estável do projeto. Se a experiência correr bem, juntas o ramo ao principal. Se correr mal, deitas o ramo fora e nada se perdeu.

```text
              rodape (o teu desvio)
                ┌──●──●
                │      \
 main:  ●──●──●──┴───────●──●
```

Cada `●` é um commit. O ramo `main` é, por convenção, a versão estável do projeto.

### Porque se trabalha em ramos

- O `main` fica sempre a funcionar.
- Cada pessoa trabalha na sua tarefa sem atrapalhar as outras.
- Podes ter várias ideias em paralelo.

### Os dois tipos de merge

Quando juntas um ramo com `git merge`, acontece uma de duas coisas:

1. **Fast-forward.** O `main` não mudou desde que criaste o ramo. O Git limita-se a "avançar" o `main` até onde o ramo chegou. Não há commit novo.
2. **Merge commit.** O `main` e o ramo avançaram ambos. O Git cria um commit novo que junta os dois caminhos.

E há um terceiro caso, o **conflito**: os dois mexeram nas mesmas linhas e o Git não sabe qual escolher. Aí tens de decidir tu.

## Passo a passo

### 1. Ver em que ramo estás

```bash
git branch
```

```text
* main
```

O `*` marca o ramo em que estás.

### 2. Criar um ramo e mudar para ele

```bash
git switch -c rodape
git branch
```

```text
Switched to a new branch 'rodape'
  main
* rodape
```

O `-c` quer dizer *create*: cria e muda de uma vez. Para mudar para um ramo que já existe, usa `git switch nome`.

### 3. Trabalhar no ramo

Acrescenta um rodapé ao `index.html`, antes do `</body>`:

```html
  <footer>Desenvolvido nas melhores aulas de Programação</footer>
```

```bash
git commit -am "Adicionar rodapé"
git log --oneline --graph --all
```

```text
* 32fa9ed Adicionar rodapé
* 27e8419 Adicionar README
* 890d0bd Criar página inicial
```

O `-a` do `git commit -am` inclui todos os ficheiros que o Git já conhecia e que foram alterados (poupa o `git add`). Não funciona para ficheiros novos.

Agora volta ao `main` e abre o `index.html`:

```bash
git switch main
```

O rodapé **desapareceu**. Está guardado no ramo `rodape`. Volta a `git switch rodape` e ele reaparece. Os ficheiros na tua pasta mudam conforme o ramo em que estás.

### 4. Juntar o ramo 

Estando no `main`, junta o ramo:

```bash
git switch main
git merge rodape
```

```text
Updating 27e8419..32fa9ed
Fast-forward
 index.html | 1 +
 1 file changed, 1 insertion(+)
```

O `main` tem agora o rodapé. Como o ramo já cumpriu a sua função, apaga-o:

```bash
git branch -d rodape
```

```text
Deleted branch rodape (was 32fa9ed).
```

Apagar o ramo não apaga os commits: eles já estão no `main`.

### 5. Juntar dois ramos

Cria um ramo `menu`, com uma alteração:

```bash
git switch -c menu
```

Acrescenta, a seguir ao `<body>`, a linha `<nav>Início</nav>`, e grava:

```bash
git commit -am "Adicionar menu"
```

Volta ao `main`:

```bash
git switch main
```

Faz uma alteração **diferente**, noutro ficheiro: acrescenta uma linha no fim do `README.md`, por exemplo `Autor: O Teu Nome`, e grava:

```bash
git commit -am "Indicar autor no README"
```

Agora o `main` e o `menu` têm cada um o seu commit novo. Junta-os:

```bash
git merge menu
```

O Git vai abrir um editor para a mensagem do merge, já preenchida (`Merge branch 'menu'`). Grava e fecha o editor. Depois:

```text
Merge made by the 'ort' strategy.
 index.html | 1 +
 1 file changed, 1 insertion(+)
```

Vê o histórico desenhado:

```bash
git log --oneline --graph
```

```text
*   52cbd31 Merge branch 'menu'
|\  
| * f39cd86 Adicionar menu
* | af50a07 Indicar autor no README
|/  
* 32fa9ed Adicionar rodapé
* 27e8419 Adicionar README
* 890d0bd Criar página inicial
```

Vês o caminho a abrir-se e a fechar? O commit de topo, de merge, junta os dois. Limpa o ramo: `git branch -d menu`.

### 6. Provocar e resolver um conflito

Um conflito acontece quando dois ramos mudam **as mesmas linhas**. Vamos fazê-lo de propósito, com o título da página.

```bash
git switch -c titulo-a
```

Muda a linha `<title>…</title>` do `index.html` para `<title>Versão A</title>` e grava:

```bash
git commit -am "Título A"
git switch main
git switch -c titulo-b
```

Agora, no ramo `titulo-b`, muda a **mesma linha** para `<title>Versão B</title>` e grava:

```bash
git commit -am "Título B"
git switch main
git merge titulo-a
git merge titulo-b
```

O primeiro merge corre bem (fast-forward). O segundo falha:

```text
Auto-merging index.html
CONFLICT (content): Merge conflict in index.html
Automatic merge failed; fix conflicts and then commit the result.
```

**Não é um erro. O Git está só a pedir-te ajuda.** Faz `git status`:

```text
You have unmerged paths.
  (fix conflicts and run "git commit")
  (use "git merge --abort" to abort the merge)

Unmerged paths:
  (use "git add <file>..." to mark resolution)
	both modified:   index.html
```

Abre o `index.html`. O Git escreveu lá as duas versões:

```html
<head>
  <meta charset="UTF-8">
<<<<<<< HEAD
  <title>Versão A</title>
=======
  <title>Versão B</title>
>>>>>>> titulo-b
</head>
```

Lê assim:

| Marca | Significado |
| --- | --- |
| `<<<<<<< HEAD` | Início do conflito. A seguir vem a versão do ramo em que estás (`main`) |
| `=======` | Separador entre as duas versões |
| `>>>>>>> titulo-b` | Fim do conflito. Antes vem a versão do ramo que estás a juntar |

Para resolver:

1. Decide o que fica: a versão A, a B, as duas ou um texto novo.
2. Edita o ficheiro de modo a ficar **só** com o resultado final, **apagando as três marcas**.
3. Grava o ficheiro, depois:

```bash
git add index.html
git commit -m "Juntar os títulos A e B"
```

O VS Code ajuda: por cima de cada conflito mostra os botões **Accept Current Change**, **Accept Incoming Change**, **Accept Both Changes**. Podes usá-los, mas confirma sempre o resultado.

**Mudaste de ideias?** Em qualquer altura antes do `git commit`, `git merge --abort` desfaz o merge e volta ao estado anterior. 

### 7. Enviar um ramo para o GitHub

Os ramos também existem no GitHub:

```bash
git switch -c contacto
```

Faz uma alteração, grava um commit e envia:

```bash
git push -u origin contacto
```

```text
 * [new branch]      contacto -> contacto
branch 'contacto' set up to track 'origin/contacto'.
```

Na página do repositório, o GitHub mostra uma faixa amarela a oferecer **Compare & pull request**. 

### 8. Boas práticas

- Dá aos ramos nomes que digam o que fazem: `adicionar-menu`, `corrigir-formulario`. Minúsculas, hífenes, sem espaços nem acentos.
- Mantém os ramos **pequenos e curtos**: uma tarefa por ramo.
- Antes de criares um ramo, faz `git pull` no `main` para partires da versão mais recente.
- Apaga os ramos depois de os juntares.
- Faz `git branch` ou `git status` antes de começares a trabalhar: confirma sempre em que ramo estás.

## Exercício

Resolve um conflito num cenário preparado.

1. Copia os dois ficheiros da pasta [`exercicio`](exercicio), `preparar-conflito.sh` e `verificar-conflito.sh`, para o teu Ambiente de Trabalho (fora de qualquer repositório).

2. No Git Bash, a partir do Ambiente de Trabalho, corre:
   ```bash
   cd ~/Desktop
   bash preparar-conflito.sh
   cd exercicio-conflito
   ```
   Foi criada uma ementa da cantina com três ramos: `main`, `ana` e `rui`. A Ana e o Rui mudaram ambos o prato de terça-feira, e o Rui mudou também a quinta-feira.

3. Vê o estado: `git branch` e `git log --oneline --graph --all`.
4. No `main`, junta o ramo `ana` com `git merge ana`.

5. Junta agora o ramo `rui` com `git merge rui`. Vai dar conflito.

6. Resolve-o: a terça-feira fica com **o prato da Ana (Frango assado)** e a quinta-feira com **o prato do Rui (Feijoada)**. Não deixes nenhuma marca de conflito no ficheiro.

7. Faz `git add` e `git commit`.

8. Apaga os ramos `ana` e `rui`.

9. Confirma com o verificador, ainda dentro da pasta `exercicio-conflito`:
   ```bash
   bash ../verificar-conflito.sh
   ```

**Como verificar:**

- O verificador mostra `Parabéns! Resolveste o conflito. (7/7)`.

- `git log --oneline --graph` mostra o caminho a abrir e a fechar, e um commit de merge no topo.

- `cat ementa.txt` mostra uma só linha de terça-feira (`Terça: Frango assado`) e `Quinta: Feijoada`.

<details>
<summary>Preciso de uma pista</summary>

Depois de `git merge rui`, o `ementa.txt` tem esta forma:

```text
Segunda: Arroz de pato
<<<<<<< HEAD
Terça: Frango assado
=======
Terça: Lasanha
>>>>>>> rui
Quarta: Massa à bolonhesa
Quinta: Feijoada
```

Repara que a quinta-feira (que só o Rui mudou) o Git já juntou sozinho. Só a terça-feira precisa da tua decisão. Apaga as três marcas e a linha `Terça: Lasanha`, e fica com `Terça: Frango assado`.

</details>