*** Settings ***
Library           SeleniumLibrary
Resource          ../../resources/keywords/auth_keywords.robot
Resource          ../../resources/variables/config.robot

*** Test Cases ***
Debug Panier - Voir Le Contenu Réel
    [Documentation]    Voir ce qui s'affiche vraiment sur la page panier
    
    # Ouvrir et se connecter
    Open Browser    ${BASE_URL}    Chrome
    Maximize Browser Window
    
    Log To Console    \n=== TEST 1 : AVANT CONNEXION ===
    Go To    ${URL_PANIER}
    Sleep    2s
    Capture Page Screenshot    debug_panier_sans_connexion.png
    ${text_before}=    Get Text    tag=body
    Log To Console    Texte visible (extrait): ${text_before[:500]}
    
    Log To Console    \n=== TEST 2 : APRÈS CONNEXION ===
    Se Connecter Avec Utilisateur Test
    
    # Vérifier le rôle
    ${page_source}=    Get Source
    ${contains_admin}=    Run Keyword And Return Status    
    ...    Should Contain    ${page_source}    Liste des Commandes
    ${contains_client}=    Run Keyword And Return Status    
    ...    Should Contain    ${page_source}    Votre Panier
    ${contains_guest}=    Run Keyword And Return Status    
    ...    Should Contain    ${page_source}    Vous devez être connecté
    
    Log To Console    \nDétection du rôle:
    Log To Console    - Affichage ADMIN (Liste des Commandes): ${contains_admin}
    Log To Console    - Affichage CLIENT (Votre Panier): ${contains_client}
    Log To Console    - Affichage GUEST (Vous devez être connecté): ${contains_guest}
    
    Go To    ${URL_PANIER}
    Sleep    2s
    Capture Page Screenshot    debug_panier_avec_connexion.png
    
    # Récupérer tout le texte visible
    ${body_text}=    Get Text    tag=body
    Log To Console    \n=== TEXTE COMPLET DE LA PAGE ===
    Log To Console    ${body_text}
    
    # Vérifier les éléments présents
    Log To Console    \n=== ÉLÉMENTS H2 PRÉSENTS ===
    ${h2_count}=    Get Element Count    tag=h2
    Log To Console    Nombre de h2: ${h2_count}
    
    FOR    ${i}    IN RANGE    1    ${h2_count}+1
        ${h2_text}=    Get Text    xpath=(//h2)[${i}]
        Log To Console    H2[${i}]: ${h2_text}
    END
    
    # Vérifier les tables
    Log To Console    \n=== TABLES PRÉSENTES ===
    ${table_count}=    Get Element Count    tag=table
    Log To Console    Nombre de tables: ${table_count}
    
    # Vérifier les paragraphes
    Log To Console    \n=== PARAGRAPHES PRÉSENTS ===
    ${p_count}=    Get Element Count    tag=p
    Log To Console    Nombre de paragraphes: ${p_count}
    
    FOR    ${i}    IN RANGE    1    ${p_count}+1
        ${p_text}=    Get Text    xpath=(//p)[${i}]
        Log To Console    P[${i}]: ${p_text}
    END
    
    Close Browser