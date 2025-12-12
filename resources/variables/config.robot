*** Variables ***
# Configuration Application
${BASE_URL}                 http://projetv4
${BROWSER}                  Chrome
${HEADLESS}                 False
${IMPLICIT_WAIT}            10
${TIMEOUT}                  30s

# URLs Principales
${URL_INDEX}                ${BASE_URL}/index.php
${URL_LOGIN}                ${BASE_URL}/Login.php
${URL_REGISTER}             ${BASE_URL}/Registre.php
${URL_LOGOUT}               ${BASE_URL}/Logout.php

# URLs Produits
${URL_STORE}                ${BASE_URL}/store.php
${URL_GAMING_PC}            ${BASE_URL}/GamingPC.php
${URL_GAMING_LAPTOP}        ${BASE_URL}/gamingLaptop.php
${URL_COMPONENTS}           ${BASE_URL}/Componets.php
${URL_OFFICE_PC}            ${BASE_URL}/officepc.php
${URL_GAMING_ACCESSORIES}   ${BASE_URL}/aftersale.php
${URL_STORAGE}              ${BASE_URL}/

# URLs Commande et Panier
${URL_PANIER}               ${BASE_URL}/panier.php
${URL_COMMANDE}             ${BASE_URL}/Commande.php
${URL_PAYMENT}              ${BASE_URL}/payment.php

# URLs Services
${URL_CREATE_PC}            ${BASE_URL}/createpc.php
${URL_PC_REPAIR}            ${BASE_URL}/pcrepaire.php
${URL_DELIVERY}             ${BASE_URL}/delevry.php
${URL_SERVICE_CLIENT}       ${BASE_URL}/ServiceClient.php
${URL_RECLAMATION}          ${BASE_URL}/reclamation.php
${URL_AFTER_SALES}          ${BASE_URL}/aftersale.php

# Screenshots
${SCREENSHOT_DIR}           ${CURDIR}/../../results/screenshots