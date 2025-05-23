*** Settings ***
Documentation    Suite de testes do cadastro de tarefas

Library    AppiumLibrary

Resource    ${EXECDIR}/resources/base.resource

Test Setup       Abrir App
Test Teardown    Fechar App

*** Test Cases ***
Deve cadastrar uma nova tarefa
    [Documentation]    Cadastra uma nova tarefa
    
    Fazer Login
    ${tarefa_1}    Set Variable    Estudar xpath    
    Criar uma nova tarefa        ${tarefa_1}
    Validar tarefa criada        ${tarefa_1}   
    

