*** Settings ***
Documentation    Test of Jardeen application
Library    SeleniumLibrary

*** Variables ***

${url}    localhost:8085
${browser}    firefox

&{adminLogin}    user=admin    password=admin

${shortSleep}    0.5
${longSleep}    2

${controlWelcomePage}    //*[@id="informations"]

${linkLocator}
${expectedElement}


*** Keywords ***
Open Browser To Welcome Page
    Open Browser    ${url}    ${browser}
    Maximize Browser Window
    Wait Until Page Contains Element   ${controlWelcomePage}
    Sleep    ${shortSleep}

Navigate To Page
    [Arguments]    ${linkLocator}    ${expectedElement}
    Click Element    ${linkLocator}
    Wait Until Element Is Visible    ${expectedElement}    ${longSleep}
    Page Should Contain Element    ${expectedElement}
    Sleep    ${longSleep}


End Of Test And Close Browser
    Close Browser

Check Multiple Elements Are Present
    [Arguments]    @{elementLocators}
    FOR    ${locator}    IN    @{elementLocators}
        Log    Tentative de trouver l'élément: ${locator}
        Wait Until Page Contains Element    ${locator}    2
        Page Should Contain Element    ${locator}
    END

Login
    [Arguments]    ${login}    ${password}
    Input Text    id=loginInput    ${login}
    Input Text    id=passwordInput    ${password}
    Click Button    id=connectionButton
    Wait Until Page Contains Element    //h2[.="Les actualités de l'association..."]