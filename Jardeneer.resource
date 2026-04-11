*** Settings ***
Documentation    Automation test script for Jardeneer.
Library         SeleniumLibrary
Library          DateTime



*** Variables ***
${ValidateXPATH}    //div[@id="plotsToValidate"]
${longSleep}    2
${shortSleep}    0.5
${controlWelcomePage}    //*[@id="informations"]    

*** Keywords ***
Open Browser To Jardeneer
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window


End of test and close browser
    Sleep    3
    Close Browser

Login To Jardeneer
    [Arguments]    ${USERNAME}    ${PASSWORD}
    Click Element    xpath=//a[@href="connection.html"]
    Wait Until Element Is Enabled    id=loginInput     5s
    Input Text        id=loginInput    ${USERNAME}
    Input Password    id=passwordInput    ${PASSWORD}
    Sleep    2
    Click Button    id=connectionButton

Login To Jardeneer Invalid
    [Arguments]    ${USERNAME}    ${PASSWORD}
    Click Element    xpath=//a[@href="connection.html"]
    Wait Until Element Is Enabled    id=loginInput     5s
    Input Text        id=loginInput    ${USERNAME}
    Input Password    id=passwordInput    ${PASSWORD}
    Sleep    2
    Click Button    id=connectionButton
    Wait Until Page Contains Element    id=messageLabel   5s
    Element Should Contain    id=messageLabel    Identifiant et/ou mot de passe incorrect(s).

Navigate to Member page
    Click Element    xpath=//a[@href="jardeeners.html"]
    Wait Until Page Contains Element    xpath=/html/body/article/div[2]/div[2]    5s
    Element Should Contain    xpath=/html/body/article/div[2]/div[2]    - Les débutants -
    Element Should Contain    xpath=/html/body/article/div[2]/div[2]    - Les confirmés -
    Element Should Contain    xpath=/html/body/article/div[2]/div[2]    - Les experts -

No suppress button for admin
    Element Should Be Enabled    id=validated
    

Navigate to Member page for validated user
    [Arguments]    ${Prénom}    ${Nom}    ${Genre}    ${Date}    ${Adresse}    ${Ville}    ${Code postal}    ${Téléphone}    ${email}    ${Niveau}
    Click Element    xpath=//a[@href="jardeeners.html"]
    Wait Until Page Contains Element    id=jardeenersToValidate    5s
    Element Should Contain    xpath=/html/body/article/div[2]/div[3]/div/h2    Inscriptions à valider...
    Sleep    2
    Element Attribute Value Should Be    xpath=//div[@id="jardeenersToValidate"]/div/div[@id=5]/form/p/input[@id="firstNameInput"]   value    ${Prénom}
    Element Attribute Value Should Be    xpath=//div[@id="jardeenersToValidate"]/div/div[@id=5]/form/p/input[@id="lastNameInput"]    value    ${Nom}
    Select From List By Value    xpath=//div[@id="jardeenersToValidate"]/div/div[@id=5]/form/p/select[@id="genderSelect"]    ${Genre}
    Element Attribute Value Should Be    xpath=//div[@id="jardeenersToValidate"]/div/div[@id=5]/form/p/input[@id="birthdateInput"]    value    ${Date}
    Element Attribute Value Should Be    xpath=//div[@id="jardeenersToValidate"]/div/div[@id=5]/form/p/input[@id="addressInput"]    value    ${Adresse}
    Element Attribute Value Should Be    xpath=//div[@id="jardeenersToValidate"]/div/div[@id=5]/form/p/input[@id="cityInput"]    value    ${Ville}
    Element Attribute Value Should Be    xpath=//div[@id="jardeenersToValidate"]/div/div[@id=5]/form/p/input[@id="zipCodeInput"]    value    ${Code postal}
    Element Attribute Value Should Be    xpath=//div[@id="jardeenersToValidate"]/div/div[@id=5]/form/p/input[@id="phoneNumberInput"]    value    ${Téléphone}
    Element Attribute Value Should Be    xpath=//div[@id="jardeenersToValidate"]/div/div[@id=5]/form/p/input[@id="emailInput"]    value    ${email}
    Select From List By Value    xpath=//div[@id="jardeenersToValidate"]/div/div[@id=5]/form/p/select[@id="skillSelect"]    ${Niveau}

    Sleep    2
    Click Button    id=validateButton

Navigate to my space
    [Arguments]    ${Prénom}    ${Nom}    ${Genre}    ${Date}    ${Adresse}    ${Ville}    ${Code postal}    ${Téléphone}    ${email}    ${Niveau}
    Click Element    xpath=//a[@href="space.html"]
    Wait Until Page Contains Element    id=validated    5s
    Element Attribute Value Should Be    id=firstNameInput    value    ${Prénom}
    Element Attribute Value Should Be    id=lastNameInput    value    ${Nom}
    Select From List By Value    id=genderSelect    ${Genre}
    Element Attribute Value Should Be    id=birthdateInput    value    ${Date}
    Element Attribute Value Should Be    id=addressInput    value    ${Adresse}
    Element Attribute Value Should Be    id=cityInput    value    ${Ville}
    Element Attribute Value Should Be    id=zipCodeInput    value    ${Code postal}
    Element Attribute Value Should Be    id=phoneNumberInput    value    ${Téléphone}
    Element Attribute Value Should Be    id=emailInput    value    ${email}
    Select From List By Value    id=skillSelect    ${Niveau}

Register to Jardeneer
    [Arguments]    ${user}    ${password}    ${Prénom}    ${Nom}    ${Genre}    ${Date}    ${Adresse}    ${Ville}    ${Code postal}    ${Téléphone}    ${email}    ${Niveau}    ${role}
    Click Element    xpath=//a[@href="registration.html"]
    Wait Until Page Contains Element    id=registrationForm    5s
    Input Text    id=loginInput    ${user}
    Input Text    id=passwordInput    ${password}
    Input Text    id=firstNameInput    ${Prénom}
    Input Text    id=lastNameInput    ${Nom}
    Select From List By Value    id=genderSelect    ${Genre}
    Input Text    id=birthdateInput    ${Date}
    Input Text    id=addressInput    ${Adresse}
    Input Text    id=cityInput    ${Ville}
    Input Text    id=zipCodeInput    ${Code postal}
    Input Text    id=phoneNumberInput    ${Téléphone}
    Input Text    id=emailInput    ${email}
    Select From List By Value    id=skillSelect    ${Niveau}
    Select From List By Value    id=roleSelect    ${role}
    Sleep    2
    Click Button    id=registrationButton
    Wait Until Page Contains Element    //p[contains(text(), "Votre inscription est désormais en attente de validation")]    5s
    Element Should Contain    //p[contains(text(), "Votre inscription est désormais en attente de validation")]    Votre inscription est désormais en attente de validation

Check Multiple Elements Are Present
    [Arguments]    @{elementLocators}
    FOR    ${locator}    IN    @{elementLocators}
        Log    Tentative de trouver l'élément: ${locator}
        Wait Until Page Contains Element    ${locator}    2
        Page Should Contain Element    ${locator}
    END

Navigate To Page
    [Arguments]    ${linkLocator}    ${expectedElement}
    Click Element    ${linkLocator}
    Wait Until Element Is Visible    ${expectedElement}    ${longSleep}
    Page Should Contain Element    ${expectedElement}
    Sleep    ${longSleep}

Refresh Page Until Page Contains Element
    [Arguments]    ${xpath}
    ${Reload}=  Run Keyword And Return Status  Page Should Contain Element  ${xpath}
    WHILE    ${Reload} != ${TRUE}
        ${Reload}=  Run Keyword And Return Status  Page Should Contain Element  ${xpath}
    END

Acceder a la page Parcelle
    Click Element    xpath=//a[@href="plots.html"]
    Wait Until Page Contains Element    id=validated    5s
    Element Should Be Enabled    id=nameInput    
    Element Should Be Enabled    id=addressInput
    Element Should Be Enabled    id=zipCodeInput
    Element Should Be Enabled    id=cityInput
    Element Should Be Enabled    id=widthInput
    Element Should Be Enabled    id=lengthInput

Creer une parcelle avec des champs remplis
    Click Element    xpath=//a[@href="plots.html"]
    Wait Until Page Contains Element    id=validated    5s
    Input Text    id=nameInput    Parcelle Test
    Input Text    id=addressInput    10 rue de la paix
    Input Text    id=zipCodeInput    69000
    Input Text    id=cityInput    Lyon
    Input Text    id=widthInput    5
    Input Text    id=lengthInput   10
    Sleep    2
    Click Button    id=addPlotButton

Suppresion de la parcelle mis a disposition
    [Arguments]    ${Prénom}    ${Nom}
    Click Element    xpath=//a[@href="plots.html"]
    Wait Until Page Contains Element    id=plotsToValidate    5s
    Element Should Contain    xpath=//div[@id="plotsToValidate"]    ${Prénom} ${Nom}
    Click Element    xpath=//div[@id="plotsToValidate"]//div[.//p[contains(., "${Prénom} ${Nom}")]]//input[@name="deleteNonValidatedPlotButton"]
    Sleep    2
    Element Should Not Contain    xpath=//div[@id="plotsToValidate"]    ${Prénom} ${Nom}

Validation de la parcelle mis a disposition
    [Arguments]    ${Prénom}    ${Nom}
    Click Element    xpath=//a[@href="plots.html"]
    Wait Until Page Contains Element    id=plotsToValidate    5s
    Element Should Contain    xpath=//div[@id="plotsToValidate"]    ${Prénom} ${Nom}
    Click Element    xpath=//div[@id="plotsToValidate"]//div[.//p[contains(., "${Prénom} ${Nom}")]]//input[@name="validatePlotButton"]
    Sleep    2
    Element Should Not Contain    xpath=//div[@id="plotsToValidate"]    ${Prénom} ${Nom}
    Element Should Contain    xpath=//div[@id="plots"]    ${Prénom} ${Nom}

Validation d'un membre
    [Arguments]    ${Prénom}    ${Nom}    ${Niveau}    ${niveauM}
    Click Element    xpath=//a[@href="jardeeners.html"]
    Wait Until Page Contains Element    id=jardeenersToValidate    5s
    Page Should Contain Element    xpath=//div[@id="jardeenersToValidate"]//input[@id="firstNameInput"][@value="${Prénom}"]
    Page Should Contain Element    xpath=//div[@id="jardeenersToValidate"]//input[@id="lastNameInput"][@value="${Nom}"]
    Click Element    xpath=//div[@id="jardeenersToValidate"]//div[@class="panel"][.//input[@id="firstNameInput"][@value="${Prénom}"] and .//input[@id="lastNameInput"][@value="${Nom}"]]//input[@name="validateJardeenerButton"]
    Sleep    2
    Page Should Not Contain Element    xpath=//div[@id="jardeenersToValidate"]//input[@id="firstNameInput"][@value="${Prénom}"]
    ${currentName}    Get Value    id=lastNameInput
    IF    '${Nom}' == '${currentName}'
        Page Should Contain Element    xpath=//*[@id="${niveauM}"]//input[@id="firstNameInput"][@value="${Prénom}"]
    ELSE IF    '${Niveau}' == 'CONFIRMED'
        Click Button    id=${niveauM}JardeenersNextButton
        Page Should Contain Element    xpath=//*[@id="${niveauM}"]//input[@id="firstNameInput"][@value="${Prénom}"]
    ELSE IF   '${Niveau}' == 'BEGINNER'
        ${niveauM}=    Set Variable    ${niveauM.rstrip()}
        Click Button    id=${niveauM}JardeenersNextButton
        ${niveauM}=    Set Variable    ${niveauM}s
        Page Should Contain Element    xpath=//*[@id="${niveauM}"]//input[@id="firstNameInput"][@value="${Prénom}"]
    ELSE IF  '${Niveau}' == 'EXPERT'
        ${niveauM}=    Set Variable    ${niveauM.rstrip()}
        Click Button    id=${niveauM}JardeenersNextButton
        ${niveauM}=    Set Variable    ${niveauM}s
        Page Should Contain Element    xpath=//*[@id="${niveauM}"]//input[@id="firstNameInput"][@value="${Prénom}"]
    END
    

Suppression d'un membre
    [Arguments]    ${Prénom}    ${Nom}    ${Niveau}
    Click Element    xpath=//a[@href="jardeeners.html"]
    Wait Until Page Contains Element    id=validated    5s
    Page Should Contain Element    xpath=//div[@id="validated"]//input[@id="firstNameInput"][@value="${Prénom}"]
    Page Should Contain Element    xpath=//div[@id="validated"]//input[@id="lastNameInput"][@value="${Nom}"]
    Click Element    xpath=//div[@id="validated"]//div[@class="panel"][.//input[@id="firstNameInput"][@value="${Prénom}"] and .//input[@id="lastNameInput"][@value="${Nom}"]]//input[@name="deleteValidatedJardeenerButton"]
    Sleep    2
    Page Should Not Contain Element    xpath=//*[@id="${Niveau}"]//input[@id="firstNameInput"][@value="${Prénom}"]

