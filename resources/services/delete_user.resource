*** Settings ***
Library    RequestsLibrary

*** Keywords ***
Excluir Usuario Por ID
    [Arguments]    ${id}    ${headers}
    ${RESPONSE}    DELETE On Session    serverest    /usuarios/${id}    headers=${headers}    expected_status=200
    
    Should Be Equal As Strings    ${RESPONSE.json()['message']}    Registro excluído com sucesso
    Status Should Be    200    ${RESPONSE}