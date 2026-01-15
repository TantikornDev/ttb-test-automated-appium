*** Keywords ***
Verify About Screen Is Displayed
    Wait Until Element Is Visible    ${about_locator.ABOUT_TOOLBAR}    timeout=10s
    Element Should Be Visible    ${about_locator.ABOUT_TOOLBAR}

Verify App Name Is Displayed
    ${is_visible}=    Run Keyword And Return Status    Element Should Be Visible    ${about_locator.APP_NAME}
    Should Be True    ${is_visible}

Verify Version Info Is Displayed
    ${is_visible}=    Run Keyword And Return Status    Element Should Be Visible    ${about_locator.APP_VERSION}
    Should Be True    ${is_visible}

Click Back Button
    Wait Until Element Is Visible    ${about_locator.ABOUT_BACK_BUTTON}    timeout=10s
    Click Element    ${about_locator.ABOUT_BACK_BUTTON}
    Sleep    1s

Scroll Down In About Screen
    Scroll Down
    Sleep    1s
