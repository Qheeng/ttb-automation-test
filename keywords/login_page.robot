*** Settings ***
Library     SeleniumLibrary    timeout=10s


*** Variables ***
${LOGIN_URL}            http://the-internet.herokuapp.com/login
${BROWSER}              headlesschrome

${LOGIN_HEADER}         xpath=//h2[text()="Login Page"]
${USERNAME_FIELD}       id=username
${PASSWORD_FIELD}       id=password
${LOGIN_BUTTON}         css=button[type="submit"]
${LOGOUT_BUTTON}        css=a[href="/logout"]
${FLASH_MESSAGE}        id=flash


*** Keywords ***
Open Login Page
    Open Browser    ${LOGIN_URL}    ${BROWSER}
    Login Page Should Be Open

Login Page Should Be Open
    Wait Until Element Is Visible    ${LOGIN_HEADER}
    Element Should Be Visible    ${USERNAME_FIELD}
    Element Should Be Visible    ${PASSWORD_FIELD}

Login With
    [Arguments]    ${username}    ${password}
    Input Text    ${USERNAME_FIELD}    ${username}
    Input Password    ${PASSWORD_FIELD}    ${password}
    Click Element    ${LOGIN_BUTTON}

Logout
    Click Element    ${LOGOUT_BUTTON}

Message Should Be Shown
    [Arguments]    ${message}
    Wait Until Element Contains    ${FLASH_MESSAGE}    ${message}
