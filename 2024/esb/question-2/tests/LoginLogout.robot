*** Settings ***
Resource  ../resources/page-object/keyword-defination-files/Common.resource
Resource  ../resources/page-object/keyword-defination-files/LandingPage.resource
Resource  ../resources/page-object/keyword-defination-files/LogInPage.resource
Resource  ../resources/page-object/keyword-defination-files/HomePage.resource
Variables  ../resources/page-object/test-data/TestData.py
Test Setup  Common.Begin Web Test
Test Teardown  Common.End Web Test

*** Test Cases ***
Valid users should be able to login to account and Logout
    [Tags]  Login and Logout
    LandingPage.Navigate to
    LogInPage.Login to Account  ${UserName}  ${Password}
    HomePage.Logout Account
