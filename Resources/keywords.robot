*** Settings ***
Library           SeleniumLibrary
Variables         ../Variables/locators.py

*** Keywords ***
Open Browser and Login
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Input Text      ${USER_INPUT}    standard_user
    Input Text      ${PASS_INPUT}    secret_sauce
    Sleep    2s
    Click Element   ${LOGIN_BTN}
    Wait Until Element Is Visible    ${INVENTORY_CONTAINER}
    Log To Console    \n[INFO] Login Successful.

Login With Locked User
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Input Text      ${USER_INPUT}    locked_out_user
    Input Text      ${PASS_INPUT}    secret_sauce
    Sleep    2s
    Click Element   ${LOGIN_BTN}

Verify Login Error Message
    Wait Until Element Is Visible    ${ERROR_MSG}
    Element Should Contain    ${ERROR_MSG}    Sorry, this user has been locked out.
    Sleep    3s
    Log To Console    [INFO] Negative test passed: Error message displayed.

Perform Shopping Action
    Scroll Element Into View    ${ADD_CART_BTN}
    Sleep    2s
    Click Element    ${ADD_CART_BTN}
    Wait Until Element Is Visible    ${CART_BADGE}
    Sleep    2s
    Log To Console    [INFO] Item added to cart successfully.

Scroll To Bottom
    Scroll Element Into View    ${FOOTER_AREA}
    Sleep    3s
    Log To Console    [INFO] Scrolled to footer.