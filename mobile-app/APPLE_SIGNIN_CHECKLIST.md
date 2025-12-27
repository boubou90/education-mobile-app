# ✅ Checklist Configuration Apple Sign-In

Ce fichier vous guide pas à pas pour configurer Apple Sign-In. Cochez les cases au fur et à mesure.

---

## 📋 Informations à collecter pendant la configuration

Notez toutes ces valeurs dans ce fichier au fur et à mesure :

### Informations de base
- [ ] **Team ID** : `__________________`
- [ ] **Bundle ID** : `com.college.revisions` ✅ (déjà configuré)
- [ ] **Service ID** : `com.college.revisions.service` (à créer)

### Informations Supabase
- [ ] **Supabase Project URL** : `https://dierdcenwjctnisasrsh.supabase.co` ✅
- [ ] **Supabase Callback URL** : `https://dierdcenwjctnisasrsh.supabase.co/auth/v1/callback`

### Clé Sign In with Apple
- [ ] **Key ID** : `__________________`
- [ ] **Fichier .p8 téléchargé** : ✅ / ❌
- [ ] **Emplacement du fichier .p8** : `__________________`

---

## 🚀 Étapes de configuration

### PHASE 1 : Renouveler le compte Apple Developer

- [ ] **1.1** Aller sur [Apple Developer](https://developer.apple.com/account)
- [ ] **1.2** Se connecter avec votre Apple ID
- [ ] **1.3** Renouveler l'abonnement (99€)
- [ ] **1.4** Attendre la confirmation de paiement (peut prendre quelques minutes)

---

### PHASE 2 : Récupérer le Team ID

- [ ] **2.1** Dans Apple Developer Console, cliquer sur votre nom en haut à droite
- [ ] **2.2** Aller dans "Account" ou "Membership"
- [ ] **2.3** Copier le **Team ID** (format : `AB12CD34EF`)
- [ ] **2.4** Noter le Team ID ci-dessus ⬆️

---

### PHASE 3 : Créer l'App ID

- [ ] **3.1** Aller dans **Certificates, Identifiers & Profiles**
- [ ] **3.2** Cliquer sur **Identifiers** dans le menu de gauche
- [ ] **3.3** Cliquer sur le bouton **+** (en haut à droite)
- [ ] **3.4** Sélectionner **App IDs** et cliquer **Continue**
- [ ] **3.5** Sélectionner **App** et cliquer **Continue**
- [ ] **3.6** Remplir :
  - Description : `College Revisions`
  - Bundle ID : Sélectionner **Explicit** et entrer `com.college.revisions`
- [ ] **3.7** Dans **Capabilities**, cocher ✅ **Sign In with Apple**
- [ ] **3.8** Cliquer **Continue** puis **Register**
- [ ] **3.9** ✅ App ID créé avec succès !

---

### PHASE 4 : Créer le Service ID

- [ ] **4.1** Toujours dans **Identifiers**, cliquer sur **+** pour créer un nouvel identifiant
- [ ] **4.2** Sélectionner **Services IDs** et cliquer **Continue**
- [ ] **4.3** Remplir :
  - Description : `College Revisions Web Service`
  - Identifier : `com.college.revisions.service`
- [ ] **4.4** Cocher ✅ **Sign In with Apple**
- [ ] **4.5** Cliquer sur **Configure** à côté de "Sign In with Apple"
- [ ] **4.6** Dans la fenêtre popup :
  - Primary App ID : Sélectionner `College Revisions`
  - Domains and Subdomains : Cliquer **+** et ajouter :
    ```
    dierdcenwjctnisasrsh.supabase.co
    ```
    ⚠️ **SANS** `https://` devant !

  - Return URLs : Cliquer **+** et ajouter :
    ```
    https://dierdcenwjctnisasrsh.supabase.co/auth/v1/callback
    ```
    ⚠️ **AVEC** `https://` cette fois !

- [ ] **4.7** Cliquer **Save** dans la popup
- [ ] **4.8** Cliquer **Continue** puis **Register**
- [ ] **4.9** ✅ Service ID créé avec succès !

---

### PHASE 5 : Créer la Clé (Key) pour Sign In with Apple

- [ ] **5.1** Dans **Certificates, Identifiers & Profiles**, cliquer sur **Keys** (menu de gauche)
- [ ] **5.2** Cliquer sur le bouton **+**
- [ ] **5.3** Remplir :
  - Key Name : `College Revisions Sign In Key`
- [ ] **5.4** Cocher ✅ **Sign In with Apple**
- [ ] **5.5** Cliquer sur **Configure** à côté de "Sign In with Apple"
- [ ] **5.6** Sélectionner Primary App ID : `College Revisions`
- [ ] **5.7** Cliquer **Save**
- [ ] **5.8** Cliquer **Continue** puis **Register**
- [ ] **5.9** ⚠️ **TRÈS IMPORTANT** : Une page s'affiche avec :
  - **Key ID** : Noter cette valeur ci-dessus ⬆️ (format : `ABC123DEFG`)
  - Bouton **Download** : Télécharger le fichier `.p8`

  **ATTENTION** : Vous ne pourrez télécharger cette clé qu'UNE SEULE FOIS !

- [ ] **5.10** Télécharger le fichier `.p8` et le sauvegarder en lieu sûr
- [ ] **5.11** Noter l'emplacement du fichier ci-dessus ⬆️
- [ ] **5.12** Copier le **Key ID** ci-dessus ⬆️
- [ ] **5.13** ✅ Clé créée et téléchargée avec succès !

---

### PHASE 6 : Configurer Supabase

- [ ] **6.1** Aller sur [Supabase](https://supabase.com) et se connecter
- [ ] **6.2** Ouvrir le projet **college-revisions**
- [ ] **6.3** Aller dans **Authentication** > **Providers** (menu de gauche)
- [ ] **6.4** Trouver **Apple** dans la liste et cliquer dessus
- [ ] **6.5** Activer le toggle ✅ **Enable Sign in with Apple**
- [ ] **6.6** Remplir les champs :

  **Services ID** :
  ```
  com.college.revisions.service
  ```

  **Client ID (for OAuth)** :
  ```
  com.college.revisions.service
  ```
  ⚠️ Même valeur que Services ID !

- [ ] **6.7** Pour le **Secret Key**, vous avez 2 options :

  **Option A - Laisser Supabase générer (RECOMMANDÉ)** :
  - [ ] Cliquer sur "Generate a secret" ou le lien de génération
  - [ ] Remplir le formulaire :
    - Team ID : `__________` (noté en Phase 2)
    - Key ID : `__________` (noté en Phase 5)
    - Private Key : Ouvrir le fichier `.p8` avec un éditeur de texte, copier TOUT le contenu
    - Client ID : `com.college.revisions.service`
  - [ ] Cliquer sur "Generate" ou "Create secret"
  - [ ] Le secret sera automatiquement rempli

  **Option B - Générer manuellement avec jwt.io** :
  - [ ] Aller sur [https://jwt.io](https://jwt.io)
  - [ ] Suivre les instructions de génération de JWT
  - [ ] Coller le JWT généré dans le champ Secret

- [ ] **6.8** Vérifier que tous les champs sont remplis
- [ ] **6.9** Cliquer sur **Save**
- [ ] **6.10** ✅ Configuration Supabase terminée !

---

### PHASE 7 : Tester sur iOS

⚠️ **Apple Sign-In ne fonctionne PAS sur localhost web** (nécessite HTTPS)

**Test sur iOS Simulator ou appareil réel** :

- [ ] **7.1** Arrêter le serveur web si nécessaire
- [ ] **7.2** Lancer le simulateur iOS :
  ```bash
  cd /Users/admin/Downloads/essai-main/mobile-app
  npx expo run:ios
  ```

- [ ] **7.3** Attendre la compilation (peut prendre 5-10 minutes la première fois)
- [ ] **7.4** Une fois l'app lancée, aller sur l'écran de connexion
- [ ] **7.5** Cliquer sur **🍎 Continuer avec Apple**
- [ ] **7.6** Une fenêtre Apple Sign-In devrait s'ouvrir
- [ ] **7.7** Se connecter avec votre Apple ID de test
- [ ] **7.8** Choisir si vous voulez partager ou masquer votre email
- [ ] **7.9** Vérifier que vous êtes redirigé vers l'app et connecté
- [ ] **7.10** Aller dans **Mon Profil** pour vérifier que les informations sont là
- [ ] **7.11** Tester le bouton **✏️ Modifier** pour compléter votre profil
- [ ] **7.12** ✅ Apple Sign-In fonctionne !

---

## 🐛 Résolution de problèmes

### Erreur "Invalid client"
- [ ] Vérifier que le Service ID dans Supabase = `com.college.revisions.service`
- [ ] Vérifier que le Client ID dans Supabase = `com.college.revisions.service`
- [ ] Attendre 5-10 minutes que les changements Apple se propagent

### Erreur "Invalid redirect_uri"
- [ ] Vérifier que l'URL de callback est exactement :
  ```
  https://dierdcenwjctnisasrsh.supabase.co/auth/v1/callback
  ```
- [ ] Pas d'espace avant/après
- [ ] Bien avec `https://`

### Erreur "Invalid domain"
- [ ] Dans Apple Developer, vérifier que le domaine est :
  ```
  dierdcenwjctnisasrsh.supabase.co
  ```
- [ ] SANS `https://` dans "Domains and Subdomains"

### Le bouton ne fait rien sur le web
- [ ] Normal ! Apple Sign-In nécessite HTTPS
- [ ] Tester uniquement sur iOS ou déployer sur un serveur HTTPS

### "JWT decode error" ou "Invalid secret"
- [ ] Vérifier que vous avez bien copié TOUT le contenu du fichier `.p8`
- [ ] Incluant les lignes `-----BEGIN PRIVATE KEY-----` et `-----END PRIVATE KEY-----`
- [ ] Régénérer le secret dans Supabase si nécessaire

---

## 📝 Notes importantes

- ✅ L'application est déjà configurée côté code (bouton, fonction, trigger SQL)
- ✅ Le fichier `app.json` a déjà `usesAppleSignIn: true`
- ✅ Le système de complétion de profil fonctionne pour Apple comme pour Google
- ⚠️ Apple Sign-In ne fonctionne PAS sur localhost web (normal)
- ⚠️ La clé `.p8` ne peut être téléchargée qu'UNE SEULE FOIS
- 📱 Test requis sur iOS uniquement

---

## ✅ Checklist finale

- [ ] Compte Apple Developer renouvelé et payé
- [ ] Team ID récupéré et noté
- [ ] App ID créé avec Sign In with Apple
- [ ] Service ID créé et configuré
- [ ] Clé créée et fichier `.p8` téléchargé
- [ ] Key ID noté
- [ ] Supabase configuré avec tous les identifiants
- [ ] Test sur iOS réussi
- [ ] Profil complété après connexion Apple

---

**Une fois toutes les cases cochées, Apple Sign-In sera entièrement fonctionnel ! 🎉**

Revenez quand votre compte sera renouvelé et suivez cette checklist étape par étape.
