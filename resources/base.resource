*** Settings ***
Documentation    Tudo deve começar nesse arquivo

Library    AppiumLibrary
Library    libs/mongo.py

Resource    screens/login.resource
Resource    screens/tarefas.resource

*** Keywords ***

Abrir App
    [Documentation]    Abre o app

    Open Application    http://localhost:4723
    ...   automationName=UiAutomator2
    ...   platformName=Android
    ...   deviceName=emulator-5554
    ...   udid=emulator-5554
    ...   autoGrantPermissions=true
    ...   app=${EXECDIR}/apps/markx.apk

    # Estratégia de checkpoint, no caso do App demorar para carregar
    Wait Until Page Contains    Endereço IP da Api    20

Fechar App
    [Documentation]    Fecha o app 

    Capture Page Screenshot
    Close Application