*** Settings ***
Library  SeleniumLibrary
Variables  ../locator/Locators.py
Variables  ../test-data/TestData.py

*** Keywords ***
Fill In Entitlement Form
    [Arguments]  ${LeaveType}
    Fill Employee Name
    Sleep  5 s
    Select Employee
    Fill Leave Type  ${LeaveType}
    Fill Entitlement

Fill Employee Name
    ${TEXT_USERNAME}  Get Text  ${USERNAME_TEXT}
    Input Text  ${EMPLOYEE_NAME}  ${TEXT_USERNAME}

Fill Leave Type
    [Arguments]  ${LeaveType}
    Select From List By Value  ${LEAVE_TYPE}  ${LeaveType}

Select Employee
    Click Element  ${SELECT_EMPLOYEE}

Fill Entitlement
    Input Text  ${ENTITLEMENT_VALUE}  10

Click Save Button
    Click Button  ${SAVE_BUTTON}

CLick Save Button
    Click Save Button


