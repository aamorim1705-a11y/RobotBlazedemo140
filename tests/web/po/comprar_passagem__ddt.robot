*** Settings ***
Resource     ../../../pages/base_page.robot  
Test Template    Preencher dados 

*** Test Cases ***
TC001    Luiza    Rua Ernesto, 345    Fortaleza    Ceara    60000-000    Visa    4111111111111111    11    2026    Luiza Santos
TC002    Paula    Rua Brasil, 123    Sao Paulo    Sao Paulo    04567-890    Diner's Club    5555555555554444    08    2027    Paula Pereira
TC003    Maria    Av Brasil, 1000    Rio de Janeiro    Rio de Janeiro    22000-000    American Express    378282246310005    12    2028    Maria Oliveira

*** Keywords ***
Preencher dados
    [Arguments]
    ...    ${nome}
    ...    ${endereco}
    ...    ${cidade}
    ...    ${estado}
    ...    ${cep}
    ...    ${tipo_cartao}
    ...    ${numero_cartao}
    ...    ${mes}
    ...    ${ano}
    ...    ${nome_cartao}  
    Tirar Screenshot    1-Home
    Element Text Should Be    ${titulo_home}    Welcome to the Simple Travel Agency!
    Selecionar cidade de partida    Paris
    Selecionar cidade de destino    Buenos Aires
    Tirar Screenshot    2-Cidades Selecionadas 
    Clicar no botao buscar voo
    Element Text Should Be    ${titulo_reserva}    Flights from Paris to Buenos Aires:
    Tirar Screenshot    3-Lista dos voos
    Escolher o voo    43    Virgin America    
    Element Text Should Be    ${titulo_compra}    Your flight from TLV to SFO has been reserved.
    Preencher nome    ${nome}
    Preencher endereco    ${endereco}
    Preencher cidade    ${cidade}
    Preencher estado    ${estado}
    Preencher cep    ${cep}
    Selecionar tipo de cartao    ${tipo_cartao}
    Preencher numero do cartao    ${numero_cartao}
    Preencher mes do cartao    ${mes}
    Preencher ano do cartao    ${ano}
    Preencher nome no cartao    ${nome_cartao} 
    Tirar Screenshot    4-Dados preenchidos
    Clicar no botao comprar voo
    Tirar Screenshot    5-Confirmacao da compra
    Element Text Should Be    ${titulo_confirmacao}    Thank you for your purchase today!