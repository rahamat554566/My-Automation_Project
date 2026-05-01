*** Settings ***
Resource          ../Resources/keywords.robot
Variables         ../Variables/locators.py
Test Teardown     Close Browser

*** Test Cases ***

Test Case 1: Negative Login Test
    [Documentation]    Check if the system correctly blocks a locked-out user.
    Login With Locked User
    Verify Login Error Message

Test Case 2: Positive Login and Header Check
    [Documentation]    Verify successful login and UI elements.
    Open Browser and Login
    Page Should Contain Element    ${ITEM_NAME}

Test Case 3: Add to Cart and Scroll
    [Documentation]    Perform a real user flow: Add to cart and then check the footer.
    Open Browser and Login
    Perform Shopping Action
    Scroll To Bottom