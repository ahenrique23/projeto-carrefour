*** Settings ***
Library     RequestsLibrary
Variables   config.py

*** Keywords ***
Conectar na API
    Create Session    serverest    ${BASE_URL}    disable_warnings=1