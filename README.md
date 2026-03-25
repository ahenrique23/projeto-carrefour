# 🚀 API Automation Challenge - ServeRest (Robot Framework)

Este projeto apresenta uma automação robusta para o CRUD de usuários da API ServeRest. A arquitetura foi desenhada seguindo os princípios de **Responsabilidade Única (SOLID)** e **DRY (Don't Repeat Yourself)**, utilizando múltiplos arquivos de recursos para facilitar a manutenção e escalabilidade.

---

## 🛠️ Guia de Configuração do Ambiente (Windows)

Siga os passos abaixo para configurar seu notebook do zero:

1. Instalação do Python

Baixe o Python 3.12+ em [python.org](https://www.python.org/downloads/).
**IMPORTANTE:** Durante a instalação, marque a caixa **"Add Python to PATH"**.
**No terminal** (Cmder ou PowerShell), valide a instalação:
   ```bash
   python --version

2. Configuração do VS Code
Instale as seguintes extensões para suporte completo ao Robot Framework:

Robot Framework Language Server (Robocorp)

indent-rainbow (Para visualizar colunas de indentação)

3. Instalação de Dependências
Navegue até a pasta do projeto e execute:

Bash
pip install -r requirements.txt

📂 Estrutura do Projeto
A organização modular separa as responsabilidades de cada endpoint:

Plaintext
/
├── resources/
│   ├── config.py             # URL Base e variáveis globais
│   ├── post_user.resource    # Criação de usuário (Faker)
│   ├── login_user.resource   # Autenticação e Token
│   ├── get_user.resource     # Consultas (Lista e ID)
│   ├── put_user.resource     # Atualização de dados
│   └── delete_user.resource  # Remoção de registros
├── tests/
│   └── fluxo_desafio.robot   # Script principal (Orquestração)
└── requirements.txt          # Bibliotecas do projeto
🏃 Como Executar os Testes
Para rodar o fluxo completo e gerar os relatórios na pasta /results:

Bash
python -m robot -d results tests/fluxo_desafio.robot
📊 Relatórios de Execução
Após o término, abra os arquivos gerados para análise:

results/log.html: Detalhamento técnico de cada step.

results/report.html: Resumo visual do status dos testes.

🧪 Cobertura do Desafio
O projeto valida os seguintes cenários com 100% de sucesso:

[x] POST /usuarios: Cadastro com dados randômicos (Library Faker).
[x] POST /login: Validação de autenticação e status code 200.
[x] GET /usuarios: Listagem geral e busca por ID específico.
[x] PUT /usuarios/{id}: Alteração dinâmica de nome.
[x] DELETE /usuarios/{id}: Exclusão e validação de mensagem de sucesso.

☁️ CI/CD (GitHub Actions)
O projeto está configurado para executar automaticamente a cada push. Os resultados (log e report) são salvos como artefatos na aba Actions do repositório GitHub.

Desenvolvido por: Ailton Henrique (QA Automation Specialist)