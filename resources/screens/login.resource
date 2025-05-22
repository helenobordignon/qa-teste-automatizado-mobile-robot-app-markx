*** Settings ***
Documentation    Elementos e ações da tela de login

Library    AppiumLibrary

*** Variables ***

${API_IP}   192.168.0.106

*** Keywords ***

Fazer Login

    # Fazendo o login
    Input Text       xpath=//*[@resource-id="apiIp"]    ${API_IP}   
    Click Element    xpath=//*[@resource-id="signInButton"]
    
    # Valida se fez o login, verificando o texto na tela
    Wait Until Page Contains    Minhas tarefas    5