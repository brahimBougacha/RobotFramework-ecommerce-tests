*** Settings ***
Library           SeleniumLibrary
Resource          ../page_objects/product_page.robot
Resource          ../variables/config.robot

*** Keywords ***
Aller Sur Categorie Gaming PC
    [Documentation]    Aller sur la page Gaming PC
    Go To    ${URL_GAMING_PC}
    Wait Until Page Contains Element    ${PRODUCT_CARD}    timeout=${TIMEOUT}

Aller Sur Categorie Gaming Laptop
    [Documentation]    Aller sur la page Gaming Laptop
    Go To    ${URL_GAMING_LAPTOP}
    Wait Until Page Contains Element    ${PRODUCT_CARD}    timeout=${TIMEOUT}

Aller Sur Categorie Components
    [Documentation]    Aller sur la page Components
    Go To    ${URL_COMPONENTS}
    Wait Until Page Contains Element    ${PRODUCT_CARD}    timeout=${TIMEOUT}

Rechercher Produit
    [Arguments]    ${nom_produit}
    [Documentation]    Rechercher un produit
    Input Text    ${SEARCH_INPUT}    ${nom_produit}
    Click Button    ${SEARCH_BTN}
    Wait Until Page Contains    ${nom_produit}    timeout=${TIMEOUT}

Vérifier Affichage Produits
    [Documentation]    Vérifier que des produits sont affichés
    ${count}=    Get Element Count    ${PRODUCT_CARD}
    Should Be True    ${count} > 0    Aucun produit trouvé

Cliquer Sur Détails Produit
    [Arguments]    ${nom_produit}
    [Documentation]    Cliquer sur les détails d'un produit
    ${details_btn}=    Set Variable    xpath=//div[contains(.,'${nom_produit}')]//a[contains(@class,'btn-details')]
    Click Element    ${details_btn}
    Wait Until Page Contains    Description    timeout=${TIMEOUT}

Filtrer Par Prix
    [Arguments]    ${prix_min}    ${prix_max}
    [Documentation]    Filtrer les produits par prix
    Select From List By Value    ${PRICE_FILTER}    ${prix_min}-${prix_max}
    Sleep    2s    # Attendre le chargement des résultats

Obtenir Liste Produits Affiches
    [Documentation]    Retourne la liste des noms de produits affichés
    @{products}=    Create List
    ${count}=    Get Element Count    ${PRODUCT_NAME}
    FOR    ${i}    IN RANGE    1    ${count}+1
        ${name}=    Get Text    xpath=(//h3[@class='product-name'])[${i}]
        Append To List    ${products}    ${name}
    END
    [Return]    @{products}