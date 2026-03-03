*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}     https://the-internet.herokuapp.com/login
${USER}    tomsmith
${PASS}    SuperSecretPassword!

*** Test Cases ***
Login com sucesso no portal The Internet
    Open Browser    ${URL}    chrome
    Maximize Browser Window
    Input Text      id=username    ${USER}
    Input Text      id=password    ${PASS}
    Click Button    css=button[type="submit"]
    Page Should Contain    You logged into a secure area!
    Close Browser
