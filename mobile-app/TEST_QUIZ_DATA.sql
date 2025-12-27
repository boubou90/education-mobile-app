-- Script de test pour vérifier les données quiz et leçons
-- Exécutez cela dans Supabase SQL Editor

-- 1. Vérifier les chapitres Math 4ème
SELECT
  'CHAPITRES' as type,
  c.id,
  c.title,
  c.order_index
FROM chapters c
JOIN subjects s ON c.subject_id = s.id
JOIN grades g ON c.grade_id = g.id
WHERE s.slug = 'mathematiques'
  AND g.slug = '4eme'
ORDER BY c.order_index;

-- 2. Compter les leçons par chapitre
SELECT
  'LECONS PAR CHAPITRE' as type,
  c.title as chapitre,
  COUNT(l.id) as nombre_lecons
FROM chapters c
JOIN subjects s ON c.subject_id = s.id
JOIN grades g ON c.grade_id = g.id
LEFT JOIN lessons l ON l.chapter_id = c.id
WHERE s.slug = 'mathematiques'
  AND g.slug = '4eme'
GROUP BY c.id, c.title, c.order_index
ORDER BY c.order_index;

-- 3. Compter les questions quiz par chapitre
SELECT
  'QUIZ PAR CHAPITRE' as type,
  c.title as chapitre,
  COUNT(q.id) as nombre_questions
FROM chapters c
JOIN subjects s ON c.subject_id = s.id
JOIN grades g ON c.grade_id = g.id
LEFT JOIN quiz_questions q ON q.chapter_id = c.id
WHERE s.slug = 'mathematiques'
  AND g.slug = '4eme'
GROUP BY c.id, c.title, c.order_index
ORDER BY c.order_index;

-- 4. Vérifier un exemple de question quiz (premier chapitre)
SELECT
  'EXEMPLE QUESTION QUIZ' as type,
  q.question,
  q.options,
  q.correct_answer,
  q.explanation
FROM quiz_questions q
JOIN chapters c ON q.chapter_id = c.id
JOIN subjects s ON c.subject_id = s.id
JOIN grades g ON c.grade_id = g.id
WHERE s.slug = 'mathematiques'
  AND g.slug = '4eme'
ORDER BY c.order_index, q.order_index
LIMIT 3;

-- 5. Vérifier un exemple de leçon (premier chapitre)
SELECT
  'EXEMPLE LECON' as type,
  c.title as chapitre,
  l.title as lecon,
  LENGTH(l.content) as longueur_contenu
FROM lessons l
JOIN chapters c ON l.chapter_id = c.id
JOIN subjects s ON c.subject_id = s.id
JOIN grades g ON c.grade_id = g.id
WHERE s.slug = 'mathematiques'
  AND g.slug = '4eme'
ORDER BY c.order_index, l.order_index
LIMIT 3;
