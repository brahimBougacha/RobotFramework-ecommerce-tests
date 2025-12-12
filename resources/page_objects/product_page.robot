*** Variables ***
# Locators Pages Produits (store.php, GamingPC.php, etc.)

# Cartes produits
${PRODUCT_CARD}                 css=.product-card
${PRODUCT_CARDS_LIST}           css=.product-card
${PRODUCT_NAME}                 css=.product-name
${PRODUCT_PRICE}                css=.product-price
${PRODUCT_IMAGE}                css=.product-image

# Boutons
${ADD_TO_CART_BUTTON}           xpath=//button[contains(text(),'Ajouter au panier')]
${BUY_NOW_BUTTON}               xpath=//button[contains(text(),'Acheter')]

# Recherche et filtres
${SEARCH_INPUT}                 id=search
${SEARCH_BUTTON}                id=search-btn
${CATEGORY_FILTER}              id=category

# Messages de confirmation
${ADD_TO_CART_SUCCESS}          xpath=//*[contains(text(),'ajouté au panier')]