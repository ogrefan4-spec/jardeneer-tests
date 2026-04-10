*** Settings ***
Documentation    Automation test script for Jardeneer.
Resource        Jardeneer.resource
Test Setup      Open Browser To Jardeneer
Test Teardown   End of test and close browser


*** Variables ***
${URL}    http://localhost:8083/index.html
${BROWSER}    firefox
&{JDD_LoginA}    user=admin    password=admin    Prénom=Roberta    Nom=Kirk    Genre=FEMALE    Date de naissance=1979-03-10    Adresse=23 rue de la gare    Ville=Paris    Code postal=75017    Téléphone=0652329812    email=roberta.kirk@gmail.com    Niveau=EXPERT    niveauM=expert    
&{JDD_Login1}    user=user0001   password=user0001
&{JDD_Login2}    user=user0002   password=user0002    Prénom=James    Nom=Peters    Genre=MALE    Date de naissance=1996-08-29    Adresse=5 avenue du colonel Sanders    Ville=Orléans    Code postal=85700    Téléphone=0656847525    email=boboalajambe@gmail.Com    Niveau=CONFIRMED    niveauM=confirmed
&{JDD_Login3}    user=user0003   password=user0003
&{JDD_LoginADH}    user=user1234   password=user1234    Prénom=Jean    Nom=Dupont    Genre=MALE    Date de naissance=1990-01-01    Adresse=10 rue de la paix    Ville=Lyon    Code postal=69000    Téléphone=0612345678    email=jean.dupont@gmail.com    Niveau=CONFIRMED    niveauM=confirmed



*** Test Cases ***
Afficher la liste des Membres - JAR_NAV_CT05
    Login To Jardeneer    ${JDD_LoginA}[user]    ${JDD_LoginA}[password]
    Navigate to Member page

Accéder à la page d'accueil du site- JAR_NAV_CT01
    Click Element    xpath=//a[@href="index.html"]
    Wait Until Page Contains Element    xpath=//h2[contains(text(), "Bienvenue...")]    5s
    Element Should Contain    xpath=//h3[contains(text(), "L'association")]    L'association
    Element Should Contain    xpath=//h3[contains(text(), "Comment prendre part aux activités de l'association ?")]    Comment prendre part aux activités de l'association ?
    Element Should Contain    id=informations    - Actualités de l'assocation -

Login as a Jardeneer
    Login To Jardeneer    ${JDD_Login1}[user]    ${JDD_Login1}[password]
    Click Element    xpath=//a[@href="jardeeners.html"]
    Wait Until Page Contains Element    xpath=/html/body/article/div[2]/div[2]    5s

Afficher son espace personnel - Authentifié - JAR_NAV_CT04
    Login To Jardeneer    ${JDD_Login2}[user]    ${JDD_Login2}[password]
    Navigate to my space    ${JDD_Login2}[Prénom]    ${JDD_Login2}[Nom]    ${JDD_Login2}[Genre]    ${JDD_Login2}[Date de naissance]    ${JDD_Login2}[Adresse]    ${JDD_Login2}[Ville]    ${JDD_Login2}[Code postal]    ${JDD_Login2}[Téléphone]    ${JDD_Login2}[email]    ${JDD_Login2}[Niveau]
    
Afficher son espace personnel - Administrateur - JAR_NAV_CT04
    Login To Jardeneer    ${JDD_LoginA}[user]    ${JDD_LoginA}[password]
    Navigate to my space    ${JDD_LoginA}[Prénom]    ${JDD_LoginA}[Nom]    ${JDD_LoginA}[Genre]    ${JDD_LoginA}[Date de naissance]    ${JDD_LoginA}[Adresse]    ${JDD_LoginA}[Ville]    ${JDD_LoginA}[Code postal]    ${JDD_LoginA}[Téléphone]    ${JDD_LoginA}[email]    ${JDD_LoginA}[Niveau]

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
    Validation d'un membre    ${JDD_Login2}[Prénom]    ${JDD_Login2}[Nom]    ${JDD_Login2}[Niveau]
    Suppression d'un membre    ${JDD_Login2}[Prénom]    ${JDD_Login2}[Nom]    ${JDD_Login2}[Niveau]