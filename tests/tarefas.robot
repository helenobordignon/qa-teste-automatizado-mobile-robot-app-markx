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
    Criar uma nova tarefa    Estudar xpath
    

