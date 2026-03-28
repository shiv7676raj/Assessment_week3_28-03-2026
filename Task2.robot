*** Settings ***
Library  SeleniumLibrary
*** Variables ***
${url}  https://www.myntra.com/
*** Test Cases ***
myntra women section
    Open Browser  ${url}  chrome
    Maximize Browser Window
    Sleep  1s
    Mouse Over  xpath=//a[@data-group='women']
    Click Element  xpath=//a[text()='Lehenga Cholis']
    Sleep  5s
    Execute JavaScript  window.scrollTo(0,600)
    Sleep    5s
    Wait Until Element Is Visible    xpath=//span[text()="Color"]
    Sleep    5s
    Click Element  xpath=//input[@value='Blue']/following-sibling::div
    Sleep  2s
    ${product}=  Get Text  xpath=//ul[@class='results-base']//li[4]//h4[1]
    Log To Console  ${product}
    Close Browser