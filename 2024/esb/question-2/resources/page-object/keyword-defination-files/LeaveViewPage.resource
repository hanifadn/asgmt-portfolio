*** Settings ***
Library  SeleniumLibrary
Variables  ../locator/Locators.py
Variables  ../test-data/TestData.py

*** Keywords ***
Click Entitlements Menu
    Click Element  ${ENTITLEMENTS_MENU}

Click Add Entitlements Menu
    Click Element  ${ADD_ENTITLEMENTS_MENU}

Navigate to addLeaveEntitlement Page
    Click Entitlements Menu
    Click Add Entitlements Menu
    Sleep  5 s

Navigate To Apply Leave Page
    Click Element  ${LEAVE_MENU}
    Sleep  1
    Click Element  ${APPLY_LEAVE_LINK}
    Sleep  3

Navigate To My Leave Page
    Click Element  ${LEAVE_MENU}
    Sleep  1
    Click Element  ${MY_LEAVE_LINK}
    Sleep  3

Submit Apply Leave Request
    Wait Until Element Is Visible  ${LEAVE_TYPE_SELECT_TRIGGER}  10
    Click Element  ${LEAVE_TYPE_SELECT_TRIGGER}
    Sleep  0.5
    Wait Until Element Is Visible  ${LEAVE_TYPE_FIRST_OPTION}  5
    Click Element  ${LEAVE_TYPE_FIRST_OPTION}
    Sleep  0.5
    Input Text  ${FROM_DATE_APPLY}  ${ApplyLeaveFromDate}
    Input Text  ${TO_DATE_APPLY}  ${ApplyLeaveToDate}
    Click Element  ${APPLY_LEAVE_FORM_SUBMIT}
    Sleep  3

Cancel First Pending Leave Request
    Wait Until Element Is Visible  ${MY_LEAVE_CANCEL_BUTTON}  15
    Click Element  ${MY_LEAVE_CANCEL_BUTTON}
    Sleep  1
    Run Keyword And Ignore Error  Click Element  ${LEAVE_CANCEL_CONFIRM_BUTTON}
    Sleep  2
