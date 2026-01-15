*** Settings ***
Library          AppiumLibrary
Library          BuiltIn
Library          OperatingSystem

*** Keywords ***
Open Mobile Application
    [Documentation]    Opens the mobile application with configured capabilities
    [Arguments]    ${appium_server}    ${platform_name}    ${platform_version}    ${device_name}    ${app_package}    ${app_activity}    ${automation_name}
    AppiumLibrary.Open Application
    ...    ${appium_server}
    ...    platformName=${platform_name}
    ...    platformVersion=${platform_version}
    ...    deviceName=${device_name}
    ...    appPackage=${app_package}
    ...    appActivity=${app_activity}
    ...    automationName=${automation_name}
    ...    noReset=false
    ...    fullReset=false
    Sleep    2s    # Wait for app to launch

Close Mobile Application
    [Documentation]    Closes the mobile application
    Close Application

Wait And Click Element
    [Documentation]    Waits for element and clicks it
    [Arguments]    ${locator}    ${timeout}=10s
    Wait Until Element Is Visible    ${locator}    timeout=${timeout}
    Click Element    ${locator}

Wait And Input Text
    [Documentation]    Waits for element and inputs text
    [Arguments]    ${locator}    ${text}    ${timeout}=10s
    Wait Until Element Is Visible    ${locator}    timeout=${timeout}
    Clear Text    ${locator}
    Input Text    ${locator}    ${text}

Wait Until Element Appears
    [Documentation]    Waits until element appears on screen
    [Arguments]    ${locator}    ${timeout}=10s
    Wait Until Element Is Visible    ${locator}    timeout=${timeout}

Verify Element Contains Text
    [Documentation]    Verifies that element contains expected text
    [Arguments]    ${locator}    ${expected_text}
    ${actual_text}=    Get Text    ${locator}
    Should Contain    ${actual_text}    ${expected_text}

Verify Element Text Equals
    [Documentation]    Verifies that element text equals expected text
    [Arguments]    ${locator}    ${expected_text}
    ${actual_text}=    Get Text    ${locator}
    Should Be Equal As Strings    ${actual_text}    ${expected_text}

Element Should Be Visible On Screen
    [Documentation]    Verifies element is visible on screen
    [Arguments]    ${locator}    ${timeout}=10s
    Wait Until Element Is Visible    ${locator}    timeout=${timeout}
    Element Should Be Visible    ${locator}

Element Should Not Be Visible On Screen
    [Documentation]    Verifies element is not visible on screen
    [Arguments]    ${locator}    ${timeout}=5s
    Wait Until Page Does Not Contain Element    ${locator}    timeout=${timeout}

Swipe Element Left
    [Documentation]    Swipes element from right to left
    [Arguments]    ${locator}
    ${element}=    Get WebElement    ${locator}
    ${start_x}=    Evaluate    ${element.rect['x']} + ${element.rect['width']} * 0.8
    ${end_x}=      Evaluate    ${element.rect['x']} + ${element.rect['width']} * 0.2
    ${y}=          Evaluate    ${element.rect['y']} + ${element.rect['height']} / 2
    Swipe    ${start_x}    ${y}    ${end_x}    ${y}    500

Swipe Element Right
    [Documentation]    Swipes element from left to right
    [Arguments]    ${locator}
    ${element}=    Get WebElement    ${locator}
    ${start_x}=    Evaluate    ${element.rect['x']} + ${element.rect['width']} * 0.2
    ${end_x}=      Evaluate    ${element.rect['x']} + ${element.rect['width']} * 0.8
    ${y}=          Evaluate    ${element.rect['y']} + ${element.rect['height']} / 2
    Swipe    ${start_x}    ${y}    ${end_x}    ${y}    500

Scroll Down
    [Documentation]    Scrolls down on the screen
    ${window_size}=    Get Window Size
    ${start_x}=    Evaluate    ${window_size['width']} / 2
    ${start_y}=    Evaluate    ${window_size['height']} * 0.8
    ${end_y}=      Evaluate    ${window_size['height']} * 0.2
    Swipe    ${start_x}    ${start_y}    ${start_x}    ${end_y}    500

Scroll Up
    [Documentation]    Scrolls up on the screen
    ${window_size}=    Get Window Size
    ${start_x}=    Evaluate    ${window_size['width']} / 2
    ${start_y}=    Evaluate    ${window_size['height']} * 0.2
    ${end_y}=      Evaluate    ${window_size['height']} * 0.8
    Swipe    ${start_x}    ${start_y}    ${start_x}    ${end_y}    500

Press Android Back Button
    [Documentation]    Presses Android back button
    Press Keycode    4

Hide Keyboard If Visible
    [Documentation]    Hides keyboard if it is visible
    ${keyboard_shown}=    Run Keyword And Return Status    Page Should Contain Element    //android.widget.FrameLayout
    Run Keyword If    ${keyboard_shown}    Hide Keyboard

Take Screenshot On Failure
    [Documentation]    Takes screenshot when test fails
    Run Keyword If Test Failed    Capture Page Screenshot

Get Element Count
    [Documentation]    Returns count of elements matching locator
    [Arguments]    ${locator}
    ${count}=    Get Matching Xpath Count    ${locator}
    Return    ${count}

Wait For Element And Get Text
    [Documentation]    Waits for element and returns its text
    [Arguments]    ${locator}    ${timeout}=10s
    Wait Until Element Is Visible    ${locator}    timeout=${timeout}
    ${text}=    Get Text    ${locator}
    Return    ${text}
