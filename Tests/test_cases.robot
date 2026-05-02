*** Settings ***
Resource    ../Resources/keywords.robot
Variables   ../variables/locators.py
Test Setup      Start Browser Session
Test Teardown   Close Browser

*** Test Cases ***

Test Case 1: Verify Search After Dismissing Banner
    [Documentation]    Dismisses the 'No, Thanks' banner and performs a search for Watches.
    Search For Product    ${Watch}
    # This is where the verification belongs
    Verify Search Success    ${Watch}