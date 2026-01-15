*** Keywords ***
Verify Settings Screen Is Displayed
    Wait Until Element Is Visible    ${settings_locator.SETTINGS_TOOLBAR}    timeout=10s
    Element Should Be Visible    ${settings_locator.SETTINGS_TOOLBAR}

Click Theme Preference
    Wait Until Element Is Visible    ${settings_locator.THEME_PREFERENCE}    timeout=10s
    Click Element    ${settings_locator.THEME_PREFERENCE}
    Sleep    1s

Verify Theme Dialog Is Displayed
    Wait Until Element Is Visible    ${settings_locator.THEME_DIALOG_TITLE}    timeout=5s
    Element Should Be Visible    ${settings_locator.THEME_DIALOG_TITLE}

Select Light Theme
    Wait Until Element Is Visible    ${settings_locator.THEME_LIGHT_OPTION}    timeout=5s
    Click Element    ${settings_locator.THEME_LIGHT_OPTION}
    Sleep    2s

Select Dark Theme
    Wait Until Element Is Visible    ${settings_locator.THEME_DARK_OPTION}    timeout=5s
    Click Element    ${settings_locator.THEME_DARK_OPTION}
    Sleep    2s

Click Back Button
    Wait Until Element Is Visible    ${settings_locator.SETTINGS_BACK_BUTTON}    timeout=10s
    Click Element    ${settings_locator.SETTINGS_BACK_BUTTON}
    Sleep    1s

Click Notification Preference
    Wait Until Element Is Visible    ${settings_locator.NOTIFICATION_PREFERENCE}    timeout=10s
    Click Element    ${settings_locator.NOTIFICATION_PREFERENCE}
    Sleep    1s

Toggle Notification Switch
    Wait Until Element Is Visible    ${settings_locator.NOTIFICATION_SWITCH}    timeout=10s
    Click Element    ${settings_locator.NOTIFICATION_SWITCH}
    Sleep    1s

Verify Notification Switch Is Enabled
    Wait Until Element Is Visible    ${settings_locator.NOTIFICATION_SWITCH}    timeout=10s
    ${is_checked}=    Run Keyword And Return Status    Element Attribute Should Match    ${settings_locator.NOTIFICATION_SWITCH}    checked    true
    Should Be True    ${is_checked}

Verify Notification Switch Is Disabled
    Wait Until Element Is Visible    ${settings_locator.NOTIFICATION_SWITCH}    timeout=10s
    ${is_checked}=    Run Keyword And Return Status    Element Attribute Should Match    ${settings_locator.NOTIFICATION_SWITCH}    checked    false
    Should Be True    ${is_checked}
