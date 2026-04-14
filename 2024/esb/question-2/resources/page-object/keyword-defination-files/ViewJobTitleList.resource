*** Settings ***
Library  SeleniumLibrary
Variables  ../locator/Locators.py

*** Keywords ***
Navigate to Job Title Form
    Click Element  ${ADD_BUTTON}

Fill In Job Title Form
    ${unique_title}=  Evaluate  'QA-JOB-' + str(int(__import__('time').time()))
    Input Text  ${JOB_TITLE}  ${unique_title}
    Click Button  ${SAVE_BUTTON}