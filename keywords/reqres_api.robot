*** Settings ***
Library     Collections
Library     RequestsLibrary


*** Variables ***
${API_URL}      https://reqres.in/api
# Read from the environment so the key is not committed to git
${API_KEY}      %{REQRES_API_KEY=}


*** Keywords ***
Create Reqres Session
    ${headers}=    Create Dictionary    Accept=application/json
    IF    $API_KEY    Set To Dictionary    ${headers}    x-api-key=${API_KEY}
    Create Session    reqres    ${API_URL}    headers=${headers}    timeout=15

Get User Profile
    [Documentation]    Status code is checked in the test case, so any status is accepted here.
    [Arguments]    ${user_id}
    ${response}=    GET On Session    reqres    /users/${user_id}    expected_status=any
    Should Not Be Equal As Integers    ${response.status_code}    401
    ...    reqres.in needs an API key. Set REQRES_API_KEY before running (see README).    values=False
    RETURN    ${response}
