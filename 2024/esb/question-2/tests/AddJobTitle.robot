*** Settings ***
Resource  ../resources/page-object/keyword-defination-files/Common.resource
Resource  ../resources/page-object/keyword-defination-files/LandingPage.resource
Resource  ../resources/page-object/keyword-defination-files/LogInPage.resource
Resource  ../resources/page-object/keyword-defination-files/HomePage.resource
Resource  ../resources/page-object/keyword-defination-files/ViewSystemUsersPage.resource
Resource  ../resources/page-object/keyword-defination-files/ViewJobTitleList.resource
Variables  ../resources/page-object/test-data/TestData.py
Test Setup  Common.Begin Web Test
Test Teardown  Common.End Web Test

*** Test Cases ***
Add Job Title
    [Tags]  Admin
    LandingPage.Navigate to
    LogInPage.Login to Account  ${UserName}  ${Password}
    HomePage.Navigate to ViewSystemUsersPage Page
    ViewSystemUsersPage.Navigate To Job Titles Page
    ViewJobTitleList.Navigate to Job Title Form
    ViewJobTitleList.Fill In Job Title Form
