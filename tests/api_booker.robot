*** Settings ***
Library    RequestsLibrary
Library    Collections

*** Variables ***
${BASE_URL}    https://restful-booker.herokuapp.com

*** Test Cases ***
Gerar token (auth) deve retornar 200 e conter token
    Create Session    booker    ${BASE_URL}
    &{body}=    Create Dictionary    username=admin    password=password123
    ${resp}=    Post On Session    booker    /auth    json=${body}
    Should Be Equal As Integers    ${resp.status_code}    200
    Dictionary Should Contain Key    ${resp.json()}    token
