# NetBeans Java Projects Helper

Scripts simples para **compilar e executar projetos Java no estilo NetBeans** diretamente pelo terminal.  
A ideia é permitir que você rode, compile e teste rapidamente seus projetos Java criados no NetBeans, sem precisar abrir a IDE para tarefas básicas, mas mantendo a compatibilidade da estrutura de pastas do NetBeans.

---

## Objetivo

* Compilar projetos Java NetBeans rapidamente sem abrir a IDE.
* Executar classes com `main` automaticamente.
* Listar e escolher packages e classes `main` no projeto.
* Tratar erros comuns como diretório incorreto ou falha na compilação.

---

## Instalação

Clone o repositório em um diretório da sua preferência:

```bash
git clone https://github.com/gustavogordoni/netbeans-projects-helper.git
cd netbeans-projects-helper/
````

Dê permissão de execução no script:

```bash
chmod +x build_run.sh
```

---

## Uso básico

### Compilar e executar um projeto

```bash
./build_run.sh
```

O script assume que você está na **raiz do projeto NetBeans**, onde estão `src/` e `build.xml` (mesmo que não use Ant).
Ele irá:

1. Compilar todos os arquivos `.java` de `src/` em `build/classes/`.
2. Detectar todos os **packages** presentes em `src/`.
3. Listar todas as **classes com método `main`**.
4. Permitir que você escolha qual classe executar.
5. Executar a classe selecionada usando `java -cp build/classes ClassePrincipal`.

---

### Estrutura do projeto esperada

Um projeto típico deve ter:

```
TestProject/
 ├── build/               (onde serão geradas as classes compiladas)
 │   └── classes/
 ├── nbproject/           (configuração NetBeans)
 ├── src/
 │   └── newpackagetest/
 │       ├── NewClass.java
 │       └── NewClassPrincipal.java
 ├── build.xml            (opcional, não usado pelo script)
 └── manifest.mf          (opcional)
```

---

### Seleção de packages e classes

Durante a execução, o script vai:

1. Listar os packages encontrados em `src/`.
2. Permitir escolher um package específico ou todos.
3. Listar as classes com `main` dentro do package selecionado.
4. Permitir escolher a classe que deseja executar.

Se houver apenas uma classe `main`, ela será listada automaticamente.

---

## Tratamento de erros

O script verifica:

* Diretório inválido (não contém `src/`).
* Nenhum arquivo `.java` encontrado.
* Nenhum package detectado.
* Nenhuma classe com método `main`.
* Falha na compilação ou execução da classe.

Em cada caso, o script exibirá uma mensagem de erro clara e interromperá a execução.

---

## Alias no shell (opcional)

Para facilitar, você pode adicionar um alias no seu `~/.bashrc` ou `~/.zshrc`:

```bash
alias nbbuild='[diretório-do-script]/build_run.sh'
```

Exemplo, se os scripts estão em `~/Downloads/netbeans-projects-helper/`:

```bash
alias nbbuild='~/Downloads/netbeans-projects-helper/build_run.sh'
```

Então você poderá rodar qualquer projeto a partir da raiz do projeto NetBeans com:

```bash
nbbuild
```

---

## Requisitos

* Java JDK instalado (`javac` e `java` disponíveis no PATH).
* Linux/macOS ou Windows (com Git Bash ou terminal compatível).