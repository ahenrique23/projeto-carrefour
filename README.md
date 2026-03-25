# 🚀 API Automation Challenge - ServeRest (Robot Framework)

Este projeto apresenta uma automação robusta para o CRUD de usuários da API ServeRest. A arquitetura foi desenhada seguindo os princípios de **Responsabilidade Única (SOLID)** e **DRY (Don't Repeat Yourself)**, utilizando múltiplos arquivos de recursos para facilitar a manutenção e escalabilidade.

---

## � Índice

- [Estrutura do Projeto](#-estrutura-do-projeto)
- [Pré-requisitos](#-pré-requisitos)
- [Configuração do Ambiente](#-guia-de-configuração-do-ambiente-windows)
- [Instalação](#-instalação-das-dependências)
- [Como Executar os Testes](#-como-executar-os-testes)
- [Relatórios de Execução](#-relatórios-de-execução)
- [Cobertura do Projeto](#-cobertura-do-desafio)
- [CI/CD - GitHub Actions](#-cicd---github-actions)
- [Troubleshooting](#-troubleshooting)

---

## 📂 Estrutura do Projeto

This project is organized following the Single Responsibility Principle (SOLID) and DRY (Don't Repeat Yourself) principles:

```
projeto_carrefour/
├── .github/
│   └── workflows/
│       └── ci.yml                    # Workflow GitHub Actions para CI/CD
├── resources/
│   ├── base/
│   │   ├── config.py                 # Configurações globais e URL Base
│   │   ├── session_helper.resource   # Gerenciamento de sessões HTTP
│   │   └── data_helper.resource      # Geração de dados com Faker
│   ├── services/
│   │   ├── post_user.resource        # Criar usuário (POST)
│   │   ├── login_user.resource       # Autenticação e geração de Token
│   │   ├── get_user.resource         # Listar usuarios e buscar por ID
│   │   ├── put_user.resource         # Atualizar dados do usuário
│   │   └── delete_user.resource      # Deletar usuário
├── tests/
│   └── fluxo_desafio.robot           # Caso de teste - Orquestração CRUD completo
├── results/                          # Pasta gerada automaticamente com relatórios
│   ├── log.html                      # Detalhamento técnico de cada step
│   ├── report.html                   # Resumo visual dos testes
│   └── output.xml                    # Arquivo XML para integração com ferramentas
├── .gitignore                        # Arquivos ignorados pelo Git
├── requirements.txt                  # Dependências do projeto
└── README.md                         # Este arquivo
```

### Descrição dos Diretórios

| Diretório | Descrição |
|-----------|-----------|
| `.github/workflows/` | Configurações de automação (CI/CD com GitHub Actions) |
| `resources/base/` | Helpers e configurações reutilizáveis |
| `resources/services/` | Keywords específicos para cada endpoint da API |
| `tests/` | Casos de teste (Test Cases) |
| `results/` | Relatórios automaticamente gerados após execução |

---

## 📋 Pré-requisitos

Antes de começar, verifique se você tem os seguintes requisitos:

- **SO:** Windows 10 ou superior / macOS / Linux
- **Git:** [Instalar Git](https://git-scm.com/downloads)
- **Python:** Versão 3.9+ (recomendado 3.11+)
- **VS Code:** [Instalar VS Code](https://code.visualstudio.com/) (opcional, mas recomendado)

---

## 🛠️ Guia de Configuração do Ambiente (Windows)

### Passo 1: Instalar Python

1. Acesse [python.org](https://www.python.org/downloads/) e baixe Python 3.11 ou superior
2. Execute o instalador
3. **IMPORTANTE:** Marque a caixa **"Add Python to PATH"** durante a instalação
4. Clique em "Install Now"

### Passo 2: Validar Instalação do Python

Abra o **PowerShell** ou **CMD** (como Administrador) e execute:

```powershell
python --version
pip --version
```

Você deve ver algo como:
```
Python 3.11.x
pip 23.x.x
```

### Passo 3: Clonar o Repositório

```powershell
cd C:\Users\<seu_usuario>\Documents
git clone https://github.com/ahenrique23/projeto-carrefour.git
cd projeto_carrefour
```

### Passo 4: Criar Ambiente Virtual (venv)

A melhor prática é usar um ambiente virtual para isolar as dependências do projeto:

```powershell
# Criar o ambiente virtual
python -m venv venv

# Ativar o ambiente virtual
.\venv\Scripts\Activate.ps1
```

**Nota:** Após ativar, você verá `(venv)` antes do seu prompt no PowerShell.

Se receber um erro de permissão, execute este comando uma única vez:

```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

---

## 📦 Instalação das Dependências

Com o ambiente virtual ativado, instale todas as dependências do projeto:

```powershell
pip install -r requirements.txt
```

### Dependências do Projeto

O `requirements.txt` contém:

| Pacote | Versão | Descrição |
|--------|--------|-----------|
| `robotframework` | Latest | Framework base para testes de automação |
| `robotframework-requests` | Latest | Biblioteca para requisições HTTP |
| `robotframework-faker` | Latest | Geração de dados randômicos (nomes, emails, etc) |
| `robotframework-jsonlibrary` | Latest | Manipulação de JSON em testes |

### Passo 5: Configurar VS Code (Opcional, mas Recomendado)

Para melhor experiência no desenvolvimento:

1. Abra VS Code
2. Vá até **Extensions** (Ctrl+Shift+X)
3. Instale as seguintes extensões:
   - **RobotCode** - Robot Framework Support (d-biehl.robotcode) - **Principal**
   - **Python** - Microsoft
   - **Pylance** - Microsoft
   - **Rainbow End** - tumit.rainbow-end (ajuda a visualizar END em estruturas)

4. Ao abrir um arquivo `.robot`, RobotCode lhe oferecerá suporte de:
   - Intellisense (autocompletar keywords)
   - Go to Definition (Ctrl+Click para ir ao método/classe)
   - Debugging
   - Formatting automático

---

## 🏃 Como Executar os Testes

### Executar Todos os Testes

Certifique-se de que o ambiente virtual está ativado `(venv)` e execute:

```powershell
python -m robot -d results tests/
```

### Executar Teste Específico

```powershell
python -m robot -d results tests/fluxo_desafio.robot
```

### Executar com Mais Detalhes

```powershell
python -m robot -d results --loglevel DEBUG tests/
```

### Saída Esperada

Se tudo está correto, você verá:

```
==============================================================================
Tests
==============================================================================
Tests.Fluxo Desafio
==============================================================================
Executar CRUD Completo Carrefour :: Arquitetura com... | PASS |
==============================================================================
Tests.Fluxo Desafio                                    | PASS |
1 test, 1 passed, 0 failed
==============================================================================
```

---

## 📊 Relatórios de Execução

Após a execução, três arquivos são gerados na pasta `/results`:

### 1. **log.html** - Relatório Detalhado
- Detalhamento técnico de cada step
- Valores de variáveis em tempo de execução
- Screenshots (se configurado)
- Mostra exatamente onde e por que um teste falhou

**Como acessar:**
```powershell
# Windows
start results/log.html

# macOS
open results/log.html

# Linux
xdg-open results/log.html
```

### 2. **report.html** - Resumo Visual
- Gráficos de sucesso/falha
- Tempo de execução de cada teste
- Visão geral do status

### 3. **output.xml** - Dados Estruturados
- Arquivo em XML com todos os dados
- Útil para integração com outras ferramentas
- Usado pelo GitHub Actions para gerar artefatos

---

## 🧪 Cobertura do Desafio

O projeto valida automaticamente os seguintes cenários da API ServeRest:

### ✅ Teste Completo: CRUD de Usuários

- **[x]** **POST /usuarios:** Cadastro com dados randômicos usando Faker (nome, email, senha)
- **[x]** **POST /login:** Autenticação com email/senha e retrieval do token
- **[x]** **GET /usuarios:** Listagem geral de todos os usuários
- **[x]** **GET /usuarios/{id}:** Busca de usuário específico por ID
- **[x]** **PUT /usuarios/{id}:** Alteração de dados do usuário
- **[x]** **DELETE /usuarios/{id}:** Exclusão de usuário com validação de sucesso

### Cenários Cobertos

```robot
*** Test Cases ***
Executar CRUD Completo Carrefour
    # 1. Gera dados aleatórios
    ${DADOS} = Gerar Massa de Dados Usuario
    
    # 2. Cria novo usuário (POST)
    ${ID} = Criar Novo Usuario    ${DADOS}
    
    # 3. Faz login (Obtém token de autenticação)
    ${TOKEN} = Fazer Login    ${DADOS['email']}    ${DADOS['password']}
    
    # 4. Lista todos os usuários (GET)
    Listar Todos Os Usuarios    ${HEADERS}
    
    # 5. Busca usuário específico (GET by ID)
    Buscar Usuario Por ID    ${ID}    ${HEADERS}
    
    # 6. Atualiza usuário (PUT)
    Alterar Usuario Por ID    ${ID}    ${DADOS['email']}    ${HEADERS}
    
    # 7. Deleta usuário (DELETE)
    Excluir Usuario    ${ID}    ${HEADERS}
```

---

## ☁️ CI/CD - GitHub Actions

O projeto está automatizado com **GitHub Actions** para executar testes a cada **Pull Request**.

### Como Funciona

1. **Trigger:** Um nueva pull request é aberta
2. **Execução Automática:** GitHub Actions executa o workflow no arquivo `.github/workflows/ci.yml`
3. **Passos do Workflow:**
   - Checkout do código
   - Setup do Python (v3.9)
   - Instalação das dependências (`requirements.txt`)
   - Execução dos testes robotframework
   - Upload dos resultados como artefatos

### Como Acompanhar a Esteira no GitHub

#### Método 1: Via Aba "Actions" no GitHub

1. Vá ao repositório no GitHub
2. Clique na aba **"Actions"**
3. Você verá uma lista de execuções (amarela = em andamento, verde = sucesso, vermelho = falha)
4. Clique em uma execução para ver detalhes

#### Método 2: Estado Direto na Pull Request

1. Abra a Pull Request
2. Você verá a status do workflow embaixo da descrição
3. Se passar, mostra ✅ "All checks passed"
4. Se falhar, mostra ❌ "Some checks were not successful"
5. Clique em "Details" para ver logs completos

### Acessar Artefatos de Teste

Após a execução do workflow:

1. Na aba **"Actions"**, clique na execução (workflow run)
2. Desça até a seção **"Artifacts"**
3. Clique em **"robot-results"** para baixar os relatórios
4. Extraia o ZIP e abra `report.html` ou `log.html` no navegador

### Exemplo de Pull Request com CI/CD

```
✅ All checks passed
├── CI - Robot Framework Tests (passed)
│   └── Details
│       ├── Checkout code ✅
│       ├── Set up Python ✅
│       ├── Install dependencies ✅
│       ├── Run Robot Framework tests ✅
│       └── Upload test results ✅
```

---

## 📚 Referências Úteis

- [Robot Framework Documentation](https://robotframework.org/robotframework/)
- [RequestsLibrary Docs](https://github.com/MarketSquare/robotframework-requests)
- [Faker Library Docs](https://github.com/HiQDev/robotframework-faker)
- [GitHub Actions Documentation](https://docs.github.com/en/actions)

---

## 👤 Desenvolvido por

**Ailton Henrique** - QA Automation Specialist

- 📧 Email: [seu_email@example.com]
- 🔗 LinkedIn: [seu_perfil]
- 🐙 GitHub: [seu_usuario]

---

## 📄 Licença

Este projeto está licenciado sob a **MIT License** - veja o arquivo `LICENSE` para detalhes.

---

**Último Update:** Março 2026 | **Versão:** 1.0.0