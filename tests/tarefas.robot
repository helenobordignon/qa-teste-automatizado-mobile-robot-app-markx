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
    [Tags]    cadastrar
    
    ${tarefa_1}    Set Variable    Estudar Java
    # Remove a tarefa se já existe no banco de dados.
    Remover tarefa do Banco de Dados    ${tarefa_1}

    Fazer Login  
    Criar uma nova tarefa        ${tarefa_1}
    

Deve remover uma tarefa
    [Documentation]    Remove uma tarefa
    [Tags]    remover
    
    ${tarefa_2}    Set Variable    Estudar Automação
    # Remove a tarefa se já existe no banco de dados.
    Remover tarefa do Banco de Dados    ${tarefa_2}

    Fazer Login  
    Criar uma nova tarefa        ${tarefa_2} 
    Remover uma tarefa           ${tarefa_2}

Deve concluir uma tarefa
    [Documentation]    Marca uma tarefa como concluída
    [Tags]    concluir
    
    ${tarefa_3}    Set Variable    Estudar Python
    # Remove a tarefa se já existe no banco de dados.
    Remover tarefa do Banco de Dados    ${tarefa_3}

    Fazer Login  
    Criar uma nova tarefa           ${tarefa_3} 
    # Marcar a tarefa como concluída
    Marcar Tarefa como Concluída    ${tarefa_3}