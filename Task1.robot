*** Settings ***
Documentation  handling dropdowns
Library  SeleniumLibrary
*** Variables ***
${url}  https://testautomationpractice.blogspot.com/
*** Test Cases ***
Handling dropdown
    Open Browser  ${url}  chrome
    Maximize Browser Window
    Sleep    1s
    Scroll Element Into View    xpath=//label[text()="Colors:"]
    Page Should Contain List    id=colors
    @{options}=  Get List Items    id=colors
    Log To Console    ${options}
    Select From List By Value  id=colors  yellow
    Sleep    2s
    Select From List By Value  id=colors  white
    Sleep    2s
    @{select_option}=  Get Selected List Values    id=colors
    Log To Console    ${select_option}
    List Selection Should Be    id=colors  yellow  white
    Sleep    3s
    Close Browser
