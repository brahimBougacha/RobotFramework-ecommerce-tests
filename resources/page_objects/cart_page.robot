*** Variables ***
# Locators Page Panier (Commande.php)

# Titres et sections
${CART_TITLE}                   xpath=//h2[contains(text(),'Votre Panier')]
${CART_EMPTY_MESSAGE}           xpath=//p[contains(text(),'panier est vide')]

# Tableau du panier
${CART_TABLE}                   css=table
${CART_TABLE_ROWS}              css=table tbody tr
${CART_PRODUCT_NAME}            xpath=//table//td[1]
${CART_PRODUCT_PRICE}           xpath=//table//td[2]
${CART_PRODUCT_QUANTITY}        xpath=//table//td[3]

# Boutons d'action
${CART_DELETE_BUTTON}           xpath=//button[@name='supprimer_produit']
${CART_VALIDATE_BUTTON}         xpath=//button[@name='valider_commande']

# Messages
${CART_SUCCESS_MESSAGE}         xpath=//p[contains(text(),'succès')]
${CART_ERROR_MESSAGE}           xpath=//p[contains(text(),'vide')]

# Formulaires
${CART_DELETE_FORM}             css=form[method='post']
${CART_PRODUCT_NAME_INPUT}      name=nom_produit

# Pour localiser un produit spécifique
# Utiliser : xpath=//tr[contains(.,'NOM_PRODUIT')]