*** Settings ***
Resource     ../../../pages/base_page.robot   

*** Test Cases ***
Comprar passagem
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
    Preencher nome    Rafaela
    Preencher endereco    Rua Ibirapuera, 123
    Preencher cidade    Fortaleza
    Preencher estado    Ceara
    Preencher cep    12345
    Selecionar tipo de cartao    Visa
    Preencher numero do cartao    2563737
    Preencher mes do cartao    11
    Preencher ano do cartao    2026
    Preencher nome no cartao    Rafaela Pereira
    Tirar Screenshot    4-Dados preenchidos
    Clicar no botao comprar voo
    Tirar Screenshot    5-Confirmacao da compra
    Element Text Should Be    ${titulo_confirmacao}    Thank you for your purchase today!





