*** Settings ***
Library    RequestsLibrary

*** Keywords ***
Fazer Login
    [Arguments]    ${email}    ${password}
    &{body}    Create Dictionary    email=${email}    password=${password}
    
    # Wait Until Keyword Succeeds ajuda em APIs instáveis ou latência de banco
    ${response}    Wait Until Keyword Succeeds    3x    2s    
    ...    POST On Session    serverest    /login    json=${body}    expected_status=200
    
    Should Be Equal As Strings    ${response.json()['message']}    Login realizado com sucesso
    ${token}    Set Variable    ${response.json()['authorization']}
    RETURN      ${token}