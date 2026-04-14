*** Settings ***
Documentation    PARKEE Technical Test — OrangeHRM demo (see project PDF for full brief).
Library          SeleniumLibrary
Library          ../resources/lib/utils.py
Resource         ../resources/common/keyword_common.resource
Resource         ../resources/module/landing-page/keyword_LandingPage.resource
Resource         ../resources/module/add-user-page/keyword_AddUserPage.resource
Resource         ../resources/module/pay-grades-page/keyword_PayGradesPage.resource
Test Setup       keyword_common.Begin Web Test
Test Teardown    keyword_common.End Web Test

*** Test Cases ***
Parkee Web Automation Admin User And Pay Grade USD
    [Documentation]
    [Tags]    OrangeHRM    Parkee    TechnicalTest
    Navigate to Landing Page
    Login to Account                        ${UserName}             ${Password}
    Navigate to Admin Page
    Click Add User Button
    Select Input From Dropdown              ${role_dropdown}        ${admin_role}
    Select Input From Dropdown              ${status_dropdown}      ${enable_status}
    Input Employee Name
    ${NewUser}=                             Generate Username
    ${NewPassword}=                         Generate Password
    Input username                          ${username_input}       ${NewUser}
    Input password                          ${password_input}       ${NewPassword}
    Retype Password                         ${confirmPassword_input}    ${NewPassword}
    Click Submit Button
    Sleep    7s
    Search username                         ${username_search}      ${NewUser}    ${search_btn}
    Verify Add User                         ${NewUser}
    Logout Account
    Navigate to Landing Page
    Login to Account                        ${NewUser}              ${NewPassword}
    Navigate to Admin Page
    Navigate to PayGradesPage
    Click Add Pay Grade Button
    Fill in Name of Pay Grade               ${NewUser}
    Click Add Currencies
    Fill in Currencies Detail               ${USD_Currency}         10000    20000
    Sleep    7s
    Verify Save Salary Success
