*** Settings ***
Documentation       Test case details are in docs/Q4_Minimal_Todo_Test_Cases.xlsx
Resource            ../keywords/todo_app.robot

Test Setup          Open Todo App
Test Teardown       Close Todo App
Test Tags           q4    mobile


*** Test Cases ***
TC01 Open App With No Todo
    Wait Until Element Is Visible    ${ADD_BUTTON}
    Todo List Should Be Empty

TC02 Add Todo
    Add Todo    Pay credit card
    Todo Should Be In List    Pay credit card

TC03 First Letter Is Changed To Uppercase
    Add Todo    buy milk
    Todo Should Be In List    Buy milk

TC04 Save Without Title
    Open Add Todo Page
    Save Todo
    Todo List Should Be Empty

TC05 Discard Todo
    Open Add Todo Page
    Enter Title    Not this one
    Tap    ${NAVIGATE_UP}
    Todo List Should Be Empty

TC06 Edit Todo
    Add Todo    Meeting 10.00
    Open Todo    Meeting 10.00
    Enter Title    Meeting 13.30
    Save Todo
    Todo Should Be In List    Meeting 13.30
    Page Should Not Contain Text    Meeting 10.00

TC07 Add Todo With Reminder
    ${tomorrow}=    Get Day From Today    1
    Open Add Todo Page
    Enter Title    Send report
    Turn On Reminder
    Select Day In Calendar    ${tomorrow}
    Tap    ${CALENDAR_OK}
    Date Field Should Be    ${tomorrow.day} ${tomorrow.strftime('%b, %Y')}
    Save Todo
    Todo Should Be In List    Send report
    Element Should Contain Text    ${ID}/todoListItemTimeTextView
    ...    ${tomorrow.strftime('%b')} ${tomorrow.day}, ${tomorrow.year}

TC08 Cancel Date Picker
    ${tomorrow}=    Get Day From Today    1
    Open Add Todo Page
    Turn On Reminder
    Select Day In Calendar    ${tomorrow}
    Tap    ${CALENDAR_CANCEL}
    Date Field Should Be    Today

TC09 Select Date In The Past
    ${yesterday}=    Get Day From Today    -1
    Open Add Todo Page
    Turn On Reminder
    Select Day In Calendar    ${yesterday}
    Tap    ${CALENDAR_OK}
    Date Field Should Be    Today

TC10 Turn Off Reminder
    Open Add Todo Page
    Turn On Reminder
    Turn Off Reminder
    Wait Until Page Does Not Contain Element    ${DATE_FIELD}
    Page Should Not Contain Element    ${TIME_FIELD}

TC11 Swipe To Delete Todo
    Add Todo    Old task
    Swipe Todo Away    Old task
    Wait Until Element Is Visible    ${SNACKBAR_TEXT}
    Element Text Should Be    ${SNACKBAR_TEXT}    Deleted Todo
    Todo List Should Be Empty

TC12 Undo Delete
    Add Todo    Do not delete me
    Swipe Todo Away    Do not delete me
    Tap    ${UNDO_BUTTON}
    Todo Should Be In List    Do not delete me

TC13 Todo Is Still There After Restart
    Add Todo    Call mom
    Restart Todo App
    Todo Should Be In List    Call mom

TC14 Turn On Night Mode
    Open Menu    Settings
    Text Should Be Shown    Night mode is off
    Tap    xpath=//*[@text="Night Mode"]
    Text Should Be Shown    Night mode is on

TC15 About Page
    Open Menu    About
    Text Should Be Shown    Version: 1.2
    Text Should Be Shown    Made by Avjinder
    Text Should Be Shown    avisekhon@gmail.com
    Tap    ${NAVIGATE_UP}
    Wait Until Element Is Visible    ${ADD_BUTTON}
