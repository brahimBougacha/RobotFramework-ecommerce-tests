*** Settings ***
Library           SeleniumLibrary
Resource          ../../resources/keywords/auth_keywords.robot
Resource          ../../resources/variables/config.robot

*** Test Cases ***
Debug Store - Explorer La Page
    [Documentation]    Test pour explorer la structure de la page store
    
    # Ouvrir et se connecter
    Open Browser    ${BASE_URL}    Chrome
    Maximize Browser Window
    Se Connecter Avec Utilisateur Test
    
    # Aller sur store
    Go To    ${URL_STORE}
    Sleep    3s
    
    # Prendre screenshot
    Capture Page Screenshot    debug_store_page.png
    
    # Afficher le HTML
    ${source}=    Get Source
    Log To Console    \n=== CODE HTML STORE (extrait) ===
    ${preview}=    Get Substring    ${source}    0    1000
    Log To Console    ${preview}
    
    # Compter les produits
    ${products_count}=    Get Element Count    css=*[class*='product']
    Log To Console    \n=== Nombre éléments contenant 'product' : ${products_count}
    
    ${cards_count}=    Get Element Count    css=.card
    Log To Console    Nombre éléments .card : ${cards_count}
    
    ${divs_count}=    Get Element Count    css=div
    Log To Console    Nombre total de divs : ${divs_count}
    
    # Chercher les boutons
    ${buttons_count}=    Get Element Count    tag=button
    Log To Console    \n=== Nombre de boutons : ${buttons_count}
    
    # Lister les premiers boutons
    FOR    ${i}    IN RANGE    1    6
        ${button_exists}=    Run Keyword And Return Status    
        ...    Page Should Contain Element    xpath=(//button)[${i}]
        Run Keyword If    ${button_exists}    
        ...    Log Button Info    ${i}
    END
    
    Close Browser

*** Keywords ***
Log Button Info
    [Arguments]    ${index}
    ${text}=    Get Text    xpath=(//button)[${index}]
    Log To Console    Button ${index}: ${text}