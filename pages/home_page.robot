*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${titulo_home}    css=.container h1
${select_cidade_partida}    name=fromPort
${select_cidade_destino}    name=toPort
${btn_buscar_voos}    css=.btn.btn-primary

*** Keywords ***
Selecionar cidade de partida
    [Arguments]    ${cidade_partida}
    Select From List By Label    ${select_cidade_partida}    ${cidade_partida}

Selecionar cidade de destino
    [Arguments]    ${cidade_destino}
    Select From List By Label    ${select_cidade_destino}    ${cidade_destino}

Clicar no botao buscar voo
    Click Button    ${btn_buscar_voos}