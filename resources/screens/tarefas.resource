*** Settings ***
Documentation    Elementos e ações da tela de cadastro de tarefas

Library    AppiumLibrary

Resource    ${EXECDIR}/resources/base.resource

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

    # Valida se a tarefa foi criada
    Wait Until Element Is Visible     
    ...    xpath=//*[@resource-id="taskText"][@text="${nome_tarefa}"]
    ...    5    

Remover uma tarefa
    [Documentation]    Remove uma tarefa
    [Arguments]    ${nome_tarefa}
    
    # Espera o elemento de tarefa estar visível para validar a tela
    Wait Until Element Is Visible     ${element_tarefa}    5

    # Clica no botão de remover tarefa
    Click Element    xpath=//*[@text="${nome_tarefa}"]/../..//*[@resource-id="removeTask"]
    Clicar pop-up    SIM
    # Valida se a tarefa foi removida
    Wait Until Page Does Not Contain    ${nome_tarefa}    5

Marcar Tarefa como Concluída
    [Documentation]    Marca uma tarefa como concluída
    [Arguments]    ${nome_tarefa}
    
    # Marca a tarefa como concluída
    Click Element    xpath=//*[@text="${nome_tarefa}"]/..
    # Valida o elemento da tarefa marcada na tela
    Wait Until Element Is Visible     xpath=//*[@text="${nome_tarefa}"]/..//android.widget.ImageView   5

