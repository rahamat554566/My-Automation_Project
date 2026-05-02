*** Settings ***
Library    SeleniumLibrary
Variables  ../variables/locators.py

*** Keywords ***
Start Browser Session
    [Documentation]    Opens browser and handles initial setup.
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Wait Until Element Is Visible    ${HEADER_LOGO}    timeout=15s
    Dismiss Notification Banner

Dismiss Notification Banner
    [Documentation]    Checks if the MoEngage banner is visible before clicking.
    Sleep    3s
    ${is_visible}=    Run Keyword And Return Status    Element Should Be Visible    ${NO_THANKS_BUTTON}    timeout=5s
    Run Keyword If    ${is_visible}    Click Element    ${NO_THANKS_BUTTON}
    ...    ELSE    Log To Console    Banner not detected, continuing...

Search For Product
    [Arguments]    ${product_name}
    [Documentation]    Inputs search term and presses the defined ENTER key.
    Wait Until Element Is Visible    ${SEARCH_INPUT}    timeout=10s
    Input Text    ${SEARCH_INPUT}    ${product_name}
    Press Keys    ${SEARCH_INPUT}    ${ENTER_KEY}
    Sleep    3s

Verify Search Success
    [Arguments]    ${expected_term}
    [Documentation]    Verifies that the URL and product grid have updated.
    Wait Until Location Contains    ${expected_term}    timeout=15s
    Wait Until Element Is Visible    ${PRODUCT_RESULT_text}    timeout=10s