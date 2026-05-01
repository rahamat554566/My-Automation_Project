*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${BROWSER}        chrome
${URL}            https://www.networksolutions.com/
${TIMEOUT}        15s

*** Test Cases ***
Complete Web Elements Automation
    [Documentation]    Test case to verify tabs, scrolling, and page elements.
    Open Browser       ${URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Speed    0.5 seconds

    # 1. Verify Page Loaded and Header is Visible
    Wait Until Element Is Visible    tag=header    timeout=${TIMEOUT}
    Log To Console    Header verified.

    # 2. Interact with the Domains Tab
    # Finding the Domains link in the navigation menu
    Wait Until Element Is Visible    xpath=//a[contains(text(), 'Domains')]    timeout=${TIMEOUT}
    Click Element                    xpath=//a[contains(text(), 'Domains')]
    Log To Console    Clicked Domains tab.

    # 3. Check another tab (e.g., Website or Email)
    Wait Until Element Is Visible    xpath=//a[contains(text(), 'Website')]    timeout=${TIMEOUT}
    Click Element                    xpath=//a[contains(text(), 'Website')]
    Log To Console    Verified and clicked Website tab.

    # 4. Scroll the Main Page
    # Scrolling to the middle and then the bottom
    Execute Javascript    window.scrollTo(0, 1500)
    Sleep    1s
    Execute Javascript    window.scrollTo(0, document.body.scrollHeight)
    Log To Console    Page scroll complete.

    # 5. Verify Footer
    Wait Until Element Is Visible    tag=footer    timeout=${TIMEOUT}
    Page Should Contain Element      tag=footer
    Log To Console    Footer verified.

    # 6. Verify Specific Element Visibility (e.g., a "Get Started" button)
    # Using a scroll-to-element approach
    Wait Until Element Is Visible    xpath=//button | //a[contains(@class, 'button')]    timeout=${TIMEOUT}
    Scroll Element Into View         xpath=//footer
    
    # Take a final screenshot for your Jenkins report
    Capture Page Screenshot    full_page_verification.png

    [Teardown]    Close Browser