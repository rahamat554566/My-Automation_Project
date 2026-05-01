*** Settings ***
Library    SeleniumLibrary
Variables  ../Variables/locators.py

*** Keywords ***
Setup Browser And Open Site
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Wait Until Element Is Visible    ${DOMAIN_TAB}    timeout=15s

Execute Domain Search
    [Arguments]    ${search_term}
    Input Text    ${SEARCH_INPUT}    ${search_term}
    Click Button    ${SUBMIT_BTN}