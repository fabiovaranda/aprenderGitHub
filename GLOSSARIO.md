# Glossário
Os conceitos abaixo encontram-se pela ordem em que vão sendo apresentados ao longo desta formação. 

**Git** é um sistema (programa) de controlo de versões que regista as alterações feitas a ficheiros ao longo do tempo, permitindo guardar "fotografias" do projeto, voltar atrás se algo correr mal e trabalhar em paralelo em diferentes funcionalidades sem estragar o código principal.

**GitHub** é uma plataforma na nuvem onde podes alojar repositórios Git remotos, partilhar código e colaborar com outras pessoas. 

**Branch** é um ponteiro para um commit que representa uma linha de desenvolvimento independente dentro do mesmo repositório. Na prática, permite criar um espaço isolado para desenvolver uma funcionalidade ou corrigir um erro sem mexer no ramo principal, mantendo o código estável enquanto se experimenta.

**Main** é o nome padrão do ramo (*branch*) principal de um repositório Git. É onde fica a versão oficial e estável do projeto, servindo de base para criar outros ramos de trabalho e para onde as alterações finalizadas acabam por convergir.

**Merge** é a operação que integra as alterações de um ramo noutro. O Git combina os históricos dos ramos envolvidos e normalmente cria um novo commit de merge. 

**Commit** é um ponto de registo ("fotografia") do estado dos ficheiros no repositório local num determinado momento. Tem uma mensagem descritiva, autor e data. Cada *commit* fica ligado aos *commits* anteriores, formando o histórico do projeto e permitindo consultar mudanças ou recuar caso surja um problema.

### Como funcionam juntos os 4 conceitos anteriores
* Criam um *branch* a partir do `main` para trabalhar numa tarefa.
* Fazem vários *commits* pequenos e claros à medida que avançam.
* Fazem *merge* desse *branch* no ramo principal quando a tarefa está pronta e testada.

**Bash** é um interpretador de comandos que permite interagir com o computador através de texto no terminal — por exemplo, para navegar entre pastas, gerir ficheiros e executar comandos do Git. No Windows, vem incluído com a instalação do Git através do **Git Bash**, permitindo usar os mesmos comandos habituais do Linux.

**Git Credential Manager** é uma ferramenta que gere e guarda de forma segura as tuas credenciais de autenticação quando o Git comunica com plataformas remotas como o GitHub, GitLab ou Azure DevOps.

**Repositório** é a pasta de um projeto acompanhada pelo Git. Além dos teus ficheiros, tem uma pasta escondida `.git` onde fica guardado todo o histórico de *commits*. Pode existir só no teu computador (repositório local) ou também no GitHub (repositório remoto).

**Staging area** é a zona intermédia onde colocas, com `git add`, as alterações que queres incluir no próximo *commit*. Permite escolher o que gravar, em vez de gravar tudo o que mudou.

**Hash** é o identificador único de cada *commit*, uma sequência de letras e números (por exemplo `3646f15`). Usa-se para indicar ao Git um *commit* específico.

**.gitignore** é um ficheiro onde indicas que ficheiros ou pastas o Git deve ignorar, como notas pessoais, palavras-passe ou ficheiros temporários.

**Markdown** é uma linguagem simples para formatar texto (títulos, listas, negrito, links) usada nos ficheiros `.md`. 

**.env** é um ficheiro de texto simples usado para guardar variáveis de ambiente de um projeto, normalmente configurações sensíveis (chaves de API, passwords de base de dados, tokens, ...). Nunca deve ser publicado.

**Fork:** é uma cópia de um repositório para a tua conta do GitHub. Podes fazer nela o que quiseres.

**Pull request (PR):** é um pedido a dizer "fiz estas alterações, queres juntá-las?". É também o sítio onde os colegas revêem e comentam o trabalho antes de ele ser integrado.

**Issue:** é o registo de uma tarefa, de um erro ou de uma ideia associado a um repositório, usado para o discutir e acompanhar.

**Área de trabalho (working tree)** são os ficheiros do projeto tal como estão na pasta, incluindo as alterações que ainda não gravaste. Quando não há nada por gravar, o git status indica working tree clean.

**Diff** é a comparação, linha a linha, entre duas versões de um ficheiro. O comando git diff mostra as alterações que ainda não estão na staging area.

**HEAD** indica o commit em que estás neste momento. Normalmente aponta para o último commit do ramo atual. Quando consultas um commit antigo, o Git avisa que estás em detached HEAD: podes ver essa versão, mas não deves fazer alterações.

**Origin** é o nome que o Git dá, por norma, ao repositório remoto a que o teu repositório local está ligado. O origin/main é o ramo main desse repositório remoto.

**Clone** copia um repositório do GitHub para o teu computador, com todo o histórico, e deixa-o ligado ao origin (git clone).

**Push** envia os teus commits para o repositório remoto (git push).

**Pull** traz para o teu repositório local os commits que estão no repositório remoto e que ainda não tens (git pull). 

**Fetch** vai buscar ao repositório remoto os commits novos, sem os juntar ao teu trabalho (git fetch).

**README** é o ficheiro de apresentação de um projeto, escrito em Markdown. O GitHub mostra-o na página principal do repositório e deve indicar o que o projeto é, como se usa, que tecnologias utiliza e quem o fez.

**Fast-forward** é o tipo de merge mais simples. O main não mudou desde que criaste o ramo, por isso o Git limita-se a avançar o main até onde o ramo chegou. Não cria nenhum commit novo.

**Merge commit** é o commit criado quando o main e o ramo avançaram ambos. Junta os dois caminhos do histórico.

**Upstream** é o nome habitual do repositório original de que fizeste fork, onde normalmente só tens permissão de leitura. Não se confunde com o origin, que é o teu fork.
