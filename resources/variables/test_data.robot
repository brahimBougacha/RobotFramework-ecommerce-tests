*** Variables ***
# ⚠️ IMPORTANT : Créez d'abord cet utilisateur dans votre base de données !

# Utilisateur de Test Principal
${TEST_USER_USERNAME}       oussema
${TEST_USER_PASSWORD}       oussema123
${TEST_USER_ROLE}           client

# Utilisateur Admin (si vous en avez un)
${ADMIN_USERNAME}           admin
${ADMIN_PASSWORD}           admin123
${ADMIN_ROLE}               admin

# Credentials Invalides pour tests négatifs
${INVALID_USERNAME}         usernotexist
${INVALID_PASSWORD}         wrongpassword123

# Messages d'erreur attendus (selon votre Login.php)
${ERROR_MSG_INVALID}        incorrect

# ===== DONNÉES PRODUITS POUR TESTS PANIER =====
# ⚠️ ADAPTEZ ces noms selon vos vrais produits dans la BDD

# Produits Gaming PC (exemples)
${PRODUCT_GAMING_PC_1}      gaming-pc-i3-10100f-gtx-1050-ti
${PRODUCT_GAMING_PC_2}      gaming-pc-ryzen-5-3600-rtx-2060-6g-ram-8go
${PRODUCT_GAMING_PC_PRICE}  1000

# Produits Gaming Laptop (exemples)
${PRODUCT_LAPTOP_1}         pc-portable-msi-gaming-gf63-thin-9sc-897xfr-tunisi
${PRODUCT_LAPTOP_2}         pc-portable-msi-gf65thin-156-i7-10750h-16go-512go-
${PRODUCT_LAPTOP_PRICE}     1500

# Produits Components (exemples)
${PRODUCT_COMPONENT_1}      carry-pack
${PRODUCT_COMPONENT_2}      bora-offer
${PRODUCT_COMPONENT_PRICE}  100

# Produit générique pour tests
${TEST_PRODUCT_NAME}        gaming-pc-i3-10100f-gtx-1050-ti
${TEST_PRODUCT_PRICE}       1000
${TEST_PRODUCT_QUANTITY}    1