*** Settings ***
Library  SeleniumLibrary
Variables  ../test-data/TestData.py

*** Keywords ***
Navigate to
    Go to  ${BASE_URL}
    Sleep  5 s