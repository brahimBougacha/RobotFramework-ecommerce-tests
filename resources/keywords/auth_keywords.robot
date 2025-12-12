*** Settings ***
Library           SeleniumLibrary
Resource          ../page_objects/login_page.robot
Resource          ../page_objects/home_page.robot
Resource          ../variables/config.robot
Resource          ../variables/test_data.robot

*** Keywords ***
Se Connecter Avec Utilisateur Test
    [Documentation]    Connexion avec l'utilisateur de test par défaut
    Aller Sur Page Login
    Saisir Username    ${TEST_USER_USERNAME}
    Saisir Mot De Passe    ${TEST_USER_PASSWORD}
    Cliquer Bouton Connexion
    Attendre Connexion Réussie

Aller Sur Page Login
    [Documentation]    Naviguer vers la page de connexion
    Go To    ${URL_LOGIN}
    Wait Until Page Contains Element    ${LOGIN_TITLE}    timeout=${TIMEOUT}

Saisir Username
    [Arguments]    ${username}
    [Documentation]    Saisir le username dans le champ
    Wait Until Element Is Visible    ${LOGIN_USERNAME_INPUT}    timeout=${TIMEOUT}
    Input Text    ${LOGIN_USERNAME_INPUT}    ${username}

Saisir Mot De Passe
    [Arguments]    ${password}
    [Documentation]    Saisir le mot de passe
    Wait Until Element Is Visible    ${LOGIN_PASSWORD_INPUT}    timeout=${TIMEOUT}
    Input Password    ${LOGIN_PASSWORD_INPUT}    ${password}

Cliquer Bouton Connexion
    [Documentation]    Cliquer sur le bouton de connexion
    Click Element    ${LOGIN_SUBMIT_BTN}

Attendre Connexion Réussie
    [Documentation]    Vérifier que la connexion a réussi
    # Méthode 1 : Attendre que l'URL change (ne soit plus Login.php)
    Wait Until Keyword Succeeds    10s    1s    Vérifier Pas Sur Page Login
    
    # Méthode 2 : Vérifier la présence d'éléments de la page d'accueil
    Wait Until Page Contains    Services    timeout=10s
    
    Log    ✅ Connexion réussie

Vérifier Pas Sur Page Login
    [Documentation]    Keyword helper pour vérifier qu'on n'est plus sur Login.php
    ${current_url}=    Get Location
    Should Not Contain    ${current_url}    Login.php

Vérifier Message Erreur Login
    [Arguments]    ${message_attendu}
    [Documentation]    Vérifier l'affichage d'un message d'erreur
    Wait Until Element Is Visible    ${LOGIN_ERROR_MSG}    timeout=10s
    ${error_text}=    Get Text    ${LOGIN_ERROR_MSG}
    Should Contain    ${error_text}    ${message_attendu}

Se Déconnecter
    [Documentation]    Déconnecter l'utilisateur
    Go To    ${URL_LOGOUT}
    Sleep    2s

Vérifier Utilisateur Connecté
    [Documentation]    Vérifier que l'utilisateur est connecté
    Page Should Contain    Services

Vérifier Sur Page Login
    [Documentation]    Vérifier qu'on est sur la page login
    ${current_url}=    Get Location
    Should Contain    ${current_url}    Login.php
    Page Should Contain Element    ${LOGIN_TITLE}

Vérifier Sur Page Index
    [Documentation]    Vérifier qu'on est sur la page index/accueil
    ${current_url}=    Get Location
    Should Not Contain    ${current_url}    Login.php
    Page Should Contain    Services