*** Settings ***
Documentation    Suite de testes do cadastro de tarefas

Library    AppiumLibrary

Resource    ${EXECDIR}/resources/base.resource
Resource    ${EXECDIR}/resources/screens/tarefas.resource

Test Setup       Abrir App
Test Teardown    Fechar App

*** Test Cases ***
Deve cadastrar uma nova tarefa
    [Documentation]    Cadastra uma nova tarefa
    
    ${tarefa_1}    Set Variable    Estudar xpath
    # Remove a tarefa se já existe no banco de dados.
    Remover tarefa do Banco de Dados    ${tarefa_1}

    Fazer Login  
    Criar uma nova tarefa        ${tarefa_1}
    

Deve remover uma tarefa
    [Documentation]    Remove uma tarefa
    
    ${tarefa_2}    Set Variable    Estudar Automação
    # Remove a tarefa se já existe no banco de dados.
    Remover tarefa do Banco de Dados    ${tarefa_2}

    Fazer Login  
    Criar uma nova tarefa        ${tarefa_2} 
    Remover uma tarefa           ${tarefa_2}

