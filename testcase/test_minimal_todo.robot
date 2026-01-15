*** Settings ***
Documentation    Test cases for Minimal-Todo mobile application
Resource         ${CURDIR}/../resources/import/import.robot
Variables        ${CURDIR}/../resources/testdata/testdata.yaml

Suite Setup      Open Mobile Application    ${APPIUM_SERVER}    ${PLATFORM_NAME}    ${PLATFORM_VERSION}    ${DEVICE_NAME}    ${APP_PACKAGE}    ${APP_ACTIVITY}    ${AUTOMATION_NAME}
Suite Teardown   Close Mobile Application

*** Test Cases ***
TC_01: Launch Application Successfully
    [Tags]    TC_01    regression
    main_page.Verify Main Screen Is Displayed

TC_02: Add New Todo Item Using FAB Button
    [Tags]    TC_02    regression
    todo_feature.Create New Todo With Title Only    ${TODO_TITLE_1}
    todo_feature.Verify Todo Exists    ${TODO_TITLE_1}

TC_03: Create Todo with Title and Description
    [Tags]    TC_03    regression
    todo_feature.Create New Todo    ${TODO_TITLE_2}    ${TODO_DESC_2}
    todo_feature.Verify Todo Exists    ${TODO_TITLE_2}

TC_04: View Todo Item Details
    [Tags]    TC_04    regression
    todo_feature.Create New Todo    ${TODO_TITLE_3}    ${TODO_DESC_3}
    todo_feature.Open Todo For Editing    ${TODO_TITLE_3}
    add_todo_page.Verify Todo Title Equals    ${TODO_TITLE_3}
    add_todo_page.Verify Todo Description Equals    ${TODO_DESC_3}
    add_todo_page.Click Back Button
    main_page.Verify Main Screen Is Displayed

TC_05: Edit Existing Todo Item
    [Tags]    TC_05    regression
    todo_feature.Create New Todo    Original Title    Original Description
    todo_feature.Edit Existing Todo    Original Title    ${EDIT_TODO_TITLE}    ${EDIT_TODO_DESC}
    todo_feature.Verify Todo Exists    ${EDIT_TODO_TITLE}
    todo_feature.Verify Todo Does Not Exist    Original Title

TC_06: Delete Todo Item by Swipe
    [Tags]    TC_06    regression
    todo_feature.Create New Todo With Title Only    Todo to Delete
    todo_feature.Verify Todo Exists    Todo to Delete
    todo_feature.Delete Todo By Swipe    Todo to Delete
    main_page.Verify Snackbar Is Displayed
    Sleep    3s
    todo_feature.Verify Todo Does Not Exist    Todo to Delete

TC_07: Undo Delete Todo Item
    [Tags]    TC_07    regression
    todo_feature.Create New Todo With Title Only    Todo to Undo Delete
    todo_feature.Verify Todo Exists    Todo to Undo Delete
    todo_feature.Delete Todo By Swipe    Todo to Undo Delete
    todo_feature.Undo Todo Deletion
    todo_feature.Verify Todo Exists    Todo to Undo Delete

TC_08: Cancel Adding New Todo
    [Tags]    TC_08    regression
    ${initial_count}=    main_page.Get Todo Items Count
    main_page.Click Add Todo FAB Button
    add_todo_page.Verify Add Todo Screen Is Displayed
    add_todo_page.Enter Todo Title    Cancelled Todo
    add_todo_page.Enter Todo Description    This should not be saved
    add_todo_page.Click Back Button
    main_page.Verify Main Screen Is Displayed
    ${final_count}=    main_page.Get Todo Items Count
    Should Be Equal As Numbers    ${initial_count}    ${final_count}

TC_09: Create Todo with Reminder Date and Time
    [Tags]    TC_09    regression
    todo_feature.Create Todo With Reminder    ${TODO_TITLE_4}    ${TODO_DESC_4}
    todo_feature.Verify Todo Exists    ${TODO_TITLE_4}
    main_page.Verify Todo Item Has Date    ${TODO_TITLE_4}

TC_10: Verify Multiple Todos Display Correctly
    [Tags]    TC_10    regression
    ${initial_count}=    main_page.Get Todo Items Count
    todo_feature.Create New Todo With Title Only    First Todo
    todo_feature.Create New Todo With Title Only    Second Todo
    todo_feature.Create New Todo With Title Only    Third Todo

    ${final_count}=    main_page.Get Todo Items Count
    ${expected_count}=    Evaluate    ${initial_count} + 3
    Should Be Equal As Numbers    ${final_count}    ${expected_count}
    todo_feature.Verify Todo Exists    First Todo
    todo_feature.Verify Todo Exists    Second Todo
    todo_feature.Verify Todo Exists    Third Todo

TC_11: Access Settings Screen
    [Tags]    TC_11    regression
    settings_feature.Open Settings Screen
    settings_feature.Return From Settings To Main

TC_12: Switch to Dark Theme
    [Tags]    TC_12    regression    
    settings_feature.Change Theme To Dark

TC_13: Switch to Light Theme
    [Tags]    TC_13    regression
    settings_feature.Change Theme To Light

TC_14: Access About Screen
    [Tags]    TC_14    regression
    main_page.Open Menu
    main_page.Click About Menu Item
    about_page.Verify About Screen Is Displayed
    about_page.Click Back Button
    main_page.Verify Main Screen Is Displayed

TC_15: Navigate Back from Add Todo Screen
    [Tags]    TC_15    regression
    main_page.Click Add Todo FAB Button
    add_todo_page.Verify Add Todo Screen Is Displayed
    add_todo_page.Click Back Button
    main_page.Verify Main Screen Is Displayed
