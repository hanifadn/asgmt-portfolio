*** Settings ***
Library  SeleniumLibrary
Resource  ../keyword-defination-files/LandingPage.resource
Variables  ../locator/Locators.py

*** Keywords ***
Fill In Login Credentials
    [Arguments]  ${username}  ${password}
    Fill Username  ${username}
    Fill Password  ${password}

Fill Username
    [Arguments]  ${Username}
    Input Text  ${LOGIN_USER_INPUT}  ${Username}

Fill Password
    [Arguments]  ${Password}
    Input Text  ${LOGIN_PASSWORD_INPUT}  ${Password}

Click Login
     Click Button  ${LOGIN_BUTTON}

Login to Account
    [Arguments]  ${username}  ${password}
    Fill In Login Credentials  ${username}  ${password}
    Click Login
    Sleep  5 s