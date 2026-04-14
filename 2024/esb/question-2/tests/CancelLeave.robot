*** Settings ***
Resource  ../resources/page-object/keyword-defination-files/Common.resource
Resource  ../resources/page-object/keyword-defination-files/LandingPage.resource
Resource  ../resources/page-object/keyword-defination-files/LogInPage.resource
Resource  ../resources/page-object/keyword-defination-files/LeaveViewPage.resource
Variables  ../resources/page-object/test-data/TestData.py
Test Setup  Common.Begin Web Test
Test Teardown  Common.End Web Test

*** Test Cases ***
Cancel Leave
    [Tags]  Leave
    LandingPage.Navigate to
    LogInPage.Login to Account  ${UserName}  ${Password}
    LeaveViewPage.Navigate To Apply Leave Page
    LeaveViewPage.Submit Apply Leave Request
    LeaveViewPage.Navigate To My Leave Page
    LeaveViewPage.Cancel First Pending Leave Request
