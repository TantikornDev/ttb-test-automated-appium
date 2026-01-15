*** Settings ***
Library          AppiumLibrary
Library          DebugLibrary
Library          OperatingSystem
Library          BuiltIn

Resource         ${CURDIR}/../lib/appcommon.robot
Variables        ${CURDIR}/../settings/android_config.yaml

# Locators
Variables        ${CURDIR}/../locator/main_screen_locator.yaml
Variables        ${CURDIR}/../locator/add_todo_locator.yaml
Variables        ${CURDIR}/../locator/settings_locator.yaml
Variables        ${CURDIR}/../locator/about_locator.yaml

# Keywords: Feature
Resource         ${CURDIR}/../../keywords/features/todo_feature.robot
Resource         ${CURDIR}/../../keywords/features/settings_feature.robot

# Keywords: Page 
Resource         ${CURDIR}/../../keywords/pages/main_page.robot
Resource         ${CURDIR}/../../keywords/pages/add_todo_page.robot
Resource         ${CURDIR}/../../keywords/pages/settings_page.robot
Resource         ${CURDIR}/../../keywords/pages/about_page.robot
