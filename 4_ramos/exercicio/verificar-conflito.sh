#!/usr/bin/env bash
# Verifica se resolveste o conflito do exercício do nível 4.
#
# Como usar (no Git Bash, DENTRO da pasta exercicio-conflito, com este ficheiro
# na pasta ao lado, por exemplo no Ambiente de Trabalho):
#   bash ../verificar-conflito.sh

ok=0
falha=0

verifica() {
  if eval "$2"; then
    echo "  ✔ $1"
    ok=$((ok + 1))
  else
    echo "  ✘ $1"
    falha=$((falha + 1))
  fi
}

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1 || [ ! -f ementa.txt ]; then
  echo "Corre este script dentro da pasta exercicio-conflito."
  exit 1
fi

echo "A verificar o teu exercício..."
echo

verifica "Estás no ramo main" '[ "$(git branch --show-current)" = "main" ]'
verifica "O ficheiro já não tem marcas de conflito (<<<<<<<, =======, >>>>>>>)" '! grep -qE "^(<<<<<<<|=======|>>>>>>>)" ementa.txt'
verifica "Não há alterações por gravar (git status limpo)" '[ -z "$(git status --porcelain)" ]'
verifica "O ramo ana foi juntado ao main" 'git merge-base --is-ancestor ana main'
verifica "O ramo rui foi juntado ao main" 'git merge-base --is-ancestor rui main'
verifica "A quinta-feira é a do Rui (Feijoada)" 'grep -q "^Quinta: Feijoada" ementa.txt'
verifica "A terça-feira tem um só prato" '[ "$(grep -c "^Terça:" ementa.txt)" = "1" ]'

echo
if [ "$falha" -eq 0 ]; then
  echo "Parabéns! Resolveste o conflito. ($ok/$((ok + falha)))"
else
  echo "Ainda falta qualquer coisa. ($ok/$((ok + falha))) Relê o passo a passo e tenta de novo."
fi
