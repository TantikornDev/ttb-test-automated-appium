*** Keywords ***
Create New Todo
    [Arguments]    ${title}    ${description}=${EMPTY}
    main_page.Click Add Todo FAB Button
    add_todo_page.Verify Add Todo Screen Is Displayed
    add_todo_page.Enter Todo Title    ${title}
    Run Keyword If    '${description}' != '${EMPTY}'    add_todo_page.Enter Todo Description    ${description}
    add_todo_page.Hide Keyboard
    add_todo_page.Click Save Button
    main_page.Verify Main Screen Is Displayed

Create New Todo With Title Only
    [Arguments]    ${title}
    main_page.Click Add Todo FAB Button
    add_todo_page.Verify Add Todo Screen Is Displayed
    add_todo_page.Enter Todo Title    ${title}
    add_todo_page.Hide Keyboard
    add_todo_page.Click Save Button
    main_page.Verify Main Screen Is Displayed

Edit Existing Todo
    [Arguments]    ${original_title}    ${new_title}    ${new_description}=${EMPTY}
    main_page.Click Todo Item By Text    ${original_title}
    add_todo_page.Verify Edit Todo Screen Is Displayed
    add_todo_page.Enter Todo Title    ${new_title}
    Run Keyword If    '${new_description}' != '${EMPTY}'    add_todo_page.Enter Todo Description    ${new_description}
    add_todo_page.Hide Keyboard
    add_todo_page.Click Save Button
    main_page.Verify Main Screen Is Displayed

Delete Todo By Swipe
    [Arguments]    ${todo_title}
    main_page.Swipe Todo Item Left By Text    ${todo_title}

Undo Todo Deletion
    main_page.Verify Snackbar Is Displayed
    main_page.Click Undo Button In Snackbar

Cancel Adding New Todo
    main_page.Click Add Todo FAB Button
    add_todo_page.Verify Add Todo Screen Is Displayed
    add_todo_page.Click Back Button
    main_page.Verify Main Screen Is Displayed

Create Todo With Reminder
    [Arguments]    ${title}    ${description}=${EMPTY}
    main_page.Click Add Todo FAB Button
    add_todo_page.Verify Add Todo Screen Is Displayed
    add_todo_page.Enter Todo Title    ${title}
    Run Keyword If    '${description}' != '${EMPTY}'    add_todo_page.Enter Todo Description    ${description}
    add_todo_page.Hide Keyboard
    add_todo_page.Enable Reminder Switch
    add_todo_page.Click Date Button
    add_todo_page.Verify Date Picker Is Displayed
    add_todo_page.Click Date Picker OK Button
    add_todo_page.Verify Date Text Is Displayed
    add_todo_page.Click Time Button
    add_todo_page.Verify Time Picker Is Displayed
    add_todo_page.Click Time Picker OK Button
    add_todo_page.Verify Time Text Is Displayed
    add_todo_page.Click Save Button
    main_page.Verify Main Screen Is Displayed

Verify Todo Exists
    [Arguments]    ${todo_title}
    main_page.Verify Todo Item Is Displayed    ${todo_title}

Verify Todo Does Not Exist
    [Arguments]    ${todo_title}
    main_page.Verify Todo Item Is Not Displayed    ${todo_title}

Verify Todo Count
    [Arguments]    ${expected_count}
    ${actual_count}=    main_page.Get Todo Items Count
    Should Be Equal As Numbers    ${actual_count}    ${expected_count}

Open Todo For Editing
    [Arguments]    ${todo_title}
    main_page.Click Todo Item By Text    ${todo_title}
    add_todo_page.Verify Edit Todo Screen Is Displayed

Save Empty Todo
    main_page.Click Add Todo FAB Button
    add_todo_page.Verify Add Todo Screen Is Displayed
    add_todo_page.Clear Todo Title
    add_todo_page.Click Save Button
