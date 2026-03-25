*** Settings ***
Library    RequestsLibrary

*** Keywords ***
Criar Novo Usuario
    [Arguments]    ${payload}
    ${response}    POST On Session    serverest    /usuarios    json=${payload}    expected_status=201
    Should Be Equal As Strings    ${response.json()['message']}    Cadastro realizado com sucesso
    RETURN    ${response.json()['_id']}