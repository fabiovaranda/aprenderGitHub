# 1 - Instalação e configuração
## Objetivos 

- Compreender o papel base do Git e do GitHub 
- Criar conta no GitHub
- Instalar o Git no computador e integrar com o VS Code

### Compreender o papel base do Git e do GitHub 

No Glossário são apresentados os conceitos de Git e GitHub (vai agora ao [Glossário](../GLOSSARIO.md)). 
Essencialmente, o Git faz o registo, o GitHub guarda-o e partilha-o. Podes usar Git sem GitHub, mas não o contrário.

O Git é útil porque: 
 - podes ver o que mudou entre versões e reverter alterações (podes voltar atrás no tempo)
 - é possível criar ramos (branches) para testar novas funcionalidades ou corrigir um bug e, quando estiver funcional, juntas (merge) ao ramo principal (main)
 - cada pessoa pode ter uma cópia completa do histórico no seu computador, podendo fazer commits mesmo sem acesso à internet e sincronizar mais tarde com o GitHub

### Criar conta no GitHub
1. Entra em [github.com](https://github.com) e cria a tua conta
2. Escolhe um *username* limpo e profissional — este endereço vai acompanhar os teus projetos e pode dar jeito num portefólio ou numa candidatura para a FCT ou para um futuro emprego
3. Valida o endereço de email

### Instalar o Git
1. Descarrega o instalador em [git-scm.com/download/win](https://git-scm.com/download/win) (no Windows).
2. Avança nas opções por defeito do instalador; ficas com o *Git Bash* e o *Git Credential Manager* prontos a usar.

### Testar no terminal
Abre o *Git Bash* e verifica a versão instalada:
```bash
git --version
```

O resultado deve ser parecido com: *git version 2.56.0.windows.2*

### Identificação no Git 
O Git regista o autor em cada commit. Configura o teu nome e o email da conta GitHub:
```bash
git config --global user.name "O Teu Nome"
git config --global user.email "o.teu.email@exemplo.pt"
```
Se preferires não expor o teu email nos commits públicos, podes usar o endereço noreply disponibilizado em Settings → Emails no GitHub.

### Definir `main` como nome do ramo inicial
```bash
git config --global init.defaultBranch main
```

### Confirmar a configuração 
```bash
git config --list
```

Deves ver, entre outras linhas, o teu nome, email e as opções que definiste:
```text
user.name=O Teu Nome
user.email=o.teu.email@exemplo.pt
init.defaultbranch=main
```

Para sair da lista clica na tecla `q`

### Verificação 
```bash
git config --global user.name
git config --global user.email
```

Confirma que devolvem o teu nome e o teu email.

### Erros comuns 
- `git: command not found:` normalmente basta fechar e voltar a abrir o terminal depois da instalação. Confirma se o Git ficou bem instalado.

- *Commits* com outro nome ou email: acontece muito em PCs partilhados ou quando se usou um email diferente do da conta GitHub; resolve-se repetindo os comandos `git config --global`.

- O terminal mostra `(END)` e não deixa escrever: o Git abriu uma lista longa (por exemplo, com `git config --list`). Carrega na tecla `q` para sair.

- Abriu-se um editor estranho (`vim`) e não consegues sair: o Git abre um editor quando precisa de uma mensagem e não lha deste. Carrega em `Esc`, escreve `:q!` e carrega em Enter para sair sem gravar.

- Não consegues instalar o Git no computador da escola: falta de permissões de administrador. Pede ao professor ou ao responsável de informática da escola.

### Exercício 
Instala o [Visual Studio Code](https://code.visualstudio.com) e define-o como editor do Git:

```bash
git config --global core.editor "code --wait"
```

Para confirmares, corre `git config --global core.editor`.