*** Settings ***
Documentation    Test Jardeen Application
Resource    Jardeen.resource
Test Setup    Open Browser To Welcome Page
Test Teardown    End Of Test And Close Browser

*** Test Cases ***

# Navigate to Welcome page
JAR_NAV_CT01
    Navigate To Page    //a[@href="index.html"]    //*[@id="informations"]
    ${elements}    Create List    xpath=//h3[.="L'association"]    xpath=//h2[.="- Actualités de l'assocation -"]    xpath=//h3[.="Comment prendre part aux activités de l'association ?"]
    Check Multiple Elements Are Present    @{elements}

# Navigate to Connection page
JAR_NAV_CT02
    Navigate To Page    //a[@href="connection.html"]    //*[@id="connectionForm"]
    ${elements}    Create List    id=loginInput    id=passwordInput    id=connectionButton
    Check Multiple Elements Are Present    @{elements}

# Display Dashboard As Admin
JAR_NAV_CT03_admin
    Navigate To Page    //a[@href="connection.html"]    //*[@id="connectionForm"]
    Login    admin    admin
    ${elements}    Create List    id=informations    id=unstaffedImminentTasks    id=unstaffedTasks
    Check Multiple Elements Are Present    @{elements}

# Display Dashboard As Jardeenier
JAR_NAV_CT03_Jardeenier
    Navigate To Page    //a[@href="connection.html"]    //*[@id="connectionForm"]
    Login    UTILISATEUR1    MOTDEPASSE1
    ${elements}    Create List    id=informations    id=unstaffedImminentTasks    id=unstaffedTasks
    Check Multiple Elements Are Present    @{elements}

# Navigate as admin to Space page and informations are visibles
JAR_NAV_CT04_admin
    Navigate To Page    //a[@href="connection.html"]    //*[@id="connectionForm"]
    Login    admin    admin
    Navigate To Page    //a[@href="space.html"]    //*[@id="jardeener"]
    ${elements}    Create List    id=firstNameInput    id=lastNameInput    id=genderSelect    id=birthdateInput    id=addressInput    id=cityInput    id=phoneNumberInput    id=emailInput    id=skillSelect
    Check Multiple Elements Are Present    @{elements}

# Navigate as user to Space page and informations are visibles
JAR_NAV_CT04_proprio
    Navigate To Page    //a[@href="connection.html"]    //*[@id="connectionForm"]
    Login    UTILISATEUR2    MOTDEPASSE2
    Navigate To Page    //a[@href="space.html"]    //*[@id="jardeener"]
    ${elements}    Create List    id=firstNameInput    id=lastNameInput    id=genderSelect    id=birthdateInput    id=addressInput    id=cityInput    id=phoneNumberInput    id=emailInput    id=skillSelect
    Check Multiple Elements Are Present    @{elements}

# Navigate as admin to members list
JAR_NAV_CT05
    Navigate To Page    //a[@href="connection.html"]    //*[@id="connectionForm"]
    Login    admin    admin
    Navigate To Page    //a[@href="jardeeners.html"]    xpath=//h2[contains(text(), "Les membres de l'association...")]
        ${elements}    Create List    xpath=//h2[contains(text(), "- Les débutants -")]    //h2[contains(text(), "- Les confirmés -")]    //h2[contains(text(), "- Les experts -")]
    Check Multiple Elements Are Present    @{elements}

#Access to member informations
JAR_MEM_CT01
    Navigate To Page    //a[@href="connection.html"]    //*[@id="connectionForm"]
    Login    admin    admin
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
    Login    admin    admin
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
    Login    UTILISATEUR1    MOTDEPASSE1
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