*** Settings ***
Documentation    Automation test script for Jardeneer.
Resource        Jardeneer.resource
Test Setup      Open Browser To Jardeneer
Test Teardown   End of test and close browser


*** Variables ***
${URL}    http://localhost:8085/index.html
${BROWSER}    firefox
&{JDD_LoginA}    user=admin    password=admin    Prénom=Roberta    Nom=Kirk    Genre=FEMALE    Date de naissance=1979-03-10    Adresse=23 rue de la gare    Ville=Paris    Code postal=75017    Téléphone=0652329812    email=roberta.kirk@gmail.com    Niveau=EXPERT    niveauM=expert  role=JARDEENER    
&{JDD_Login1}    user=user2134   password=user2134
&{JDD_Login2}    user=user0002   password=user0002    Prénom=James    Nom=Peters    Genre=MALE    Date de naissance=1996-08-29    Adresse=5 avenue du colonel Sanders    Ville=Orléans    Code postal=85700    Téléphone=0656847525    email=boboalajambe@gmail.Com    Niveau=CONFIRMED    role=OWNER    niveauM=confirmed
&{JDD_LoginADH}    user=user1234   password=user1234    Prénom=Jean    Nom=Dupont    Genre=MALE    Date de naissance=1990-01-01    Adresse=10 rue de la paix    Ville=Lyon    Code postal=69000    Téléphone=0612345678    email=jean.dupont@gmail.com    Niveau=CONFIRMED    niveauM=confirmed    role=JARDEENER
&{JDD_Login3}    user=user7894   password=user7894


*** Test Cases ***
Afficher la liste des Membres - JAR_NAV_CT05
    Login To Jardeneer    ${JDD_LoginA}[user]    ${JDD_LoginA}[password]
    Navigate to Member page

JAR_MEM_CT01
    Navigate To Page    //a[@href="connection.html"]    //*[@id="connectionForm"]
    Login To Jardeneer    ${JDD_LoginA}[user]    ${JDD_LoginA}[password]
    Navigate To Page    //a[@href="jardeeners.html"]    id=jardeenersToValidateTitle
    ${elements}    Create List    //div[@id="experts"]//div[@id="1"]//input[@id="lastNameInput"]
    ...        //div[@id="experts"]//div[@id="1"]//input[@id="birthdateInput"]
    ...        //div[@id="experts"]//div[@id="1"]//input[@id="addressInput"]
    ...        //div[@id="experts"]//div[@id="1"]//input[@id="zipCodeInput"]
    ...        //div[@id="experts"]//div[@id="1"]//input[@id="cityInput"]
    ...        //div[@id="experts"]//div[@id="1"]//input[@id="phoneNumberInput"]
    ...        //div[@id="experts"]//div[@id="1"]//input[@id="emailInput"]
    ...        //div[@id="experts"]//div[@id="1"]//select[@id="skillSelect"]
    ...        //div[@id="experts"]//div[@id="1"]//select[@id="roleSelect"]
    ...        //div[@id="experts"]//div[@id="1"]//input[@id="registrationDateInput"]
    Check Multiple Elements Are Present    @{elements}

Accéder à la page d'accueil du site- JAR_NAV_CT01
    Click Element    xpath=//a[@href="index.html"]
    Wait Until Page Contains Element    xpath=//h2[contains(text(), "Bienvenue...")]    5s
    Element Should Contain    xpath=//h3[contains(text(), "L'association")]    L'association
    Element Should Contain    xpath=//h3[contains(text(), "Comment prendre part aux activités de l'association ?")]    Comment prendre part aux activités de l'association ?
    Element Should Contain    id=informations    - Actualités de l'assocation -

JAR_NAV_CT01
    Navigate To Page    //a[@href="index.html"]    //*[@id="informations"]
    ${elements}    Create List    xpath=//h3[.="L'association"]    xpath=//h2[.="- Actualités de l'assocation -"]    xpath=//h3[.="Comment prendre part aux activités de l'association ?"]
    Check Multiple Elements Are Present    @{elements}

Login as a Jardeneer
    Login To Jardeneer    ${JDD_Login1}[user]    ${JDD_Login1}[password]
    Click Element    xpath=//a[@href="jardeeners.html"]
    Wait Until Page Contains Element    xpath=/html/body/article/div[2]/div[2]    5s

# Display Dashboard As Admin
JAR_NAV_CT03_admin
    Navigate To Page    //a[@href="connection.html"]    //*[@id="connectionForm"]
    Login To Jardeneer    ${JDD_LoginA}[user]    ${JDD_LoginA}[password]
    ${elements}    Create List    id=informations    id=unstaffedImminentTasks    id=unstaffedTasks
    Check Multiple Elements Are Present    @{elements}

# Display Dashboard As Jardeenier
JAR_NAV_CT03_Jardeenier
    Navigate To Page    //a[@href="connection.html"]    //*[@id="connectionForm"]
    Login To Jardeneer    ${JDD_LoginA}[user]    ${JDD_LoginA}[password]
    ${elements}    Create List    id=informations    id=unstaffedImminentTasks    id=unstaffedTasks
    Check Multiple Elements Are Present    @{elements}

Afficher son espace personnel - Authentifié - JAR_NAV_CT04
    Login To Jardeneer    ${JDD_Login2}[user]    ${JDD_Login2}[password]
    Navigate to my space    ${JDD_Login2}[Prénom]    ${JDD_Login2}[Nom]    ${JDD_Login2}[Genre]    ${JDD_Login2}[Date de naissance]    ${JDD_Login2}[Adresse]    ${JDD_Login2}[Ville]    ${JDD_Login2}[Code postal]    ${JDD_Login2}[Téléphone]    ${JDD_Login2}[email]    ${JDD_Login2}[Niveau]
    
# Navigate as admin to Space page and informations are visibles
JAR_NAV_CT04_admin
    Navigate To Page    //a[@href="connection.html"]    //*[@id="connectionForm"]
    Login To Jardeneer    ${JDD_LoginA}[user]    ${JDD_LoginA}[password]
    Navigate To Page    //a[@href="space.html"]    //*[@id="jardeener"]
    ${elements}    Create List    id=firstNameInput    id=lastNameInput    id=genderSelect    id=birthdateInput    id=addressInput    id=cityInput    id=phoneNumberInput    id=emailInput    id=skillSelect
    Check Multiple Elements Are Present    @{elements}

# Navigate as user to Space page and informations are visibles
JAR_NAV_CT04_proprio
    Navigate To Page    //a[@href="connection.html"]    //*[@id="connectionForm"]
    Login To Jardeneer    ${JDD_Login1}[user]    ${JDD_Login1}[password]
    Navigate To Page    //a[@href="space.html"]    //*[@id="jardeener"]
    ${elements}    Create List    id=firstNameInput    id=lastNameInput    id=genderSelect    id=birthdateInput    id=addressInput    id=cityInput    id=phoneNumberInput    id=emailInput    id=skillSelect
    Check Multiple Elements Are Present    @{elements}

# Navigate as admin to members list
JAR_NAV_CT05
    Navigate To Page    //a[@href="connection.html"]    //*[@id="connectionForm"]
    Login To Jardeneer    ${JDD_LoginA}[user]    ${JDD_LoginA}[password]
    Navigate To Page    //a[@href="jardeeners.html"]    xpath=//h2[contains(text(), "Les membres de l'association...")]
        ${elements}    Create List    xpath=//h2[contains(text(), "- Les débutants -")]    //h2[contains(text(), "- Les confirmés -")]    //h2[contains(text(), "- Les experts -")]
    Check Multiple Elements Are Present    @{elements}

#Access to member informations
JAR_MEM_CT01
    Navigate To Page    //a[@href="connection.html"]    //*[@id="connectionForm"]
    Login To Jardeneer    ${JDD_LoginA}[user]    ${JDD_LoginA}[password]
    Navigate To Page    //a[@href="jardeeners.html"]    id=jardeenersToValidateTitle
    ${elements}    Create List    //div[@id="experts"]//div[@id="1"]//input[@id="lastNameInput"]
    ...        //div[@id="experts"]//div[@id="1"]//input[@id="birthdateInput"]
    ...        //div[@id="experts"]//div[@id="1"]//input[@id="addressInput"]
    ...        //div[@id="experts"]//div[@id="1"]//input[@id="zipCodeInput"]
    ...        //div[@id="experts"]//div[@id="1"]//input[@id="cityInput"]
    ...        //div[@id="experts"]//div[@id="1"]//input[@id="phoneNumberInput"]
    ...        //div[@id="experts"]//div[@id="1"]//input[@id="emailInput"]
    ...        //div[@id="experts"]//div[@id="1"]//select[@id="skillSelect"]
    ...        //div[@id="experts"]//div[@id="1"]//select[@id="roleSelect"]
    ...        //div[@id="experts"]//div[@id="1"]//input[@id="registrationDateInput"]
    Check Multiple Elements Are Present    @{elements}

# Modify admin information
JAR_MEM_CT02_admin
    Navigate To Page    //a[@href="connection.html"]    //*[@id="connectionForm"]
    Login To Jardeneer    ${JDD_LoginA}[user]    ${JDD_LoginA}[password]
    Navigate To Page    //a[@href="space.html"]    //*[@id="jardeener"]
    ${currentName}    Get Value    id=lastNameInput
    IF    '${currentName}' == 'Kirk'
        Input Text    id=lastNameInput    Kirck    
        Click Button    modifyJardeenerButton
        Navigate To Page    //a[@href="space.html"]    //*[@id="jardeener"]
        ${currentName}    Get Value    id=lastNameInput
        Should Be Equal    ${currentName}    Kirck
    ELSE
        Input Text    id=lastNameInput    Kirk    
        Click Button    modifyJardeenerButton
        Navigate To Page    //a[@href="space.html"]    //*[@id="jardeener"]
        ${currentName}    Get Value    id=lastNameInput
        Should Be Equal    ${currentName}    Kirk
    END 

# Modify member information
JAR_MEM_CT02_jardeenier
    Navigate To Page    //a[@href="connection.html"]    //*[@id="connectionForm"]
    Login To Jardeneer    &{JDD_Login3}[user]    &{JDD_Login3}[password]
    Navigate To Page    //a[@href="space.html"]    //*[@id="jardeener"]
    ${currentName}    Get Value    id=firstNameInput
    IF    '${currentName}' == 'John'
        Input Text    id=firstNameInput    Johnny    
        Click Button    modifyJardeenerButton
        Navigate To Page    //a[@href="space.html"]    //*[@id="jardeener"]
        ${currentName}    Get Value    id=firstNameInput
        Should Be Equal    ${currentName}    Johnny
    ELSE
        Input Text    id=firstNameInput    John    
        Click Button    modifyJardeenerButton
        Navigate To Page    //a[@href="space.html"]    //*[@id="jardeener"]
        ${currentName}    Get Value    id=firstNameInput
        Should Be Equal    ${currentName}    John
    END

Faire une demande d'adhésion Valide - JAR_NAV_CT03
    Register to Jardeneer    ${JDD_LoginADH}[user]    ${JDD_LoginADH}[password]    ${JDD_LoginADH}[Prénom]    ${JDD_LoginADH}[Nom]    ${JDD_LoginADH}[Genre]    ${JDD_LoginADH}[Date de naissance]    ${JDD_LoginADH}[Adresse]    ${JDD_LoginADH}[Ville]    ${JDD_LoginADH}[Code postal]    ${JDD_LoginADH}[Téléphone]    ${JDD_LoginADH}[email]    ${JDD_LoginADH}[Niveau]

S'authentifier au site Jardeen - Invalide - Authentifié - JAR_AUTH_CT02
    Login To Jardeneer Invalid    JeNeSuisPasUnCompte     Admin1234


S'authentifier au site Jardeen - Invalide - Administrateur - JAR_AUTH_CT02
    Login To Jardeneer Invalid    Admin     Toto1234

Gérer la demande d'adhésion d'un visiteur - JAR_AUTH_CT05
    Register to Jardeneer    ${JDD_LoginADH}[user]    ${JDD_LoginADH}[password]    ${JDD_LoginADH}[Prénom]    ${JDD_LoginADH}[Nom]    ${JDD_LoginADH}[Genre]    ${JDD_LoginADH}[Date de naissance]    ${JDD_LoginADH}[Adresse]    ${JDD_LoginADH}[Ville]    ${JDD_LoginADH}[Code postal]    ${JDD_LoginADH}[Téléphone]    ${JDD_LoginADH}[email]    ${JDD_LoginADH}[Niveau]
    Sleep    2
    Close Browser
    Open Browser To Jardeneer
    Login To Jardeneer    ${JDD_LoginA}[user]    ${JDD_LoginA}[password]
    Navigate to Member page for validated user    ${JDD_LoginADH}[Prénom]    ${JDD_LoginADH}[Nom]    ${JDD_LoginADH}[Genre]    ${JDD_LoginADH}[Date de naissance]    ${JDD_LoginADH}[Adresse]    ${JDD_LoginADH}[Ville]    ${JDD_LoginADH}[Code postal]    ${JDD_LoginADH}[Téléphone]    ${JDD_LoginADH}[email]    ${JDD_LoginADH}[Niveau] 

Refus de création si un champ obligatoire est vide - JAR_ADB_CT03
    Login To Jardeneer    ${JDD_LoginA}[user]    ${JDD_LoginA}[password]
    Acceder a la page Parcelle

Le gestionnaire refuse la mise à disposition2 - JAR_ADB_CT15
    Login To Jardeneer    ${JDD_LoginADH}[user]    ${JDD_LoginADH}[password]
    Creer une parcelle avec des champs remplis
    Close Browser
    Login To Jardeneer    ${JDD_LoginA}[user]    ${JDD_LoginA}[password]
    Suppresion de la parcelle mis a disposition    ${JDD_LoginADH}[Prénom]    ${JDD_LoginADH}[Nom]    

Supprimer un compte admiistrateur
    Login To Jardeneer    ${JDD_LoginA}[user]    ${JDD_LoginA}[password]
    Navigate to Member page 

Le gestionnaire refuse la mise à disposition - JAR_ADB_CT15
    Login To Jardeneer    ${JDD_LoginADH}[user]    ${JDD_LoginADH}[password]
    Creer une parcelle avec des champs remplis
    Sleep    2
    Close Browser
    Open Browser To Jardeneer
    Login To Jardeneer    ${JDD_LoginA}[user]    ${JDD_LoginA}[password]
    Suppresion de la parcelle mis a disposition     ${JDD_LoginADH}[Prénom]    ${JDD_LoginADH}[Nom]

Le gestionnaire valide la mise à disposition - JAR_ADB_CT14
    Login To Jardeneer    ${JDD_LoginADH}[user]    ${JDD_LoginADH}[password]
    Creer une parcelle avec des champs remplis
    Sleep    2
    Close Browser
    Open Browser To Jardeneer
    Login To Jardeneer    ${JDD_LoginA}[user]    ${JDD_LoginA}[password]
    Validation de la parcelle mis a disposition    ${JDD_LoginADH}[Prénom]    ${JDD_LoginADH}[Nom]

Supprimer un compte membre - JAR_MBR_CT01
    Register to Jardeneer    ${JDD_Login2}[user]    ${JDD_Login2}[password]    ${JDD_Login2}[Prénom]    ${JDD_Login2}[Nom]    ${JDD_Login2}[Genre]    ${JDD_Login2}[Date de naissance]    ${JDD_Login2}[Adresse]    ${JDD_Login2}[Ville]    ${JDD_Login2}[Code postal]    ${JDD_Login2}[Téléphone]    ${JDD_Login2}[email]    ${JDD_Login2}[Niveau]
    Sleep    2
    Close Browser
    Open Browser To Jardeneer
    Login To Jardeneer    ${JDD_LoginA}[user]    ${JDD_LoginA}[password]
    Validation d'un membre    ${JDD_Login2}[Prénom]    ${JDD_Login2}[Nom]    ${JDD_Login2}[niveauM]
    Suppression d'un membre    ${JDD_Login2}[Prénom]    ${JDD_Login2}[Nom]    ${JDD_Login2}[niveauM]