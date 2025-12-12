# 🤖 Automation Testing - E-Commerce Application with Robot Framework

![Robot Framework](https://img.shields.io/badge/Robot%20Framework-7.1.1-00C853?style=for-the-badge&logo=robot-framework)
![Python](https://img.shields.io/badge/Python-3.10-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Selenium](https://img.shields.io/badge/Selenium-6.6.1-43B02A?style=for-the-badge&logo=selenium)
![License](https://img.shields.io/badge/License-MIT-yellow.svg?style=for-the-badge)

## 📋 Table des Matières

- [À Propos](#à-propos)
- [Fonctionnalités Testées](#fonctionnalités-testées)
- [Architecture du Projet](#architecture-du-projet)
- [Prérequis](#prérequis)
- [Installation](#installation)
- [Configuration](#configuration)
- [Exécution des Tests](#exécution-des-tests)
- [Rapports de Tests](#rapports-de-tests)
- [CI/CD avec GitHub Actions](#cicd-avec-github-actions)
- [Structure des Tests](#structure-des-tests)
- [Résultats](#résultats)
- [Contribution](#contribution)
- [Auteur](#auteur)
- [License](#license)

---

## 🎯 À Propos

Ce projet présente une **suite de tests automatisés end-to-end (E2E)** pour une application e-commerce développée en PHP. 

Utilisant **Robot Framework** et **SeleniumLibrary**, les tests valident les fonctionnalités critiques de l'application, notamment l'authentification et la gestion du panier d'achat.

### 🔑 Objectifs

- ✅ Automatiser les tests de régression
- ✅ Valider les fonctionnalités critiques (login, panier)
- ✅ Détecter les bugs avant la mise en production
- ✅ Garantir la qualité du code via CI/CD
- ✅ Fournir des rapports de tests détaillés

---

## 🛠️ Fonctionnalités Testées

### 🔐 Module Authentification (4 tests)

| Test | Description | Type |
|------|-------------|------|
| **TC_LOGIN_001** | Connexion avec identifiants valides | Positif ✅ |
| **TC_LOGIN_002** | Tentative avec username invalide | Négatif 🔒 |
| **TC_LOGIN_003** | Tentative avec password invalide | Négatif 🔒 |
| **TC_LOGIN_004** | Redirection si déjà connecté | UX 🎨 |

### 🛒 Module Panier (6 tests)

| Test | Description | Type |
|------|-------------|------|
| **TC_CART_001** | Accès panier sans connexion | Sécurité 🔒 |
| **TC_CART_002** | Affichage panier vide | Fonctionnel ✅ |
| **TC_CART_003** | Vérification titre de page | UI/UX 🎨 |
| **TC_CART_004** | Navigation vers la page panier | Navigation 🧭 |
| **TC_CART_005** | Affichage nom utilisateur | Session 👤 |
| **TC_CART_006** | Présence du menu navigation | Layout 📐 |

---

## 🏗️ Architecture du Projet
```
mon_projet_test/
│
├── 📁 tests/                          # Suites de tests
│   ├── 01_authentification/
│   │   └── test_login.robot          # Tests de connexion
│   ├── 02_panier/
│   │   └── test_panier.robot         # Tests du panier
│   └── 00_demo_ci/
│       └── test_google.robot         # Tests CI/CD
│
├── 📁 resources/                      # Ressources réutilisables
│   ├── keywords/                     # Actions personnalisées
│   │   ├── common_keywords.robot    # Keywords génériques
│   │   ├── auth_keywords.robot      # Keywords authentification
│   │   └── cart_keywords.robot      # Keywords panier
│   │
│   ├── page_objects/                 # Localisateurs d'éléments
│   │   ├── login_page.robot         # Éléments page login
│   │   └── cart_page.robot          # Éléments page panier
│   │
│   └── variables/                    # Configuration
│       ├── config.robot             # URLs, timeouts, navigateur
│       └── test_data.robot          # Données de test
│
├── 📁 results/                        # Rapports générés (gitignore)
│   ├── log.html
│   ├── report.html
│   └── output.xml
│
├── 📁 .github/workflows/              # CI/CD GitHub Actions
│   └── robot-tests.yml
│
├── 📄 requirements.txt                # Dépendances Python
├── 📄 README.md                       # Documentation
└── 📄 .gitignore                      # Fichiers à ignorer
```

### 🎨 Pattern Utilisé : Page Object Model (POM)

Le projet utilise le **Page Object Model** pour séparer :
- 🎯 **Page Objects** : Localisation des éléments UI
- 🔑 **Keywords** : Actions métier réutilisables
- 📋 **Tests** : Scénarios de test en langage naturel (Gherkin)

---

## 🔧 Prérequis

### Logiciels Requis

- 🐍 **Python** 3.8+ ([Télécharger](https://www.python.org/downloads/))
- 🌐 **Google Chrome** ou **Chromium** (dernière version)
- 🔧 **ChromeDriver** (installation automatique via webdriver-manager)
- 🗄️ **WAMP/XAMPP** (pour l'application PHP locale)
- 📦 **Git** ([Télécharger](https://git-scm.com/downloads))

### Vérification de l'Installation
```bash
# Vérifier Python
python --version
# Sortie attendue : Python 3.10.x

# Vérifier pip
pip --version

# Vérifier Git
git --version
```

---

## 📦 Installation

### 1. Cloner le Repository
```bash
git clone https://github.com/VOTRE_USERNAME/mon_projet_test.git
cd mon_projet_test
```

### 2. Créer un Environnement Virtuel (Recommandé)
```bash
# Windows
python -m venv venv
venv\Scripts\activate

# Linux/Mac
python3 -m venv venv
source venv/bin/activate
```

### 3. Installer les Dépendances
```bash
pip install -r requirements.txt
```

### 4. Vérifier l'Installation
```bash
robot --version
# Sortie : Robot Framework 7.1.1 (Python 3.10.x on win32)
```

---

## ⚙️ Configuration

### 1. Configurer l'Application à Tester

Modifiez `resources/variables/config.robot` selon votre environnement :
```robotframework
*** Variables ***
# URL de l'application (à adapter)
${BASE_URL}                 http://localhost/projetphpvf

# Navigateur à utiliser
${BROWSER}                  Chrome
${HEADLESS}                 False    # True pour mode sans interface

# Base de données
${DB_HOST}                  127.0.0.1
${DB_NAME}                  projetphpvf_db
${DB_USER}                  root
${DB_PASSWORD}              ${EMPTY}
```

### 2. Créer un Utilisateur de Test

Exécutez ce script SQL dans phpMyAdmin :
```sql
-- Créer un utilisateur de test
INSERT INTO users (username, password, role) 
VALUES ('testuser', '$2y$10$VOTRE_HASH_ICI', 'client');
```

Ou utilisez ce script PHP pour générer le hash :
```php
<?php
echo password_hash('Test123456', PASSWORD_DEFAULT);
?>
```

Puis mettez à jour `resources/variables/test_data.robot` :
```robotframework
*** Variables ***
${TEST_USER_USERNAME}       testuser
${TEST_USER_PASSWORD}       Test123456
```

---

## 🚀 Exécution des Tests

### Tests de Base
```bash
# Exécuter TOUS les tests
robot tests/

# Exécuter une suite spécifique
robot tests/01_authentification/test_login.robot
robot tests/02_panier/test_panier.robot

# Exécuter un test spécifique
robot -t "TC_LOGIN_001*" tests/01_authentification/test_login.robot
```

### Tests Avancés
```bash
# Exécuter avec tags
robot --include smoke tests/
robot --include positif tests/
robot --exclude negatif tests/

# Mode headless (sans interface)
robot --variable HEADLESS:True tests/

# Avec un navigateur spécifique
robot --variable BROWSER:Firefox tests/

# Générer les rapports dans un dossier spécifique
robot --outputdir results/$(date +%Y%m%d_%H%M%S) tests/

# Avec un nom de rapport personnalisé
robot --name "Tests E-Commerce" --outputdir results tests/
```

### Tests en Parallèle (Pabot)
```bash
# Installer pabot
pip install robotframework-pabot

# Exécuter en parallèle (4 processus)
pabot --processes 4 tests/
```

---

## 📊 Rapports de Tests

Après chaque exécution, 3 fichiers sont générés dans `results/` :

### 1. **report.html** 📈
- Vue d'ensemble des tests
- Statistiques de succès/échec
- Graphiques visuels

### 2. **log.html** 📝
- Détails pas à pas de chaque test
- Screenshots en cas d'échec
- Messages d'erreur détaillés

### 3. **output.xml** 🗂️
- Format XML pour intégration CI/CD
- Utilisé pour générer des rapports combinés

### Ouvrir les Rapports
```bash
# Windows
start results/report.html

# Linux
xdg-open results/report.html

# Mac
open results/report.html
```

### Exemple de Rapport

![Exemple de rapport](https://via.placeholder.com/800x400/00C853/FFFFFF?text=Robot+Framework+Report)

---

## 🔄 CI/CD avec GitHub Actions

### Configuration Automatique

Le projet inclut un workflow GitHub Actions qui s'exécute automatiquement à chaque push.

**Fichier :** `.github/workflows/robot-tests.yml`

### Déclencheurs

- ✅ À chaque **push** sur `main`
- ✅ À chaque **pull request**
- ✅ Exécution **manuelle** via l'onglet Actions

### Voir les Résultats

1. Allez sur votre repository GitHub
2. Cliquez sur l'onglet **Actions**
3. Sélectionnez le dernier workflow
4. Téléchargez les **Artifacts** pour voir les rapports

### Badge de Statut

Ajoutez ce badge à votre README pour afficher le statut des tests :
```markdown
![Tests Status](https://github.com/VOTRE_USERNAME/mon_projet_test/workflows/Tests%20Automatisés%20E-Commerce/badge.svg)
```

---

## 📚 Structure des Tests

### Exemple de Test (Gherkin Style)
```robotframework
*** Test Cases ***
TC_LOGIN_001 - Connexion Réussie Avec Credentials Valides
    [Documentation]    Vérifier qu'un utilisateur peut se connecter
    [Tags]    smoke    authentification    positif
    
    Given L'utilisateur est sur la page login
    When L'utilisateur saisit username valide
    And L'utilisateur saisit password valide
    And L'utilisateur clique sur connexion
    Then La connexion doit réussir
    And L'utilisateur doit être redirigé vers la page d'accueil
```

### Keywords Personnalisés
```robotframework
*** Keywords ***
Se Connecter Avec Utilisateur Test
    [Documentation]    Connexion avec l'utilisateur de test par défaut
    Aller Sur Page Login
    Saisir Username    ${TEST_USER_USERNAME}
    Saisir Mot De Passe    ${TEST_USER_PASSWORD}
    Cliquer Bouton Connexion
    Attendre Connexion Réussie
```

---

## 📈 Résultats

### Statistiques Actuelles
```
╔════════════════════════════════════════╗
║       RÉSULTATS DES TESTS             ║
╠════════════════════════════════════════╣
║  Total de Tests      : 10             ║
║  Tests Réussis       : 10 (100%)  ✅  ║
║  Tests Échoués       : 0  (0%)    ❌  ║
║  Temps d'Exécution   : ~55 secondes   ║
╚════════════════════════════════════════╝
```

### Couverture de Test

| Module | Tests | Couverture |
|--------|-------|-----------|
| Authentification | 4 | ✅ 100% |
| Panier | 6 | ✅ 100% |
| **Total** | **10** | **✅ 100%** |

---

## 🤝 Contribution

Les contributions sont les bienvenues ! Pour contribuer :

1. **Fork** le projet
2. Créez une **branche** pour votre fonctionnalité (`git checkout -b feature/AmazingFeature`)
3. **Committez** vos changements (`git commit -m 'Add some AmazingFeature'`)
4. **Push** vers la branche (`git push origin feature/AmazingFeature`)
5. Ouvrez une **Pull Request**

### Guidelines

- ✅ Suivez le style de code existant
- ✅ Ajoutez des tests pour les nouvelles fonctionnalités
- ✅ Mettez à jour la documentation si nécessaire
- ✅ Vérifiez que tous les tests passent avant de soumettre

---

## 🐛 Signaler un Bug

Si vous trouvez un bug, merci de créer une **Issue** avec :

- 📝 Description détaillée du problème
- 🔄 Étapes pour reproduire
- 💻 Environnement (OS, Python, Browser)
- 📸 Screenshots si applicable

---

## 📞 Contact

**Auteur :** Votre Nom

- 📧 Email : votre.email@example.com
- 💼 LinkedIn : [Votre Profil](https://linkedin.com/in/votre-profil)
- 🐙 GitHub : [@votre-username](https://github.com/votre-username)

---

## 📝 License

Ce projet est sous licence **MIT**. Voir le fichier [LICENSE](LICENSE) pour plus de détails.

---

## 🙏 Remerciements

- [Robot Framework](https://robotframework.org/) - Framework de test
- [SeleniumLibrary](https://github.com/robotframework/SeleniumLibrary) - Bibliothèque Selenium
- [GitHub Actions](https://github.com/features/actions) - CI/CD

---

## 📖 Ressources Additionnelles

- 📚 [Documentation Robot Framework](https://robotframework.org/robotframework/)
- 📚 [SeleniumLibrary Keywords](https://robotframework.org/SeleniumLibrary/SeleniumLibrary.html)
- 📚 [Robot Framework User Guide](https://robotframework.org/robotframework/latest/RobotFrameworkUserGuide.html)
- 🎓 [Robot Framework Tutorial](https://github.com/robotframework/QuickStartGuide)

---

<div align="center">

**⭐ Si ce projet vous a aidé, n'hésitez pas à lui donner une étoile ! ⭐**

Made with ❤️ and 🤖 Robot Framework

</div>