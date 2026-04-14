*** Settings ***
Library  SeleniumLibrary
Variables  ../locator/Locators.py

*** Keywords ***
Click Job Menu
    Click Element  ${JOB_MENU}

Click Job Titles Menu
    Click Element  ${JOB_TITLES_MENU}

Navigate To Job Titles Page
    Click Job Menu
    Click Job Titles Menu
    Sleep  3 s