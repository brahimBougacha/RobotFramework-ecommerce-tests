*** Settings ***
Library           DatabaseLibrary
Resource          ../variables/config.robot

*** Keywords ***
Connexion Base De Données
    [Documentation]    Se connecter à la base de données MySQL
    Connect To Database    pymysql
    ...    ${DB_NAME}
    ...    ${DB_USER}
    ...    ${DB_PASSWORD}
    ...    ${DB_HOST}
    ...    ${DB_PORT}

Déconnexion Base De Données
    [Documentation]    Fermer la connexion à la base
    Disconnect From Database

Vérifier Utilisateur Existe BDD
    [Arguments]    ${email}
    [Documentation]    Vérifier qu'un utilisateur existe dans la base
    ${result}=    Query    SELECT COUNT(*) as count FROM users WHERE email='${email}'
    ${count}=    Set Variable    ${result[0][0]}
    Should Be Equal As Numbers    ${count}    1

Obtenir ID Utilisateur
    [Arguments]    ${email}
    [Documentation]    Récupérer l'ID d'un utilisateur
    ${result}=    Query    SELECT id FROM users WHERE email='${email}'
    ${user_id}=    Set Variable    ${result[0][0]}
    [Return]    ${user_id}

Vérifier Commande Dans BDD
    [Arguments]    ${user_id}
    [Documentation]    Vérifier qu'une commande existe pour un utilisateur
    ${result}=    Query    SELECT COUNT(*) as count FROM commandes WHERE user_id=${user_id}
    ${count}=    Set Variable    ${result[0][0]}
    Should Be True    ${count} > 0    Aucune commande trouvée

Obtenir Nombre Produits Categorie
    [Arguments]    ${categorie}
    [Documentation]    Compter le nombre de produits d'une catégorie
    ${result}=    Query    SELECT COUNT(*) as count FROM produits WHERE categorie='${categorie}'
    ${count}=    Set Variable    ${result[0][0]}
    [Return]    ${count}

Supprimer Utilisateur Test
    [Arguments]    ${email}
    [Documentation]    Supprimer un utilisateur de test
    Execute Sql String    DELETE FROM users WHERE email='${email}'

Nettoyer Commandes Test
    [Arguments]    ${user_id}
    [Documentation]    Supprimer les commandes de test
    Execute Sql String    DELETE FROM commandes WHERE user_id=${user_id}
    Execute Sql String    DELETE FROM ligne_commande WHERE commande_id NOT IN (SELECT id FROM commandes)

Vérifier Stock Produit
    [Arguments]    ${product_id}
    [Documentation]    Vérifier le stock d'un produit
    ${result}=    Query    SELECT stock FROM produits WHERE id=${product_id}
    ${stock}=    Set Variable    ${result[0][0]}
    [Return]    ${stock}