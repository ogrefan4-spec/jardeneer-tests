*** Settings ***
Documentation    Robot script for Jardeneer avec DataDriver.
Resource        Jardeneer.resource
Library          DataDriver    JadeneerUser.xlsx    sheet_name=Feuil1
Test Setup       Open Browser To Jardeneer
Test Teardown    End of test and close browser

*** Variables ***
${URL}                  http://localhost:8085/index.html
${BROWSER}              firefox
&{JDD_LoginA}    user=admin    password=admin    Prénom=Roberta    Nom=Kirk    Genre=FEMALE    Date de naissance=1979-03-10    Adresse=23 rue de la gare    Ville=Paris    Code postal=75017    Téléphone=0652329812    email=roberta.kirk@gmail.com    Niveau=EXPERT    niveauM=expert  role=JARDEENER    


*** Keywords ***
Open Browser To Jardeneer
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window

End of test and close browser
    Sleep    3
    Close Browser

Register to Jardeneer
    [Arguments]    ${user}    ${password}    ${Prénom}    ${Nom}    ${Genre}    ${Date}    ${Adresse}    ${Ville}    ${CP}    ${Téléphone}    ${email}    ${Niveau}    ${role}    ${niveauM}   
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
    Input Text    id=zipCodeInput    ${CP}
    Input Text    id=phoneNumberInput    ${Téléphone}
    Input Text    id=emailInput    ${email}
    Select From List By Value    id=skillSelect    ${Niveau}
    Select From List By Value    id=roleSelect    ${role}
    Click Button    id=registrationButton
    Wait Until Page Contains Element    //p[contains(text(), "Votre inscription est désormais en attente de validation")]    5s
    Element Should Contain    //p[contains(text(), "Votre inscription est désormais en attente de validation")]    Votre inscription est désormais en attente de validation
    Close Browser
    Open Browser To Jardeneer
    Login To Jardeneer    ${JDD_LoginA.user}    ${JDD_LoginA.password}
    Validation d'un membre    ${Prénom}    ${Nom}    ${Niveau}    ${niveauM}


*** Test Cases ***

Register Many time - ${Prénom} ${Nom}
    [Template]    Register to Jardeneer