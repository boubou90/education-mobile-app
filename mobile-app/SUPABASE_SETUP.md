# Guide de Configuration Supabase pour Collège Révisions

Ce guide vous explique comment configurer Supabase pour activer l'authentification et le suivi des utilisateurs dans l'application.

## Étape 1 : Créer un compte Supabase

1. Allez sur [https://supabase.com](https://supabase.com)
2. Cliquez sur "Start your project" ou "Sign in"
3. Créez un compte (vous pouvez utiliser GitHub pour vous connecter)

## Étape 2 : Créer un nouveau projet

1. Une fois connecté, cliquez sur "New Project"
2. Choisissez votre organisation ou créez-en une nouvelle
3. Configurez votre projet :
   - **Name** : `college-revisions` (ou un nom de votre choix)
   - **Database Password** : Choisissez un mot de passe fort et NOTEZ-LE
   - **Region** : Choisissez "West EU (Paris)" pour de meilleures performances en France
   - **Pricing Plan** : Sélectionnez "Free" (gratuit jusqu'à 500MB)
4. Cliquez sur "Create new project"
5. Attendez 1-2 minutes que le projet soit créé

## Étape 3 : Récupérer vos clés API

1. Dans votre projet Supabase, allez dans **Settings** (icône ⚙️ en bas à gauche)
2. Cliquez sur **API** dans le menu de gauche
3. Vous verrez deux informations importantes :
   - **Project URL** : `https://xxxxxxxxxxxxx.supabase.co`
   - **anon public** key : Une longue clé qui commence par `eyJhbGc...`
4. **COPIEZ ces deux valeurs**

## Étape 4 : Configurer l'application

1. Ouvrez le fichier `config/supabase.js` dans le projet
2. Remplacez les valeurs :

```javascript
const supabaseUrl = 'VOTRE_PROJECT_URL_ICI';
const supabaseAnonKey = 'VOTRE_ANON_KEY_ICI';
```

Par exemple :
```javascript
const supabaseUrl = 'https://abcdefghijklm.supabase.co';
const supabaseAnonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...';
```

## Étape 5 : Créer la table des profils utilisateurs

1. Dans Supabase, allez dans **SQL Editor** (icône </> dans le menu de gauche)
2. Cliquez sur "New query"
3. Copiez et collez ce code SQL :

```sql
-- Créer la table des profils utilisateurs
CREATE TABLE profiles (
  id UUID REFERENCES auth.users ON DELETE CASCADE PRIMARY KEY,
  email TEXT UNIQUE NOT NULL,
  prenom TEXT NOT NULL,
  nom TEXT NOT NULL,
  classe TEXT,
  etablissement TEXT,
  date_naissance TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Activer Row Level Security (RLS)
ALTER TABLE profiles ENABLE ROW LEVEL SECURITY;

-- Politique : Les utilisateurs peuvent voir leur propre profil
CREATE POLICY "Users can view own profile"
  ON profiles FOR SELECT
  USING (auth.uid() = id);

-- Politique : Les utilisateurs peuvent mettre à jour leur propre profil
CREATE POLICY "Users can update own profile"
  ON profiles FOR UPDATE
  USING (auth.uid() = id);

-- Politique : Permettre l'insertion lors de l'inscription
CREATE POLICY "Users can insert own profile"
  ON profiles FOR INSERT
  WITH CHECK (auth.uid() = id);

-- Créer une table pour les statistiques de quiz (optionnel)
CREATE TABLE quiz_stats (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES auth.users ON DELETE CASCADE NOT NULL,
  subject TEXT NOT NULL,
  score INTEGER NOT NULL,
  total_questions INTEGER NOT NULL,
  completed_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Activer RLS pour les statistiques
ALTER TABLE quiz_stats ENABLE ROW LEVEL SECURITY;

-- Politique : Les utilisateurs peuvent voir leurs propres stats
CREATE POLICY "Users can view own stats"
  ON quiz_stats FOR SELECT
  USING (auth.uid() = user_id);

-- Politique : Les utilisateurs peuvent insérer leurs propres stats
CREATE POLICY "Users can insert own stats"
  ON quiz_stats FOR INSERT
  WITH CHECK (auth.uid() = user_id);
```

4. Cliquez sur "Run" pour exécuter le code
5. Vous devriez voir le message "Success. No rows returned"

## Étape 6 : Configurer les fournisseurs d'authentification

### Authentification Email/Password (déjà activée par défaut)
- Rien à faire, c'est déjà configuré !

### Authentification Google (optionnel)

1. Allez dans **Authentication** > **Providers** dans Supabase
2. Trouvez "Google" dans la liste
3. Activez le toggle "Enable Sign in with Google"
4. Suivez les instructions pour créer un projet Google Cloud et obtenir :
   - Client ID
   - Client Secret
5. Collez ces valeurs dans Supabase et sauvegardez

### Authentification Apple (optionnel)

1. Dans **Authentication** > **Providers**, trouvez "Apple"
2. Activez "Enable Sign in with Apple"
3. Suivez les instructions pour configurer Sign in with Apple
4. Vous aurez besoin d'un compte Apple Developer (99€/an)

## Étape 7 : Tester l'application

1. Relancez votre application (si elle est déjà lancée, rechargez-la)
2. Vous devriez voir l'écran de connexion
3. Cliquez sur "Inscris-toi" et créez un compte de test
4. Vérifiez votre email pour confirmer le compte
5. Connectez-vous avec vos identifiants

## Étape 8 : Voir les statistiques d'utilisation

Pour voir combien d'élèves utilisent votre application :

1. Allez dans **Authentication** > **Users** dans Supabase
   - Vous verrez la liste de tous les utilisateurs inscrits
   - Nombre total d'utilisateurs en haut de la page

2. Pour des statistiques avancées :
   - Allez dans **SQL Editor**
   - Exécutez cette requête :

```sql
-- Nombre total d'utilisateurs
SELECT COUNT(*) as total_users FROM auth.users;

-- Utilisateurs par classe
SELECT classe, COUNT(*) as count
FROM profiles
GROUP BY classe
ORDER BY count DESC;

-- Utilisateurs par établissement
SELECT etablissement, COUNT(*) as count
FROM profiles
GROUP BY etablissement
ORDER BY count DESC;

-- Nouveaux utilisateurs par jour (7 derniers jours)
SELECT
  DATE(created_at) as date,
  COUNT(*) as new_users
FROM profiles
WHERE created_at >= NOW() - INTERVAL '7 days'
GROUP BY DATE(created_at)
ORDER BY date DESC;
```

3. Pour un tableau de bord visuel :
   - Installez un outil comme Metabase ou Grafana
   - Connectez-le à votre base de données Supabase
   - Créez des graphiques personnalisés

## Configuration de la confirmation d'email (optionnel)

Par défaut, Supabase envoie un email de confirmation. Pour le personnaliser :

1. Allez dans **Authentication** > **Email Templates**
2. Vous pouvez personnaliser :
   - **Confirm signup** : Email de confirmation d'inscription
   - **Reset password** : Email de réinitialisation du mot de passe
   - **Magic link** : Email de connexion magique

## Sécurité et bonnes pratiques

1. **Ne jamais** commiter vos clés Supabase dans Git
2. Utilisez des variables d'environnement en production
3. Activez toujours Row Level Security (RLS) sur vos tables
4. Vérifiez régulièrement les logs dans **Logs & Monitoring**

## Support et ressources

- Documentation Supabase : [https://supabase.com/docs](https://supabase.com/docs)
- Documentation Auth : [https://supabase.com/docs/guides/auth](https://supabase.com/docs/guides/auth)
- Discord Supabase : [https://discord.supabase.com](https://discord.supabase.com)

## Problèmes courants

### "Invalid API key"
- Vérifiez que vous avez bien copié la **anon public** key (pas la service_role)
- Vérifiez qu'il n'y a pas d'espace avant/après la clé

### "Email not confirmed"
- Vérifiez votre boîte email (et spam)
- Dans Supabase, vous pouvez désactiver la confirmation email dans **Authentication** > **Settings** > décochez "Enable email confirmations"

### "Row Level Security policy violation"
- Assurez-vous d'avoir bien exécuté toutes les requêtes SQL de l'étape 5

---

✅ Une fois la configuration terminée, votre application sera prête à accueillir des utilisateurs !
