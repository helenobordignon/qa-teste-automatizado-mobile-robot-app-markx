*** Settings ***
Documentation    Testes de Login

Resource    ${EXECDIR}/resources/base.resource

Test Setup        Abrir App
Test Teardown     Fechar App

*** Test Cases ***
Deve logar com sucesso
    
    Fazer Login
