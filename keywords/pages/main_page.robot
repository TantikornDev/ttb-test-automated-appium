*** Keywords ***
Verify Main Screen Is Displayed
    Wait Until Element Is Visible    ${main_locator.FAB_ADD_TODO}    timeout=10s
    Element Should Be Visible    ${main_locator.FAB_ADD_TODO}

Click Add Todo FAB Button
    Wait Until Element Is Visible    ${main_locator.FAB_ADD_TODO}    timeout=10s
    Click Element    ${main_locator.FAB_ADD_TODO}
    Sleep    1s

Verify Todo Item Is Displayed
    [Arguments]    ${todo_text}
    ${locator}=    Set Variable    //*[@resource-id='${TODO_ITEM_TEXT}' and contains(@text, '${todo_text}')]
    Wait Until Element Is Visible    ${locator}    timeout=10s
    Element Should Be Visible    ${locator}

Click Todo Item By Text
    [Arguments]    ${todo_text}
    ${locator}=    Set Variable    //*[@resource-id='${TODO_ITEM_TEXT}' and contains(@text, '${todo_text}')]
    Wait Until Element Is Visible    ${locator}    timeout=10s
    Click Element    ${locator}
    Sleep    1s

Get Todo Items Count
    ${elements}=    Get WebElements    ${TODO_ITEM_TEXT}
    ${count}=    Get Length    ${elements}
    Return    ${count}

Verify Empty State Is Displayed
    Wait Until Element Is Visible    ${EMPTY_VIEW}    timeout=10s
    Element Should Be Visible    ${EMPTY_VIEW}

Swipe Todo Item Left By Text
    [Arguments]    ${todo_text}
    ${locator}=    Set Variable    //*[@resource-id='${TODO_ITEM_TEXT}' and contains(@text, '${todo_text}')]
    Wait Until Element Is Visible    ${locator}    timeout=10s
    ${element}=    Get WebElement    ${locator}
    ${parent_locator}=    Set Variable    ${locator}/ancestor::*[@resource-id='${TODO_ITEM_CARD}']
    Swipe Element Left    ${parent_locator}
    Sleep    1s

Verify Snackbar Is Displayed
    Wait Until Element Is Visible    ${main_locator.SNACKBAR_TEXT}    timeout=5s
    Element Should Be Visible    ${main_locator.SNACKBAR_TEXT}

Click Undo Button In Snackbar
    Wait Until Element Is Visible    ${main_locator.SNACKBAR_UNDO_BUTTON}    timeout=5s
    Click Element    ${main_locator.SNACKBAR_UNDO_BUTTON}
    Sleep    1s

Verify Todo Item Is Not Displayed
    [Arguments]    ${todo_text}
    ${locator}=    Set Variable    //*[@resource-id='${TODO_ITEM_TEXT}' and contains(@text, '${todo_text}')]
    ${is_visible}=    Run Keyword And Return Status    Element Should Be Visible    ${locator}
    Should Be Equal    ${is_visible}    ${False}

Open Menu
    Wait Until Element Is Visible    ${main_locator.MENU_BUTTON}    timeout=10s
    Click Element    ${main_locator.MENU_BUTTON}
    Sleep    1s

Click Settings Menu Item
    Wait Until Element Is Visible    ${main_locator.MENU_SETTINGS}    timeout=5s
    Click Element    ${main_locator.MENU_SETTINGS}
    Sleep    1s

Click About Menu Item
    Wait Until Element Is Visible    ${main_locator.MENU_ABOUT}    timeout=5s
    Click Element    ${main_locator.MENU_ABOUT}
    Sleep    1s

Scroll To Bottom Of Todo List
    Scroll Down
    Sleep    1s

Verify Todo Item Has Date
    [Arguments]    ${todo_text}
    ${text_locator}=    Set Variable    //*[@resource-id='${TODO_ITEM_TEXT}' and contains(@text, '${todo_text}')]
    Wait Until Element Is Visible    ${text_locator}    timeout=10s
    ${date_locator}=    Set Variable    ${text_locator}/ancestor::*[@resource-id='${TODO_ITEM_CARD}']//*[@resource-id='${TODO_ITEM_DATE}']
    Element Should Be Visible    ${date_locator}
