*** Settings ***
Documentation    Testes de Login

Resource    ../resources/base.resource

Test Setup        Abrir App
Test Teardown     Fechar App

*** Test Cases ***
Deve logar com sucesso

    
    # Fazendo o login
    Input Text       xpath=//*[@resource-id="apiIp"]    192.168.0.106
    Click Element    xpath=//*[@resource-id="signInButton"]
    
    # Valida se fez o login, verificando o texto na tela
    Wait Until Page Contains    Minhas tarefas    5

    Close Application

    