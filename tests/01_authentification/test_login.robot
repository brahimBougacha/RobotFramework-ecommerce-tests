*** Settings ***
Documentation     Suite de tests pour l'authentification
Resource          ../../resources/keywords/common_keywords.robot
Resource          ../../resources/keywords/auth_keywords.robot
Suite Setup       Log    Début des tests Login
Suite Teardown    Log    Fin des tests Login
Test Setup        Ouvrir Navigateur    ${BASE_URL}
Test Teardown     Fermer Navigateur Et Screenshot

*** Test Cases ***
TC_LOGIN_001 - Connexion Réussie Avec Credentials Valides
    [Documentation]    Vérifier qu'un utilisateur peut se connecter
    [Tags]    smoke    positif
    Given L'utilisateur est sur la page login
    When L'utilisateur saisit username valide
    And L'utilisateur saisit password valide
    And L'utilisateur clique sur connexion
    Then La connexion doit réussir

TC_LOGIN_002 - Échec Connexion Username Invalide
    [Documentation]    Vérifier le message d'erreur avec username invalide
    [Tags]    negatif
    Given L'utilisateur est sur la page login
    When L'utilisateur saisit username invalide
    And L'utilisateur saisit password valide
    And L'utilisateur clique sur connexion
    Then Un message d'erreur doit apparaitre

TC_LOGIN_003 - Échec Connexion Password Invalide
    [Documentation]    Vérifier le message d'erreur avec password invalide
    [Tags]    negatif
    Given L'utilisateur est sur la page login
    When L'utilisateur saisit username valide
    And L'utilisateur saisit password invalide
    And L'utilisateur clique sur connexion
    Then Un message d'erreur doit apparaitre

TC_LOGIN_004 - Vérification Redirection Si Déjà Connecté
    [Documentation]    Si l'utilisateur est déjà connecté, il est redirigé
    [Tags]    positif
    Given L'utilisateur se connecte avec succès
    When L'utilisateur tente d'accéder à la page login
    Then Il doit être sur la page d'accueil

*** Keywords ***
# Keywords Gherkin
L'utilisateur est sur la page login
    Aller Sur Page Login

L'utilisateur saisit username valide
    Saisir Username    ${TEST_USER_USERNAME}

L'utilisateur saisit password valide
    Saisir Mot De Passe    ${TEST_USER_PASSWORD}

L'utilisateur clique sur connexion
    Cliquer Bouton Connexion

La connexion doit réussir
    Attendre Connexion Réussie

L'utilisateur saisit username invalide
    Saisir Username    ${INVALID_USERNAME}

Un message d'erreur doit apparaitre
    Vérifier Message Erreur Login    ${ERROR_MSG_INVALID}

L'utilisateur saisit password invalide
    Saisir Mot De Passe    ${INVALID_PASSWORD}

L'utilisateur se connecte avec succès
    Se Connecter Avec Utilisateur Test

L'utilisateur tente d'accéder à la page login
    Go To    ${URL_LOGIN}
    Sleep    2s

Il doit être sur la page d'accueil
    Vérifier Sur Page Index

Fermer Navigateur Et Screenshot
    Run Keyword If Test Failed    Capture Page Screenshot
    Close Browser