*** Variables ***
# Locators Page Login - CORRIGÉS selon votre Login.php

# Champs de formulaire (utilisent NAME, pas ID)
${LOGIN_USERNAME_INPUT}     name=username
${LOGIN_PASSWORD_INPUT}     name=password
${LOGIN_SUBMIT_BTN}         css=input[type='submit']

# Messages d'erreur
${LOGIN_ERROR_MSG}          css=.alert-danger

# Liens
${FORGOT_PASSWORD_LINK}     xpath=//a[contains(text(),'Forgot Password')]
${LINK_REGISTER}            xpath=//a[contains(text(),'Signup')]

# Titre de la page
${LOGIN_TITLE}              xpath=//h1[contains(text(),'Login')]

# Formulaire
${LOGIN_FORM}               xpath=//form[@method='post']