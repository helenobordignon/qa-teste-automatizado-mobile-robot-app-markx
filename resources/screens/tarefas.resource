*** Settings ***
Documentation    Elementos e ações da tela de cadastro de tarefas

Library    AppiumLibrary

*** Variables ***
${element_tarefa}    xpath=//*[contains(@text,"nova tarefa")]
${element_botao}     xpath=//*[@resource-id="createTask"]

*** Keywords ***

Criar uma nova tarefa
    [Documentation]    Cria uma nova tarefa
    [Arguments]    ${nome_tarefa}
    
    # Espera o elemento de tarefa estar visível para validar a tela
    Wait Until Element Is Visible     ${element_tarefa}    5

    # Escreve o nome da tarefa
    Input Text    ${element_tarefa}    ${nome_tarefa}

    # clica no botão de criar tarefa
    Click Element    ${element_botao}

Validar tarefa criada
    [Documentation]    Valida se a tarefa foi criada com sucesso
    [Arguments]    ${nome_tarefa}
    
    # Valida se a tarefa foi criada
    Wait Until Element Is Visible     
    ...    xpath=//*[@resource-id="taskText"][@text="${nome_tarefa}"]
    ...    5