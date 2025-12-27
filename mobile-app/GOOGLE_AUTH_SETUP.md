# Guide de Configuration Google Sign-In pour Collège Révisions

Ce guide vous explique étape par étape comment configurer l'authentification Google pour votre application.

## Prérequis

- Un compte Google
- Votre projet Supabase déjà créé
- L'URL de callback Supabase (vous la trouverez dans Supabase)

## Étape 1 : Obtenir l'URL de Callback Supabase

1. Connectez-vous à [Supabase](https://supabase.com)
2. Allez dans votre projet **college-revisions**
3. Cliquez sur **Authentication** dans le menu de gauche
4. Cliquez sur **Providers**
5. Trouvez **Google** dans la liste
6. Vous verrez une URL de callback qui ressemble à :
   ```
   https://xxxxxxxxxxxxx.supabase.co/auth/v1/callback
   ```
7. **COPIEZ cette URL** - vous en aurez besoin plus tard

## Étape 2 : Créer un Projet Google Cloud

1. Allez sur [Google Cloud Console](https://console.cloud.google.com/)
2. Connectez-vous avec votre compte Google
3. En haut à gauche, cliquez sur le menu déroulant du projet
4. Cliquez sur **NEW PROJECT** (Nouveau Projet)
5. Configurez le projet :
   - **Project name** : `College Revisions` (ou le nom de votre choix)
   - **Organization** : Laissez vide si vous n'en avez pas
6. Cliquez sur **CREATE** (Créer)
7. Attendez quelques secondes que le projet soit créé
8. Sélectionnez le nouveau projet dans le menu déroulant

## Étape 3 : Configurer l'Écran de Consentement OAuth

1. Dans le menu de gauche de Google Cloud Console, allez dans :
   **APIs & Services** > **OAuth consent screen**

2. Choisissez **External** (Externe) puis cliquez sur **CREATE**

3. Remplissez le formulaire :
   - **App name** : `Collège Révisions`
   - **User support email** : Votre email
   - **App logo** : (optionnel) Vous pouvez ajouter un logo plus tard
   - **App domain** :
     - Application home page : **LAISSEZ VIDE**
     - Application privacy policy link : **LAISSEZ VIDE**
     - Application terms of service link : **LAISSEZ VIDE**
   - **Authorized domains** : **LAISSEZ VIDE** (ne mettez rien ici - cette section n'est pas obligatoire en mode Testing)
   - **Developer contact information** : Votre email

4. Cliquez sur **SAVE AND CONTINUE**

   ⚠️ **Note importante** : Si vous voyez une erreur "Invalid domain", c'est normal - ignorez simplement la section "Authorized domains" et laissez-la vide. Elle n'est nécessaire qu'en mode Production.

5. Dans **Scopes** (Portées) :
   - Cliquez sur **ADD OR REMOVE SCOPES**
   - Sélectionnez :
     - `.../auth/userinfo.email`
     - `.../auth/userinfo.profile`
   - Cliquez sur **UPDATE**
   - Cliquez sur **SAVE AND CONTINUE**

6. Dans **Test users** :
   - Cliquez sur **+ ADD USERS**
   - Ajoutez votre email (pour tester)
   - Cliquez sur **SAVE AND CONTINUE**

7. Vérifiez le résumé et cliquez sur **BACK TO DASHBOARD**

## Étape 4 : Créer les Identifiants OAuth

1. Dans le menu de gauche, allez dans :
   **APIs & Services** > **Credentials**

2. Cliquez sur **+ CREATE CREDENTIALS** en haut
3. Sélectionnez **OAuth client ID**

4. Configurez l'ID client :
   - **Application type** : Sélectionnez **Web application**
   - **Name** : `College Revisions Web Client`

5. Dans **Authorized JavaScript origins** :
   - Cliquez sur **+ ADD URI**
   - Ajoutez : `https://VOTRE_PROJET.supabase.co`
     (Remplacez VOTRE_PROJET par votre vraie URL Supabase)

6. Dans **Authorized redirect URIs** :
   - Cliquez sur **+ ADD URI**
   - Ajoutez l'URL de callback Supabase que vous avez copiée à l'étape 1
     (ex: `https://xxxxxxxxxxxxx.supabase.co/auth/v1/callback`)

7. Cliquez sur **CREATE**

8. Une popup s'affiche avec :
   - **Your Client ID** : Une longue chaîne comme `123456789-abc...apps.googleusercontent.com`
   - **Your Client Secret** : Une chaîne comme `GOCSPX-...`

9. **COPIEZ ET SAUVEGARDEZ** ces deux valeurs dans un endroit sûr !
   - Vous pouvez aussi télécharger le JSON si proposé

## Étape 5 : Configurer Supabase avec les Identifiants Google

1. Retournez sur [Supabase](https://supabase.com)
2. Allez dans votre projet
3. **Authentication** > **Providers**
4. Trouvez **Google** et cliquez dessus
5. Activez le toggle **Enable Sign in with Google**
6. Remplissez les champs :
   - **Client ID (for OAuth)** : Collez le Client ID de Google
   - **Client Secret (for OAuth)** : Collez le Client Secret de Google
7. Cliquez sur **Save**

## Étape 6 : Tester l'Authentification Google

1. Redémarrez votre application mobile si elle est déjà lancée
2. Sur l'écran de connexion, cliquez sur **🔍 Continuer avec Google**
3. Une page Google OAuth devrait s'ouvrir
4. Connectez-vous avec votre compte Google de test
5. Acceptez les permissions demandées
6. Vous devriez être redirigé vers l'application et connecté !

## Configuration pour iOS (Obligatoire pour le simulateur/appareil iOS)

Pour que Google Sign-In fonctionne sur iOS, vous devez ajouter un URL Scheme :

1. Ouvrez votre fichier `app.json`
2. Ajoutez cette configuration dans la section `"ios"` :

```json
{
  "expo": {
    "ios": {
      "supportsTablet": true,
      "bundleIdentifier": "com.college.revisions",
      "config": {
        "googleSignIn": {
          "reservedClientId": "357047683676-d7m0oslo7oui1tc6vra4f9anf3vc33au.apps.googleusercontent.com"
        }
      }
    }
  }
}
```

Remplacez `VOTRE_CLIENT_ID_ICI` par le Client ID complet de Google.

## Configuration pour Android

Pour Android, vous devrez créer un identifiant OAuth supplémentaire :

1. Dans Google Cloud Console, retournez dans **Credentials**
2. Cliquez sur **+ CREATE CREDENTIALS** > **OAuth client ID**
3. Sélectionnez **Android**
4. Configurez :
   - **Name** : `College Revisions Android`
   - **Package name** : `com.college.revisions` (même que dans app.json)
   - **SHA-1 certificate fingerprint** :
     - Pour le développement, obtenez-le avec :
       ```bash
       keytool -keystore ~/.android/debug.keystore -list -v
       ```
       (Mot de passe par défaut : `android`)
5. Cliquez sur **CREATE**

## Problèmes Courants

### "Error 400: redirect_uri_mismatch"
- Vérifiez que l'URL de callback dans Google Cloud est exactement la même que celle de Supabase
- Vérifiez qu'il n'y a pas d'espace avant/après l'URL

### "Access blocked: This app's request is invalid"
- Assurez-vous d'avoir ajouté `supabase.co` dans les Authorized domains de l'écran de consentement OAuth
- Vérifiez que vous avez bien configuré l'écran de consentement (Étape 3)

### L'authentification ne fonctionne pas sur iOS/Android
- Vérifiez que vous avez bien configuré les URL schemes (voir sections iOS et Android ci-dessus)
- Pour iOS, assurez-vous que le Client ID est correctement ajouté dans app.json

### "This app is blocked" lors de la connexion
- Votre application est en mode "Testing" dans Google Cloud
- Ajoutez votre compte Google dans les "Test users" (Étape 3.6)
- OU publiez votre application en production (dans OAuth consent screen > PUBLISH APP)

## Mode Production

Quand vous serez prêt à lancer l'application en production :

1. Allez dans **APIs & Services** > **OAuth consent screen**
2. Cliquez sur **PUBLISH APP**
3. Votre application sera en attente de vérification par Google
4. Une fois approuvée, tous les utilisateurs pourront s'authentifier

**Note** : Pour une application éducative à usage limité, le mode "Testing" peut suffire. Vous pouvez ajouter jusqu'à 100 comptes test.

## Ressources

- [Documentation Supabase Auth](https://supabase.com/docs/guides/auth/social-login/auth-google)
- [Documentation Google OAuth](https://developers.google.com/identity/protocols/oauth2)
- [Google Cloud Console](https://console.cloud.google.com/)

---

✅ Une fois configuré, vos utilisateurs pourront se connecter rapidement avec leur compte Google !
