*** Settings ***
Library    RequestsLibrary

*** Keywords ***
Listar Todos Os Usuarios
    [Arguments]    ${headers}
    ${RESPONSE}    GET On Session    serverest    /usuarios    headers=${headers}    expected_status=200
    Status Should Be    200    ${RESPONSE}

Buscar Usuario Por ID
    [Arguments]    ${id}    ${headers}
    ${RESPONSE}    GET On Session    serverest    /usuarios/${id}    headers=${headers}    expected_status=200
    Status Should Be    200    ${RESPONSE}
    Should Be Equal As Strings    ${RESPONSE.json()['_id']}    ${id}