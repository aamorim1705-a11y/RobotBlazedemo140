*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${titulo_compra}    css=.container h2
${txt_nome}    id=inputName
${txt_endereco}    name=address
${txt_cidade}    name=city
${txt_estado}    name=state
${txt_cep}    name=zipCode
${select_tipo_cartao}    name=cardType
${txt_numero_cartao}    name=creditCardNumber
${txt_mes}    name=creditCardMonth
${txt_ano}    name=creditCardYear
${txt_nome_cartao}    name=nameOnCard
${btn_comprar_voo}    css=input.btn.btn-primary

*** Keywords ***
Preencher nome
    [Arguments]    ${nome}
    Input Text     ${txt_nome}    ${nome}

Preencher endereco
    [Arguments]    ${endereco}
    Input Text     ${txt_endereco}    ${endereco}

Preencher cidade
    [Arguments]    ${cidade}
    Input Text     ${txt_cidade}    ${cidade}

Preencher estado
    [Arguments]    ${estado}
    Input Text     ${txt_estado}    ${estado}

Preencher cep
    [Arguments]    ${cep}
    Input Text     ${txt_cep}    ${cep}

Selecionar tipo de cartao
    [Arguments]    ${tipo_cartao}
    Select From List By Label    ${select_tipo_cartao}    ${tipo_cartao} 

Preencher numero do cartao 
    [Arguments]    ${numero_cartao}
    Input Text     ${txt_numero_cartao}    ${numero_cartao}

Preencher mes do cartao
    [Arguments]    ${mes}
    Input Text     ${txt_mes}    ${mes}

Preencher ano do cartao
    [Arguments]    ${ano}
    Input Text     ${txt_ano}    ${ano}

Preencher nome no cartao
    [Arguments]    ${nome_cartao}
    Input Text     ${txt_nome_cartao}    ${nome_cartao}

Clicar no botao comprar voo
    Click Button    ${btn_comprar_voo}
    