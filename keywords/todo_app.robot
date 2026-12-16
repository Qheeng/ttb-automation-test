*** Settings ***
Library     AppiumLibrary    timeout=15s
Library     DateTime


*** Variables ***
${APPIUM_URL}           http://127.0.0.1:4723
${APK}                  ${CURDIR}/../apps/minimal-todo.apk
${APP_ID}               com.avjindersinghsekhon.minimaltodo
${ID}                   id=${APP_ID}:id

# Home
${TOOLBAR}              //*[@resource-id="${APP_ID}:id/toolbar"]
${HOME_HEADER}          xpath=${TOOLBAR}/android.widget.TextView[@text="Minimal"]
${EMPTY_MESSAGE}        xpath=//*[@text="You don't have any todos"]
${ADD_BUTTON}           ${ID}/addToDoItemFAB
${MENU_BUTTON}          xpath=${TOOLBAR}//android.widget.ImageView
${SNACKBAR_TEXT}        ${ID}/snackbar_text
${UNDO_BUTTON}          ${ID}/snackbar_action

# Add / edit todo
${TITLE_FIELD}          ${ID}/userToDoEditText
${REMIND_SWITCH}        ${ID}/toDoHasDateSwitchCompat
${DATE_FIELD}           ${ID}/newTodoDateEditText
${TIME_FIELD}           ${ID}/newTodoTimeEditText
${SAVE_BUTTON}          ${ID}/makeToDoFloatingActionButton
# X on add page and back arrow on other pages are the same toolbar button
${NAVIGATE_UP}          xpath=${TOOLBAR}/android.widget.ImageButton

# Date picker
${CALENDAR}             ${ID}/animator
${CALENDAR_OK}          ${ID}/ok
${CALENDAR_CANCEL}      ${ID}/cancel


*** Keywords ***
Open Todo App
    [Documentation]    App data is cleared on every open, so each test starts with an empty list.
    ...    Language is fixed to English because the calendar uses the device language.
    Open Application    ${APPIUM_URL}    platformName=Android    automationName=UiAutomator2
    ...    app=${APK}    language=en    locale=US    autoGrantPermissions=${True}
    Close Old Android Version Warning
    Wait Until Element Is Visible    ${HOME_HEADER}

Close Old Android Version Warning
    [Documentation]    This app targets Android 6, newer phones show a warning popup on launch.
    ${popup}=    Run Keyword And Return Status
    ...    Wait Until Element Is Visible    id=android:id/button1    3s
    IF    ${popup}    Click Element    id=android:id/button1

Close Todo App
    Run Keyword If Test Failed    Capture Page Screenshot
    Close Application

Restart Todo App
    [Documentation]    The app only saves the list when it leaves the screen, so send it to the background first.
    Background Application    2
    Terminate Application    ${APP_ID}
    Activate Application    ${APP_ID}
    Close Old Android Version Warning
    Wait Until Element Is Visible    ${HOME_HEADER}

Tap
    [Arguments]    ${locator}
    Wait Until Element Is Visible    ${locator}
    Click Element    ${locator}

Open Add Todo Page
    Tap    ${ADD_BUTTON}
    Wait Until Element Is Visible    ${TITLE_FIELD}

Enter Title
    [Arguments]    ${title}
    Clear Text    ${TITLE_FIELD}
    Input Text    ${TITLE_FIELD}    ${title}

Save Todo
    Tap    ${SAVE_BUTTON}
    Wait Until Element Is Visible    ${HOME_HEADER}

Add Todo
    [Arguments]    ${title}
    Open Add Todo Page
    Enter Title    ${title}
    Save Todo

Open Todo
    [Arguments]    ${title}
    Tap    xpath=//*[@text="${title}"]
    Wait Until Element Is Visible    ${TITLE_FIELD}

Swipe Todo Away
    [Arguments]    ${title}
    ${locator}=    Set Variable    xpath=//*[@resource-id="${APP_ID}:id/toDoListItemTextview" and @text="${title}"]
    Wait Until Element Is Visible    ${locator}
    ${rect}=    Get Element Rect    ${locator}
    ${y}=    Evaluate    $rect["y"] + $rect["height"] // 2
    ${start_x}=    Evaluate    int($rect["x"] + $rect["width"] * 0.1)
    ${end_x}=    Evaluate    int($rect["x"] + $rect["width"] * 0.95)
    Swipe    start_x=${start_x}    start_y=${y}    end_x=${end_x}    end_y=${y}    duration=300ms

Todo Should Be In List
    [Arguments]    ${title}
    Wait Until Element Is Visible
    ...    xpath=//*[@resource-id="${APP_ID}:id/toDoListItemTextview" and @text="${title}"]

Todo List Should Be Empty
    Wait Until Element Is Visible    ${EMPTY_MESSAGE}

Turn On Reminder
    Tap    ${REMIND_SWITCH}
    Wait Until Element Is Visible    ${DATE_FIELD}
    Wait Until Element Is Visible    ${TIME_FIELD}

Turn Off Reminder
    Tap    ${REMIND_SWITCH}

Get Day From Today
    [Documentation]    Return a date object, e.g. 1 = tomorrow, -1 = yesterday.
    [Arguments]    ${days}
    ${day}=    Get Current Date    increment=${days} days    result_format=datetime
    RETURN    ${day}

Select Day In Calendar
    [Arguments]    ${day}
    Tap    ${DATE_FIELD}
    Wait Until Element Is Visible    ${CALENDAR}
    ${locator}=    Set Variable    xpath=//*[@content-desc="${day.strftime('%d %B %Y')}"]
    Scroll Calendar Until Day Is Visible    ${locator}    ${day}
    Click Element    ${locator}

Scroll Calendar Until Day Is Visible
    [Documentation]    Tomorrow or yesterday can be in another month, so the calendar may need a scroll.
    [Arguments]    ${locator}    ${day}
    ${is_future}=    Evaluate    $day > datetime.datetime.now()
    ${rect}=    Get Element Rect    ${CALENDAR}
    ${x}=    Evaluate    $rect["x"] + $rect["width"] // 2
    ${top}=    Evaluate    int($rect["y"] + $rect["height"] * 0.3)
    ${bottom}=    Evaluate    int($rect["y"] + $rect["height"] * 0.8)
    FOR    ${_}    IN RANGE    4
        ${found}=    Run Keyword And Return Status    Wait Until Element Is Visible    ${locator}    2s
        IF    ${found}    RETURN
        IF    ${is_future}
            Swipe    start_x=${x}    start_y=${bottom}    end_x=${x}    end_y=${top}    duration=600ms
        ELSE
            Swipe    start_x=${x}    start_y=${top}    end_x=${x}    end_y=${bottom}    duration=600ms
        END
    END
    Fail    Cannot find ${day.strftime('%d %B %Y')} in the calendar

Date Field Should Be
    [Arguments]    ${text}
    Wait Until Element Is Visible    ${DATE_FIELD}
    Element Text Should Be    ${DATE_FIELD}    ${text}

Open Menu
    [Arguments]    ${menu}
    Tap    ${MENU_BUTTON}
    Tap    xpath=//*[@text="${menu}"]

Text Should Be Shown
    [Arguments]    ${text}
    Wait Until Element Is Visible    xpath=//*[@text="${text}"]
