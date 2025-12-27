# Guide de Configuration Apple Sign-In pour Collège Révisions

Ce guide vous explique étape par étape comment configurer l'authentification Apple pour votre application.

## ⚠️ Prérequis IMPORTANTS

**ATTENTION** : Pour utiliser Apple Sign-In, vous DEVEZ avoir :
1. Un **Apple Developer Program** actif (99€/an)
2. Accès à [Apple Developer Console](https://developer.apple.com)
3. Un **Bundle ID** pour votre application

**Sans un compte Apple Developer payant, Apple Sign-In ne fonctionnera PAS**, même en mode développement.

## Étape 1 : Obtenir l'URL de Callback Supabase

1. Connectez-vous à [Supabase](https://supabase.com)
2. Allez dans votre projet **college-revisions**
3. Cliquez sur **Authentication** dans le menu de gauche
4. Cliquez sur **Providers**
5. Trouvez **Apple** dans la liste
6. Vous verrez une URL de callback qui ressemble à :
   ```
   https://xxxxxxxxxxxxx.supabase.co/auth/v1/callback
   ```
7. **COPIEZ cette URL** - vous en aurez besoin plus tard

## Étape 2 : Créer un App ID dans Apple Developer

1. Allez sur [Apple Developer Console](https://developer.apple.com/account)
2. Connectez-vous avec votre compte Apple Developer
3. Allez dans **Certificates, Identifiers & Profiles**
4. Cliquez sur **Identifiers** dans le menu de gauche
5. Cliquez sur le bouton **+** pour créer un nouvel identifiant
6. Sélectionnez **App IDs** et cliquez sur **Continue**
7. Sélectionnez **App** et cliquez sur **Continue**
8. Configurez l'App ID :
   - **Description** : `College Revisions`
   - **Bundle ID** : Sélectionnez **Explicit** et entrez : `com.college.revisions`
     (Utilisez le même Bundle ID que dans votre `app.json`)
9. Dans **Capabilities**, faites défiler et **cochez** :
   - ✅ **Sign In with Apple**
10. Cliquez sur **Continue** puis **Register**

## Étape 3 : Créer un Service ID

1. Restez dans **Certificates, Identifiers & Profiles**
2. Cliquez sur **Identifiers** dans le menu de gauche
3. Cliquez sur le bouton **+** pour créer un nouvel identifiant
4. Cette fois, sélectionnez **Services IDs** et cliquez sur **Continue**
5. Configurez le Service ID :
   - **Description** : `College Revisions Web Service`
   - **Identifier** : `com.college.revisions.service`
     (Doit être différent du Bundle ID, ajoutez `.service` à la fin)
6. Cochez **Sign In with Apple**
7. Cliquez sur **Configure** à côté de "Sign In with Apple"
8. Dans la fenêtre qui s'ouvre :
   - **Primary App ID** : Sélectionnez `College Revisions` (l'App ID créé à l'étape 2)
   - **Domains and Subdomains** : Cliquez sur **+** et ajoutez :
     ```
     VOTRE_PROJET.supabase.co
     ```
     (Remplacez VOTRE_PROJET par votre vraie URL Supabase, sans https://)

     Exemple : `dierdcenwjctnisasrsh.supabase.co`

   - **Return URLs** : Cliquez sur **+** et ajoutez l'URL de callback Supabase complète :
     ```
     https://VOTRE_PROJET.supabase.co/auth/v1/callback
     ```
9. Cliquez sur **Save**
10. Cliquez sur **Continue** puis **Register**

## Étape 4 : Créer une Clé (Key) pour Sign In with Apple

1. Toujours dans **Certificates, Identifiers & Profiles**
2. Cliquez sur **Keys** dans le menu de gauche
3. Cliquez sur le bouton **+** pour créer une nouvelle clé
4. Configurez la clé :
   - **Key Name** : `College Revisions Sign In Key`
   - Cochez **Sign In with Apple**
5. Cliquez sur **Configure** à côté de "Sign In with Apple"
6. Sélectionnez **Primary App ID** : `College Revisions`
7. Cliquez sur **Save**
8. Cliquez sur **Continue** puis **Register**
9. **⚠️ IMPORTANT** : Une page s'affiche avec :
   - **Key ID** : Une chaîne comme `ABC123DEFG`
   - Un bouton **Download** pour télécharger le fichier `.p8`

   **ATTENTION** : Vous ne pourrez télécharger cette clé qu'UNE SEULE FOIS !

10. **Téléchargez le fichier `.p8`** et **sauvegardez-le en lieu sûr**
11. **Notez le Key ID** quelque part

## Étape 5 : Récupérer votre Team ID

1. Dans Apple Developer Console, allez en haut à droite
2. Cliquez sur votre nom ou **Account**
3. Vous verrez **Team ID** dans la section Membership
4. **Copiez ce Team ID** (c'est une chaîne comme `AB12CD34EF`)

## Étape 6 : Configurer Supabase avec les Identifiants Apple

1. Retournez sur [Supabase](https://supabase.com)
2. Allez dans votre projet
3. **Authentication** > **Providers**
4. Trouvez **Apple** et cliquez dessus
5. Activez le toggle **Enable Sign in with Apple**
6. Remplissez les champs :

   - **Services ID** : Collez le Service ID créé à l'étape 3
     ```
     com.college.revisions.service
     ```

   - **Client ID (for OAuth)** : **MÊME VALEUR** que Services ID
     ```
     com.college.revisions.service
     ```

   - **Secret Key** : Vous devez créer un JWT (JSON Web Token)

     **Option 1 - Utiliser un générateur en ligne** :
     - Allez sur [https://jwt.io](https://jwt.io)
     - Ça devient compliqué, passez à l'Option 2

     **Option 2 - Laisser Supabase générer pour vous** :
     - Cliquez sur "Generate a secret"
     - Vous devrez fournir :
       - **Team ID** (récupéré à l'étape 5)
       - **Key ID** (récupéré à l'étape 4)
       - **Private Key** : Ouvrez le fichier `.p8` téléchargé avec un éditeur de texte et copiez tout le contenu
       - **Client ID** : `com.college.revisions.service`

     - Supabase générera automatiquement le secret

7. Cliquez sur **Save**

## Étape 7 : Configurer votre application React Native

Votre fichier `app.json` doit déjà contenir la configuration iOS :

```json
{
  "expo": {
    "ios": {
      "supportsTablet": true,
      "bundleIdentifier": "com.college.revisions",
      "usesAppleSignIn": true
    }
  }
}
```

Assurez-vous que `usesAppleSignIn` est bien à `true`.

## Étape 8 : Tester l'Authentification Apple

### Sur le Web (localhost)

⚠️ **Apple Sign-In ne fonctionne PAS sur localhost** par défaut. Apple nécessite HTTPS et un domaine enregistré.

**Solutions** :
1. Déployer votre application sur un serveur avec HTTPS
2. Utiliser un service de tunneling comme ngrok
3. Tester uniquement sur un appareil iOS réel ou simulateur

### Sur iOS (Simulateur ou Appareil Réel)

1. Compilez votre application avec :
   ```bash
   npx expo run:ios
   ```
   OU utilisez Expo Go (mais avec limitations)

2. Sur l'écran de connexion, cliquez sur **🍎 Continuer avec Apple**
3. Une fenêtre Apple Sign-In devrait s'ouvrir
4. Connectez-vous avec votre Apple ID
5. Choisissez si vous voulez partager ou masquer votre email
6. Vous devriez être redirigé vers l'application et connecté !

## Problèmes Courants

### "Invalid client" ou "Client ID not found"
- Vérifiez que le Service ID dans Supabase est exactement le même que celui créé dans Apple Developer
- Assurez-vous que le Service ID est bien activé pour Sign In with Apple

### "Invalid redirect_uri"
- Vérifiez que l'URL de callback dans Apple Developer correspond EXACTEMENT à celle de Supabase
- Pas d'espace avant/après l'URL
- Doit inclure `https://`

### "Invalid domain"
- Assurez-vous d'avoir ajouté le domaine Supabase SANS `https://` dans les "Domains and Subdomains"
- Exemple correct : `abc123.supabase.co`
- Exemple incorrect : `https://abc123.supabase.co`

### Apple Sign-In ne fonctionne pas sur le web en local
- Normal ! Apple nécessite HTTPS
- Testez sur iOS ou déployez sur un serveur HTTPS

### "This app is not approved for Sign in with Apple"
- Votre App ID doit avoir la capability "Sign In with Apple" activée (Étape 2)
- Attendez quelques minutes que les changements se propagent

## Mode Production

Quand vous serez prêt à lancer l'application :

1. Vérifiez que tous vos identifiants Apple sont corrects
2. Mettez à jour les Return URLs avec votre domaine de production
3. Testez sur plusieurs appareils iOS
4. Soumettez votre app sur l'App Store (Apple vérifiera l'implémentation de Sign In with Apple)

## Limitations et Notes

- **Apple oblige** toutes les apps iOS qui utilisent des connexions tierces (Google, Facebook, etc.) à **AUSSI** proposer Sign In with Apple
- Les utilisateurs peuvent choisir de masquer leur vrai email → Apple génère un email relais
- La première connexion renvoie le nom complet, les connexions suivantes ne renvoient que l'ID utilisateur
- **Compte Apple Developer requis** (99€/an) - pas de version gratuite pour Sign In with Apple

## Ressources

- [Documentation Apple Sign In](https://developer.apple.com/sign-in-with-apple/)
- [Documentation Supabase Apple Auth](https://supabase.com/docs/guides/auth/social-login/auth-apple)
- [Apple Developer Console](https://developer.apple.com/account)

---

✅ Une fois configuré, vos utilisateurs iOS pourront se connecter rapidement et en toute sécurité avec leur Apple ID !

**Note importante** : Si vous n'avez pas de compte Apple Developer payant, vous pouvez désactiver le bouton Apple Sign-In dans l'application. L'authentification Google et Email/Password fonctionnent parfaitement sans cela.
