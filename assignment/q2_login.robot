*** Settings ***
Resource            ../keywords/login_page.robot

Test Setup          Open Login Page
Test Teardown       Close Browser
Test Tags           q2    web


*** Variables ***
${USERNAME}     tomsmith
${PASSWORD}     SuperSecretPassword!


*** Test Cases ***
Login Success
    [Documentation]    Login with a correct username and password, then logout.
    Login With    ${USERNAME}    ${PASSWORD}
    Message Should Be Shown    You logged into a secure area!
    Logout
    Login Page Should Be Open
    Message Should Be Shown    You logged out of the secure area!

Login Failed - Password Incorrect
    [Documentation]    Correct username but wrong password.
    Login With    ${USERNAME}    Password!
    Message Should Be Shown    Your password is invalid!
    Login Page Should Be Open

Login Failed - Username Not Found
    [Documentation]    Username does not exist in the system.
    Login With    tomholland    Password!
    Message Should Be Shown    Your username is invalid!
    Login Page Should Be Open
