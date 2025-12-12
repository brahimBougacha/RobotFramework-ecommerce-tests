*** Settings ***
Library           SeleniumLibrary
Resource          ../resources/keywords/auth_keywords.robot
Resource          ../resources/variables/config.robot
Resource          ../resources/variables/test_data.robot

*** Test Cases ***
Debug - Vérifier Connexion Étape Par Étape
    [Documentation]    Test de debug pour voir ce qui se passe après connexion
    
    # Ouvrir le navigateur
    Open Browser    ${BASE_URL}    Chrome
    Maximize Browser Window
    
    # Aller sur la page login
    Go To    ${URL_LOGIN}
    Sleep    2s
    
    # Remplir le formulaire
    Input Text    name=username    ${TEST_USER_USERNAME}
    Input Password    name=password    ${TEST_USER_PASSWORD}
    Sleep    1s
    
    # Soumettre
    Click Element    css=input[type='submit']
    
    # Attendre et observer
    Sleep    3s
    
    # Afficher l'URL actuelle
    ${current_url}=    Get Location
    Log To Console    \n=== URL APRÈS CONNEXION ===
    Log To Console    ${current_url}
    
    # Afficher le contenu de la page
    ${page_source}=    Get Source
    Log To Console    \n=== CONTENU PAGE (début) ===
    ${preview}=    Get Substring    ${page_source}    0    500
    Log To Console    ${preview}
    
    # Vérifier la présence d'éléments
    ${services_present}=    Run Keyword And Return Status    Page Should Contain    Services
    Log To Console    \n=== Services présent ? ${services_present}
    
    ${cards_count}=    Get Element Count    css=.card
    Log To Console    Nombre de cartes : ${cards_count}
    
    # Prendre un screenshot
    Capture Page Screenshot    debug_apres_connexion.png
    
    Close Browser