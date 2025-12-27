-- Vérifier les politiques RLS (Row Level Security) pour les tables
-- Ces politiques peuvent bloquer l'accès aux données même si elles existent

-- 1. Vérifier si RLS est activé sur les tables importantes
SELECT
    schemaname,
    tablename,
    rowsecurity as rls_enabled
FROM pg_tables
WHERE schemaname = 'public'
  AND tablename IN ('chapters', 'lessons', 'quiz_questions', 'subjects', 'grades')
ORDER BY tablename;

-- 2. Lister toutes les politiques RLS existantes
SELECT
    schemaname,
    tablename,
    policyname,
    permissive,
    roles,
    cmd,
    qual,
    with_check
FROM pg_policies
WHERE schemaname = 'public'
  AND tablename IN ('chapters', 'lessons', 'quiz_questions', 'subjects', 'grades')
ORDER BY tablename, policyname;

-- 3. Si RLS est activé mais qu'il n'y a pas de politiques,
--    créer des politiques pour permettre la lecture publique
-- DÉCOMMENTEZ ces lignes si nécessaire après avoir vérifié les résultats ci-dessus:

-- ALTER TABLE chapters ENABLE ROW LEVEL SECURITY;
-- ALTER TABLE lessons ENABLE ROW LEVEL SECURITY;
-- ALTER TABLE quiz_questions ENABLE ROW LEVEL SECURITY;

-- CREATE POLICY "Allow public read access on chapters"
--   ON chapters FOR SELECT
--   USING (true);

-- CREATE POLICY "Allow public read access on lessons"
--   ON lessons FOR SELECT
--   USING (true);

-- CREATE POLICY "Allow public read access on quiz_questions"
--   ON quiz_questions FOR SELECT
--   USING (true);
