*** Variables ***
# Locators Page Index/Home

# Section principale
${HOME_SECTION}             id=home
${SERVICES_SECTION}         id=services

# Titre Services
${SERVICES_TITLE}           xpath=//h2[contains(text(),'Services')]

# Cartes de services
${SERVICE_CARDS}            css=.card
${STORE_LINK}               xpath=//a[@href='store.php']
${CREATE_PC_LINK}           xpath=//a[@href='createpc.php']
${PC_REPAIR_LINK}           xpath=//a[@href='pcrepaire.php']
${DELIVERY_LINK}            xpath=//a[@href='delevry.php']
${CLIENT_SERVICE_LINK}      xpath=//a[@href='ServiceClient.php']
${AFTER_SALES_LINK}         xpath=//a[@href='aftersale.php']