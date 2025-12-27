-- NETTOYAGE DES DONNEES MATHEMATIQUES 4EME EXISTANTES
-- Executez ce script AVANT d inserer le contenu officiel

DO $$
DECLARE
  v_math_id UUID;
  v_4eme_id UUID;
BEGIN
  -- Recuperer les IDs
  SELECT id INTO v_math_id FROM subjects WHERE slug = 'mathematiques';
  SELECT id INTO v_4eme_id FROM grades WHERE slug = '4eme';

  -- Supprimer les questions de quiz liees aux chapitres de maths 4eme
  DELETE FROM quiz_questions
  WHERE chapter_id IN (
    SELECT id FROM chapters
    WHERE subject_id = v_math_id AND grade_id = v_4eme_id
  );

  -- Supprimer les lecons liees aux chapitres de maths 4eme
  DELETE FROM lessons
  WHERE chapter_id IN (
    SELECT id FROM chapters
    WHERE subject_id = v_math_id AND grade_id = v_4eme_id
  );

  -- Supprimer les chapitres de maths 4eme
  DELETE FROM chapters
  WHERE subject_id = v_math_id AND grade_id = v_4eme_id;

  RAISE NOTICE '============================================';
  RAISE NOTICE 'Nettoyage termine !';
  RAISE NOTICE 'Anciennes donnees Maths 4eme supprimees';
  RAISE NOTICE '============================================';
  RAISE NOTICE '';
  RAISE NOTICE 'Vous pouvez maintenant executer :';
  RAISE NOTICE '1. MATHS_4EME_OFFICIEL.sql';
  RAISE NOTICE '2. MATHS_4EME_OFFICIEL_PARTIE2.sql';
  RAISE NOTICE '3. MATHS_4EME_QUIZ_OFFICIEL.sql';
  RAISE NOTICE '============================================';

END $$;
