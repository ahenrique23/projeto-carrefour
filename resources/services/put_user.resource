*** Settings ***
Library    RequestsLibrary
Library    FakerLibrary    locale=pt_BR

*** Keywords ***
Alterar Usuario Por ID
    [Arguments]    ${id}    ${email}    ${headers}
    ${NOVO_NOME}    FakerLibrary.Name
    &{BODY}         Create Dictionary    nome=${NOVO_NOME}    email=${email}    password=teste    administrador=true
    
    ${RESPONSE}    PUT On Session    serverest    /usuarios/${id}    json=${BODY}    headers=${headers}    expected_status=200
    
    Should Be Equal As Strings    ${RESPONSE.json()['message']}    Registro alterado com sucesso
    Status Should Be    200    ${RESPONSE}