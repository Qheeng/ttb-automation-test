*** Settings ***
Resource            ../keywords/reqres_api.robot

Suite Setup         Create Reqres Session
Suite Teardown      Delete All Sessions
Test Tags           q3    api


*** Test Cases ***
Get User Profile Success
    ${response}=    Get User Profile    12
    Status Should Be    200    ${response}
    ${user}=    Set Variable    ${response.json()}[data]
    Should Be Equal As Integers    ${user}[id]    12
    Should Be Equal    ${user}[email]    rachel.howell@reqres.in
    Should Be Equal    ${user}[first_name]    Rachel
    Should Be Equal    ${user}[last_name]    Howell
    Should Be Equal    ${user}[avatar]    https://reqres.in/img/faces/12-image.jpg

Get User Profile But User Not Found
    ${response}=    Get User Profile    1234
    Status Should Be    404    ${response}
    ${body}=    Set Variable    ${response.json()}
    Should Be Equal    ${body}    ${{ {} }}
