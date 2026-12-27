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

