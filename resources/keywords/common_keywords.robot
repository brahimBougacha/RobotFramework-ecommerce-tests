*** Settings ***
Library           SeleniumLibrary
Resource          ../variables/config.robot

*** Keywords ***
Ouvrir Navigateur
    [Arguments]    ${url}
    [Documentation]    Ouvre le navigateur et accède à l'URL spécifiée
    Open Browser    ${url}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Implicit Wait    ${IMPLICIT_WAIT}

Fermer Navigateur
    [Documentation]    Ferme le navigateur
    Close Browser

Fermer Tous Les Navigateurs
    [Documentation]    Ferme tous les navigateurs ouverts
    Close All Browsers

Attendre Element Visible
    [Arguments]    ${locator}    ${timeout}=${TIMEOUT}
    [Documentation]    Attend qu'un élément soit visible
    Wait Until Element Is Visible    ${locator}    timeout=${timeout}

Attendre Element Cliquable
    [Arguments]    ${locator}    ${timeout}=${TIMEOUT}
    [Documentation]    Attend qu'un élément soit cliquable
    Wait Until Element Is Enabled    ${locator}    timeout=${timeout}

Capturer Screenshot En Cas Erreur
    [Documentation]    Prend un screenshot si le test échoue
    Run Keyword If Test Failed    Capture Page Screenshot

Attendre Chargement Page
    [Arguments]    ${timeout}=${TIMEOUT}
    [Documentation]    Attend que la page soit complètement chargée
    Wait Until Page Contains Element    tag=body    timeout=${timeout}

Scroller Vers Element
    [Arguments]    ${locator}
    [Documentation]    Scroll vers un élément spécifique
    Scroll Element Into View    ${locator}

Obtenir Texte Element
    [Arguments]    ${locator}
    [Documentation]    Récupère le texte d'un élément
    ${text}=    Get Text    ${locator}
    [Return]    ${text}

Vérifier Element Présent
    [Arguments]    ${locator}
    [Documentation]    Vérifie qu'un élément est présent sur la page
    Page Should Contain Element    ${locator}

Vérifier Element Absent
    [Arguments]    ${locator}
    [Documentation]    Vérifie qu'un élément n'est pas présent sur la page
    Page Should Not Contain Element    ${locator}

Vérifier Texte Présent
    [Arguments]    ${texte}
    [Documentation]    Vérifie qu'un texte est présent sur la page
    Page Should Contain    ${texte}

Attendre Et Cliquer
    [Arguments]    ${locator}    ${timeout}=${TIMEOUT}
    [Documentation]    Attend qu'un élément soit visible puis clique dessus
    Wait Until Element Is Visible    ${locator}    timeout=${timeout}
    Click Element    ${locator}

Saisir Texte Dans Champ
    [Arguments]    ${locator}    ${texte}
    [Documentation]    Saisit du texte dans un champ après l'avoir vidé
    Wait Until Element Is Visible    ${locator}
    Clear Element Text    ${locator}
    Input Text    ${locator}    ${texte}

Rafraichir Page
    [Documentation]    Rafraîchit la page courante
    Reload Page

Obtenir URL Courante
    [Documentation]    Retourne l'URL de la page courante
    ${url}=    Get Location
    [Return]    ${url}

Attendre URL Contient
    [Arguments]    ${texte}    ${timeout}=${TIMEOUT}
    [Documentation]    Attend que l'URL contienne un texte spécifique
    Wait Until Location Contains    ${texte}    timeout=${timeout}