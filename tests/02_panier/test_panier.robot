*** Settings ***
Documentation     Suite de tests pour la fonctionnalité Panier
Resource          ../../resources/keywords/common_keywords.robot
Resource          ../../resources/keywords/auth_keywords.robot
Resource          ../../resources/keywords/cart_keywords.robot
Suite Setup       Suite Setup Panier
Suite Teardown    Suite Teardown Panier
Test Setup        Test Setup Panier
Test Teardown     Test Teardown Panier

*** Test Cases ***
TC_CART_001 - Accès Panier Sans Connexion
    [Documentation]    Vérifier qu'un utilisateur non connecté voit le message de connexion requise
    [Tags]    panier    negatif    security
    Given L'utilisateur n'est pas connecté
    When L'utilisateur accède à la page panier
    Then Le message connexion requise doit s'afficher

TC_CART_002 - Affichage Panier Vide Client Connecté
    [Documentation]    Vérifier l'affichage d'un panier vide pour un client connecté
    [Tags]    panier    positif    priority_high
    Given L'utilisateur est connecté en tant que client
    When L'utilisateur accède à la page panier avec panier vide
    Then Le message panier vide doit s'afficher

TC_CART_003 - Vérifier Titre Page Panier
    [Documentation]    Vérifier que la page panier affiche le bon titre
    [Tags]    panier    positif    smoke
    Given L'utilisateur est connecté en tant que client
    When L'utilisateur accède à la page panier
    Then Le titre panier doit s'afficher

TC_CART_004 - Navigation Vers Page Panier
    [Documentation]    Vérifier qu'on peut accéder à la page panier
    [Tags]    panier    positif    navigation
    Given L'utilisateur est connecté en tant que client
    When L'utilisateur navigue vers la page panier
    Then L'URL doit contenir panier.php

TC_CART_005 - Vérification Nom Utilisateur Dans Header
    [Documentation]    Vérifier que le nom de l'utilisateur connecté s'affiche
    [Tags]    panier    positif    ui
    Given L'utilisateur est connecté en tant que client
    When L'utilisateur accède à la page panier
    Then Le nom utilisateur doit être visible

TC_CART_006 - Vérification Menu Navigation
    [Documentation]    Vérifier que le menu de navigation est présent
    [Tags]    panier    positif    ui
    Given L'utilisateur est connecté en tant que client
    When L'utilisateur accède à la page panier
    Then Le menu navigation doit être visible

*** Keywords ***
# ===== SETUP / TEARDOWN =====
Suite Setup Panier
    Log    === DÉBUT DES TESTS PANIER ===
    Log    URL Panier utilisée: ${URL_PANIER}

Suite Teardown Panier
    Log    === FIN DES TESTS PANIER ===

Test Setup Panier
    Ouvrir Navigateur    ${BASE_URL}

Test Teardown Panier
    Run Keyword If Test Failed    Capture Page Screenshot
    Close Browser

# ===== KEYWORDS GHERKIN =====

# Test Case 1
L'utilisateur n'est pas connecté
    Log    Utilisateur non connecté - aucune session

L'utilisateur accède à la page panier
    Go To    ${URL_PANIER}
    Sleep    3s

Le message connexion requise doit s'afficher
    # Selon votre description : "Vous devez être connecté pour accéder à cette page."
    Wait Until Page Contains    Vous devez être connecté    timeout=10s
    Page Should Contain    Vous devez être connecté pour accéder à cette page

# Test Case 2
L'utilisateur est connecté en tant que client
    Se Connecter Avec Utilisateur Test

L'utilisateur accède à la page panier avec panier vide
    Aller Sur Page Panier

Le message panier vide doit s'afficher
    # Selon votre screenshot : "Votre panier est vide."
    Wait Until Page Contains    Votre panier est vide    timeout=10s
    Page Should Contain    Votre panier est vide

# Test Case 3
Le titre panier doit s'afficher
    # Selon votre screenshot : "Votre Panier"
    Wait Until Page Contains    Votre Panier    timeout=10s
    Page Should Contain    Votre Panier

# Test Case 4
L'utilisateur navigue vers la page panier
    Go To    ${URL_PANIER}
    Sleep    3s

L'URL doit contenir panier.php
    # CORRECTION : Vérifier panier.php au lieu de Commande.php
    ${current_url}=    Get Location
    Should Contain    ${current_url}    panier.php
    Log    URL actuelle: ${current_url}

# Test Case 5
Le nom utilisateur doit être visible
    # Selon vos tests précédents : "Bienvenue, oussema!"
    Page Should Contain    Bienvenue
    # OU vérifier le username spécifique
    Page Should Contain    ${TEST_USER_USERNAME}

# Test Case 6
Le menu navigation doit être visible
    Page Should Contain    Home
    Page Should Contain    Services
    Page Should Contain    About