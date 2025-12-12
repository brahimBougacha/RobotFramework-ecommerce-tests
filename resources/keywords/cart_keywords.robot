*** Settings ***
Library           SeleniumLibrary
Resource          ../page_objects/cart_page.robot
Resource          ../page_objects/product_page.robot
Resource          ../variables/config.robot
Resource          ../variables/test_data.robot

*** Keywords ***
Aller Sur Page Panier
    [Documentation]    Naviguer vers la page panier (Commande.php)
    Go To    ${URL_PANIER}
    Sleep    4s

Vérifier Panier Vide
    [Documentation]    Vérifier que le panier est vide
    Wait Until Page Contains    panier est vide    timeout=10s

Vérifier Panier Non Vide
    [Documentation]    Vérifier que le panier contient des produits
    Wait Until Page Contains Element    ${CART_TABLE}    timeout=10s
    Page Should Not Contain    panier est vide

Ajouter Produit Au Panier Depuis Store
    [Arguments]    ${nom_produit}
    [Documentation]    Ajouter un produit au panier depuis la page store
    Go To    ${URL_STORE}
    Sleep    2s
    
    # Attendre que la page se charge
    Wait Until Page Contains Element    css=.product-card    timeout=${TIMEOUT}
    
    # Trouver et cliquer sur le bouton "Ajouter au panier" du produit
    ${add_button}=    Set Variable    xpath=//div[contains(text(),'${nom_produit}')]/ancestor::div[contains(@class,'product')]//button[contains(text(),'Ajouter') or contains(text(),'panier')]
    
    # Si le locator ci-dessus ne fonctionne pas, essayer une approche plus simple
    ${button_exists}=    Run Keyword And Return Status    
    ...    Page Should Contain Element    ${add_button}
    
    Run Keyword If    ${button_exists}
    ...    Click Button    ${add_button}
    ...    ELSE
    ...    Click Button    xpath=(//button[contains(text(),'Ajouter')])[1]
    
    Sleep    2s

Obtenir Nombre Produits Dans Panier
    [Documentation]    Retourne le nombre de produits dans le panier
    Aller Sur Page Panier
    
    ${est_vide}=    Run Keyword And Return Status    Page Should Contain    panier est vide
    
    Run Keyword If    ${est_vide}    Return From Keyword    0
    
    ${count}=    Get Element Count    ${CART_TABLE_ROWS}
    [Return]    ${count}

Vérifier Produit Dans Panier
    [Arguments]    ${nom_produit}
    [Documentation]    Vérifier qu'un produit spécifique est dans le panier
    Aller Sur Page Panier
    Page Should Contain    ${nom_produit}

Supprimer Produit Du Panier
    [Arguments]    ${nom_produit}
    [Documentation]    Supprimer un produit spécifique du panier
    Aller Sur Page Panier
    
    # Trouver le bouton supprimer pour ce produit
    ${delete_button}=    Set Variable    xpath=//tr[contains(.,'${nom_produit}')]//button[@name='supprimer_produit']
    Wait Until Element Is Visible    ${delete_button}    timeout=10s
    Click Button    ${delete_button}
    
    # Attendre que la page se recharge
    Sleep    2s

Valider Commande
    [Documentation]    Cliquer sur le bouton Valider la commande
    Aller Sur Page Panier
    Wait Until Element Is Visible    ${CART_VALIDATE_BUTTON}    timeout=10s
    Click Button    ${CART_VALIDATE_BUTTON}
    
    # Attendre le message de confirmation
    Sleep    2s

Vérifier Message Commande Validée
    [Documentation]    Vérifier que le message de succès s'affiche
    Wait Until Page Contains    succès    timeout=10s

Vérifier Panier Vidé Après Validation
    [Documentation]    Vérifier que le panier est vide après validation
    Aller Sur Page Panier
    Vérifier Panier Vide

Obtenir Liste Produits Dans Panier
    [Documentation]    Retourne la liste des noms de produits dans le panier
    Aller Sur Page Panier
    
    ${est_vide}=    Run Keyword And Return Status    Page Should Contain    panier est vide
    Run Keyword If    ${est_vide}    Return From Keyword    @{EMPTY}
    
    @{produits}=    Create List
    ${rows_count}=    Get Element Count    ${CART_TABLE_ROWS}
    
    FOR    ${i}    IN RANGE    1    ${rows_count}+1
        ${nom}=    Get Text    xpath=(//table//tbody//tr)[${i}]//td[1]
        Append To List    ${produits}    ${nom}
    END
    
    [Return]    @{produits}

Vider Le Panier Complètement
    [Documentation]    Vider tous les produits du panier
    Aller Sur Page Panier
    
    ${est_vide}=    Run Keyword And Return Status    Page Should Contain    panier est vide
    Return From Keyword If    ${est_vide}
    
    # Supprimer tous les produits un par un
    @{produits}=    Obtenir Liste Produits Dans Panier
    FOR    ${produit}    IN    @{produits}
        Supprimer Produit Du Panier    ${produit}
        Sleep    1s
    END