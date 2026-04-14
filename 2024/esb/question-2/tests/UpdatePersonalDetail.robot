*** Settings ***
Resource  ../resources/page-object/keyword-defination-files/Common.resource
Resource  ../resources/page-object/keyword-defination-files/LandingPage.resource
Resource  ../resources/page-object/keyword-defination-files/LogInPage.resource
Resource  ../resources/page-object/keyword-defination-files/HomePage.resource
Library  SeleniumLibrary
Variables  ../resources/page-object/locator/Locators.py
Variables  ../resources/page-object/test-data/TestData.py
Test Setup  Common.Begin Web Test
Test Teardown  Common.End Web Test

*** Test Cases ***
Update Personal Detail
    [Tags]  My Info
    LandingPage.Navigate to
    LogInPage.Login to Account  ${UserName}  ${Password}
    HomePage.Navigate to My Info Page
    Input Text  ${FIRST_NAME}  HANIF TEST
    Click Button  ${SAVE_PERSONAL_DETAIL_BUTTON}
