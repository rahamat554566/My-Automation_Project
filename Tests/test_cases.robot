*** Settings ***
Resource    ../Resources/keywords.robot
Variables   ../variables/locators.py
Test Setup      Start Browser Session
Test Teardown   Close Browser

*** Test Cases ***

Test Case 1: Verify Search After Dismissing Banner
    [Documentation]    automate Tatacliq web and performs a search for Watches.
    Search For Product    ${Watch}
    Verify Search Success    ${Watch}