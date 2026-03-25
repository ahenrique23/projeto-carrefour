*** Settings ***
Library    FakerLibrary    locale=pt_BR
Library    Collections

*** Keywords ***
Gerar Massa de Dados Usuario
    [Documentation]    Gera um dicionário completo para criação de usuários.
    ${nome}     FakerLibrary.Name
    ${email}    FakerLibrary.Email
    ${pass}     FakerLibrary.Password
    &{usuario}  Create Dictionary    nome=${nome}    email=${email}    password=${pass}    administrador=true
    RETURN      ${usuario}