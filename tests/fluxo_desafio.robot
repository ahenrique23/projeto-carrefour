*** Settings ***
# Helpers e Base
Resource    ../resources/base/session_helper.resource
Resource    ../resources/base/data_helper.resource

# Services
Resource    ../resources/services/post_user.resource
Resource    ../resources/services/login_user.resource
Resource    ../resources/services/get_user.resource
Resource    ../resources/services/put_user.resource
Resource    ../resources/services/delete_user.resource

Suite Setup    Conectar na API

*** Test Cases ***
Executar CRUD Completo Carrefour
    [Documentation]    Arquitetura com Data Helper centralizado.
    
    # Geramos os dados na camada de Teste usando o Helper
    ${DADOS}     Gerar Massa de Dados Usuario
    
    # Passamos os dados gerados para o Service de POST
    ${ID}        Criar Novo Usuario    ${DADOS}
    
    # Login usando o email e senha gerados
    ${TOKEN}     Fazer Login    ${DADOS['email']}    ${DADOS['password']}
    &{HEADERS}   Create Dictionary    Authorization=${TOKEN}    accept=application/json

    # Continuação do fluxo...
    Listar Todos Os Usuarios    ${HEADERS}
    Buscar Usuario Por ID       ${ID}    ${HEADERS}
    Alterar Usuario Por ID      ${ID}    ${DADOS['email']}    ${HEADERS}
    Excluir Usuario Por ID      ${ID}    ${HEADERS}