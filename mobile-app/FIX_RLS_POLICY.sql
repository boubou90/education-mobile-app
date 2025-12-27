-- CORRECTION DES POLITIQUES RLS POUR L'INSCRIPTION
-- Exécutez ce code dans Supabase SQL Editor pour corriger l'erreur d'inscription

-- 1. Supprimer les anciennes politiques
DROP POLICY IF EXISTS "Users can insert own profile" ON profiles;
DROP POLICY IF EXISTS "Users can view own profile" ON profiles;
DROP POLICY IF EXISTS "Users can update own profile" ON profiles;

-- 2. Créer de nouvelles politiques qui fonctionnent correctement

-- Permettre à n'importe qui de créer un profil (nécessaire pour l'inscription)
CREATE POLICY "Enable insert for authenticated users only"
  ON profiles FOR INSERT
  TO authenticated
  WITH CHECK (true);

-- Permettre aux utilisateurs de voir leur propre profil
CREATE POLICY "Enable read access for users based on user_id"
  ON profiles FOR SELECT
  TO authenticated
  USING (auth.uid() = id);

-- Permettre aux utilisateurs de mettre à jour leur propre profil
CREATE POLICY "Enable update for users based on user_id"
  ON profiles FOR UPDATE
  TO authenticated
  USING (auth.uid() = id)
  WITH CHECK (auth.uid() = id);

-- Vérifier que RLS est bien activé
ALTER TABLE profiles ENABLE ROW LEVEL SECURITY;

-- Afficher les politiques créées (pour vérification)
SELECT schemaname, tablename, policyname, permissive, roles, cmd, qual, with_check
FROM pg_policies
WHERE tablename = 'profiles';
