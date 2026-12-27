#!/usr/bin/env bash
# Cria um repositório de treino com um conflito à espera de ser resolvido.
#
# Como usar (no Git Bash, FORA da pasta aprender-github):
#   bash preparar-conflito.sh
#
# Vai criar a pasta "exercicio-conflito" na pasta onde estás.

set -e

PASTA="exercicio-conflito"

if [ -e "$PASTA" ]; then
  echo "A pasta '$PASTA' já existe. Apaga-a ou muda de pasta e tenta de novo."
  exit 1
fi

if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "Estás dentro de um repositório Git. Sai desta pasta (por exemplo, cd ~/Desktop) e tenta de novo."
  exit 1
fi

mkdir "$PASTA"
cd "$PASTA"
git init -q -b main

# O repositório de treino usa uma identidade própria, para funcionar em qualquer computador.
git config user.name "Aluno de Treino"
git config user.email "treino@exemplo.pt"

cat > ementa.txt <<'EOF'
EMENTA DA CANTINA

Segunda: Arroz de pato
Terça: Bacalhau com natas
Quarta: Massa à bolonhesa
Quinta: Peixe grelhado
Sexta: Pizza
EOF

git add ementa.txt
git commit -q -m "Criar ementa da semana"

# Ramo da Ana: muda a terça-feira
git switch -q -c ana
sed -i 's/^Terça: .*/Terça: Frango assado/' ementa.txt
git commit -q -am "Ana: trocar o prato de terça por frango assado"

# Ramo do Rui: muda a terça-feira (conflito!) e a quinta-feira (sem conflito)
git switch -q main
git switch -q -c rui
sed -i 's/^Terça: .*/Terça: Lasanha/' ementa.txt
sed -i 's/^Quinta: .*/Quinta: Feijoada/' ementa.txt
git commit -q -am "Rui: trocar terça por lasanha e quinta por feijoada"

git switch -q main

echo
echo "Pronto! Criei a pasta '$PASTA' com três ramos: main, ana e rui."
echo "Entra nela com:  cd $PASTA"
echo "Depois segue o enunciado do exercício no README do nível 4."
