-- Verification des donnees inserees

-- Compter les chapitres
SELECT 'CHAPITRES' as type, COUNT(*) as nombre 
FROM chapters 
WHERE grade_id IN (SELECT id FROM grades WHERE slug = '4eme')
AND subject_id IN (SELECT id FROM subjects WHERE slug = 'mathematiques');

-- Lister les chapitres
SELECT title, slug, order_index
FROM chapters
WHERE grade_id IN (SELECT id FROM grades WHERE slug = '4eme')
AND subject_id IN (SELECT id FROM subjects WHERE slug = 'mathematiques')
ORDER BY order_index;

-- Compter les lecons
SELECT 'LECONS' as type, COUNT(*) as nombre
FROM lessons
WHERE chapter_id IN (
  SELECT id FROM chapters
  WHERE grade_id IN (SELECT id FROM grades WHERE slug = '4eme')
  AND subject_id IN (SELECT id FROM subjects WHERE slug = 'mathematiques')
);

-- Compter les questions de quiz
SELECT 'QUIZ' as type, COUNT(*) as nombre
FROM quiz_questions
WHERE chapter_id IN (
  SELECT id FROM chapters
  WHERE grade_id IN (SELECT id FROM grades WHERE slug = '4eme')
  AND subject_id IN (SELECT id FROM subjects WHERE slug = 'mathematiques')
);
