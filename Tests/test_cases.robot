*** Settings ***
Resource    ../Resources/keywords.robot

*** Test Cases ***
Verify Network Solutions Search Functionality
    [Documentation]    Professional test to verify domain search
    Setup Browser And Open Site
    Execute Domain Search    my-new-test-domain-2026.com
    Capture Page Screenshot
    [Teardown]    Close Browser