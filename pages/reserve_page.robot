*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${titulo_reserva}    css=.container h3
${btn_escolher_voo}    css=input.btn.btn-small

*** Keywords ***
Escolher o voo
    Click Button    ${btn_escolher_voo}