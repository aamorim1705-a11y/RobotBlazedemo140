*** Settings ***
Library    SeleniumLibrary

Test Teardown    Close Browser  

*** Variables ***
${url}    https://www.blazedemo.com/
${browser}    Chrome
${timeout}    10000ms

*** Test Cases ***
Comprar Passagem Paris Buenos Aires
    Dado que acesso o site Blazedemo
    Quando escolho a cidade de partida    Paris
    E escolho a cidade de destino    Buenos Aires
    E clico no botao Encontre voos
    Entao sou direcionado para a pagina dos voos
    Quando clico no botao Escolha este voo   
    Entao sou direcionado para a pagina de reserva 
    Quando preencho o campo nome    Rafaela
    E preencho o campo endereco    Rua Ibirapuera, 123
    E preencho o campo cidade    Fortaleza
    E preencho o campo estado    Ceara
    E preencho o campo CEP    12345
    E seleciono o tipo de cartao    Visa
    E preencho o campo numero do cartao de credito    2563737
    E preencho o campo mes    11
    E preencho o campo ano    2026
    E preencho o campo nome no cartao    Rafaela Pereira
    E clico no botao Comprar voo
    Entao sou direcionado para a pagina de confirmacao da compra


*** Keywords ***
Dado que acesso o site Blazedemo
    Open Browser    url=${url}    browser=${browser}
    Maximize Browser Window
    Set Browser Implicit Wait    10000ms
    Wait Until Element Is Visible    css=.brand    5000ms

Quando escolho a cidade de partida
    [Arguments]    ${partida}
    Select From List By Label    name=fromPort    ${partida}

E escolho a cidade de destino
    [Arguments]    ${destino}
    Select From List By Label    name=toPort    ${destino}

E clico no botao Encontre voos
    Click Button    css=.btn.btn-primary

Entao sou direcionado para a pagina dos voos
    Wait Until Element Is Visible    css=.container h3    ${timeout}

Quando clico no botao Escolha este voo
    Click Button    css=input.btn.btn-small

Entao sou direcionado para a pagina de reserva
    Wait Until Element Is Visible    css=.container h2    ${timeout}
    Element Text Should Be
    ...    css=.container h2
    ...    Your flight from TLV to SFO has been reserved.  

Quando preencho o campo nome
    [Arguments]    ${name}
    Input Text     id=inputName    ${name}

E preencho o campo endereco
    [Arguments]    ${address}
    Input Text     name=address    ${address}

E preencho o campo cidade
    [Arguments]    ${city}
    Input Text     name=city    ${city}

E preencho o campo estado
    [Arguments]    ${state}
    Input Text     name=state    ${state}

E preencho o campo CEP 
    [Arguments]    ${zip_code}
    Input Text     name=zipCode    ${zip_code}

E seleciono o tipo de cartao
    [Arguments]    ${card_type}
    Select From List By Label    name=cardType    ${card_type}
    
E preencho o campo numero do cartao de credito
    [Arguments]    ${credit_card_number}
    Input Text     name=creditCardNumber    ${credit_card_number}

E preencho o campo mes
    [Arguments]    ${month}
    Input Text     name=creditCardMonth    ${month}

E preencho o campo ano
    [Arguments]    ${year}
    Input Text     name=creditCardYear    ${year}

E preencho o campo nome no cartao
    [Arguments]    ${name_on_card}
    Input Text     name=nameOnCard    ${name_on_card}

E clico no botao Comprar voo
    Click Button    css=input.btn.btn-primary

Entao sou direcionado para a pagina de confirmacao da compra
    Wait Until Element Is Visible    css=h1    ${timeout}
    Element Text Should Be    css=h1    Thank you for your purchase today!
    
    


