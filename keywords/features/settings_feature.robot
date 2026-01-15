*** Keywords ***
Open Settings Screen
    main_page.Open Menu
    main_page.Click Settings Menu Item
    settings_page.Verify Settings Screen Is Displayed

Change Theme To Light
    User Opens Settings Screen
    settings_page.Click Theme Preference
    settings_page.Verify Theme Dialog Is Displayed
    settings_page.Select Light Theme
    settings_page.Click Back Button
    main_page.Verify Main Screen Is Displayed

Change Theme To Dark
    User Opens Settings Screen
    settings_page.Click Theme Preference
    settings_page.Verify Theme Dialog Is Displayed
    settings_page.Select Dark Theme
    settings_page.Click Back Button
    main_page.Verify Main Screen Is Displayed

Return From Settings To Main
    settings_page.Click Back Button
    main_page.Verify Main Screen Is Displayed
