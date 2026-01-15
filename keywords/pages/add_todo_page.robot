*** Keywords ***
Verify Add Todo Screen Is Displayed
    Wait Until Element Is Visible    ${add_todo_locator.TODO_TITLE_INPUT}    timeout=10s
    Element Should Be Visible    ${add_todo_locator.TODO_TITLE_INPUT}
    Element Should Be Visible    ${add_todo_locator.SAVE_BUTTON}

Verify Edit Todo Screen Is Displayed
    Wait Until Element Is Visible    ${add_todo_locator.TODO_TITLE_INPUT}    timeout=10s
    Element Should Be Visible    ${add_todo_locator.TODO_TITLE_INPUT}
    Element Should Be Visible    ${add_todo_locator.SAVE_BUTTON}

Enter Todo Title
    [Arguments]    ${title}
    Wait Until Element Is Visible    ${add_todo_locator.TODO_TITLE_INPUT}    timeout=10s
    Clear Text    ${add_todo_locator.TODO_TITLE_INPUT}
    Input Text    ${add_todo_locator.TODO_TITLE_INPUT}    ${title}
    Sleep    0.5s

Enter Todo Description
    [Arguments]    ${description}
    Wait Until Element Is Visible    ${add_todo_locator.TODO_DESCRIPTION_INPUT}    timeout=10s
    Clear Text    ${add_todo_locator.TODO_DESCRIPTION_INPUT}
    Input Text    ${add_todo_locator.TODO_DESCRIPTION_INPUT}    ${description}
    Sleep    0.5s

Clear Todo Title
    Wait Until Element Is Visible    ${add_todo_locator.TODO_TITLE_INPUT}    timeout=10s
    Clear Text    ${add_todo_locator.TODO_TITLE_INPUT}

Clear Todo Description
    Wait Until Element Is Visible    ${add_todo_locator.TODO_DESCRIPTION_INPUT}    timeout=10s
    Clear Text    ${add_todo_locator.TODO_DESCRIPTION_INPUT}

Click Save Button
    Wait Until Element Is Visible    ${add_todo_locator.SAVE_BUTTON}    timeout=10s
    Click Element    ${add_todo_locator.SAVE_BUTTON}
    Sleep    2s

Click Back Button
    Wait Until Element Is Visible    ${add_todo_locator.BACK_BUTTON}    timeout=10s
    Click Element    ${add_todo_locator.BACK_BUTTON}
    Sleep    1s

Get Todo Title Text
    Wait Until Element Is Visible    ${add_todo_locator.TODO_TITLE_INPUT}    timeout=10s
    ${title}=    Get Text    ${add_todo_locator.TODO_TITLE_INPUT}
    Return    ${title}

Get Todo Description Text
    Wait Until Element Is Visible    ${add_todo_locator.TODO_DESCRIPTION_INPUT}    timeout=10s
    ${description}=    Get Text    ${add_todo_locator.TODO_DESCRIPTION_INPUT}
    Return    ${description}

Verify Todo Title Equals
    [Arguments]    ${expected_title}
    ${actual_title}=    Get Todo Title Text
    Should Be Equal As Strings    ${actual_title}    ${expected_title}

Verify Todo Description Equals
    [Arguments]    ${expected_description}
    ${actual_description}=    Get Todo Description Text
    Should Be Equal As Strings    ${actual_description}    ${expected_description}

Enable Reminder Switch
    Wait Until Element Is Visible    ${add_todo_locator.REMINDER_SWITCH}    timeout=10s
    ${is_checked}=    Run Keyword And Return Status    Element Attribute Should Match    ${add_todo_locator.REMINDER_SWITCH}    checked    true
    Run Keyword Unless    ${is_checked}    Click Element    ${add_todo_locator.REMINDER_SWITCH}
    Sleep    1s

Disable Reminder Switch
    Wait Until Element Is Visible    ${add_todo_locator.REMINDER_SWITCH}    timeout=10s
    ${is_checked}=    Run Keyword And Return Status    Element Attribute Should Match    ${add_todo_locator.REMINDER_SWITCH}    checked    true
    Run Keyword If    ${is_checked}    Click Element    ${add_todo_locator.REMINDER_SWITCH}
    Sleep    1s

Click Date Button
    Wait Until Element Is Visible    ${add_todo_locator.DATE_TEXT_VIEW}    timeout=10s
    Click Element    ${add_todo_locator.DATE_TEXT_VIEW}
    Sleep    1s

Click Time Button
    Wait Until Element Is Visible    ${add_todo_locator.TIME_TEXT_VIEW}    timeout=10s
    Click Element    ${add_todo_locator.TIME_TEXT_VIEW}
    Sleep    1s

Verify Date Picker Is Displayed
    Wait Until Element Is Visible    ${add_todo_locator.DATE_PICKER_HEADER}    timeout=5s
    Element Should Be Visible    ${add_todo_locator.DATE_PICKER_HEADER}

Verify Time Picker Is Displayed
    Wait Until Element Is Visible    ${TIME_PICKER}    timeout=5s
    Element Should Be Visible    ${TIME_PICKER}

Click Date Picker OK Button
    Wait Until Element Is Visible    ${add_todo_locator.DATE_PICKER_OK}    timeout=5s
    Click Element    ${add_todo_locator.DATE_PICKER_OK}
    Sleep    1s

Click Time Picker OK Button
    Wait Until Element Is Visible    ${add_todo_locator.TIME_PICKER_OK}    timeout=5s
    Click Element    ${add_todo_locator.TIME_PICKER_OK}
    Sleep    1s

Click Date Picker Cancel Button
    Wait Until Element Is Visible    ${add_todo_locator.DATE_PICKER_CANCEL}    timeout=5s
    Click Element    ${add_todo_locator.DATE_PICKER_CANCEL}
    Sleep    1s

Verify Date Text Is Displayed
    Wait Until Element Is Visible    ${add_todo_locator.DATE_TEXT_VIEW}    timeout=10s
    ${date_text}=    Get Text    ${add_todo_locator.DATE_TEXT_VIEW}
    Should Not Be Empty    ${date_text}

Verify Time Text Is Displayed
    Wait Until Element Is Visible    ${add_todo_locator.TIME_TEXT_VIEW}    timeout=10s
    ${time_text}=    Get Text    ${add_todo_locator.TIME_TEXT_VIEW}
    Should Not Be Empty    ${time_text}

Hide Keyboard
    ${keyboard_visible}=    Run Keyword And Return Status    Page Should Contain Element    //android.inputmethodservice.InputMethodService
    Run Keyword If    ${keyboard_visible}    Press Keycode    4
    Sleep    0.5s

Verify Save Button Is Enabled
    Wait Until Element Is Visible    ${add_todo_locator.SAVE_BUTTON}    timeout=10s
    Element Should Be Enabled    ${add_todo_locator.SAVE_BUTTON}

Verify Save Button Is Disabled
    Wait Until Element Is Visible    ${add_todo_locator.SAVE_BUTTON}    timeout=10s
    ${is_enabled}=    Run Keyword And Return Status    Element Should Be Enabled    ${add_todo_locator.SAVE_BUTTON}
    Should Be Equal    ${is_enabled}    ${False}
