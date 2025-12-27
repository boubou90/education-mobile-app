-- Vérifier s'il y a des questions en double dans la base de données

-- 1. Compter les questions par chapitre avec leurs order_index
SELECT
  c.title as chapitre,
  q.order_index,
  COUNT(*) as nombre,
  STRING_AGG(DISTINCT q.question, ' | ') as questions
FROM quiz_questions q
JOIN chapters c ON q.chapter_id = c.id
JOIN subjects s ON c.subject_id = s.id
JOIN grades g ON c.grade_id = g.id
WHERE s.slug = 'mathematiques'
  AND g.slug = '4eme'
GROUP BY c.id, c.title, q.order_index
HAVING COUNT(*) > 1
ORDER BY c.title, q.order_index;

-- 2. Trouver les questions qui ont exactement le même texte
SELECT
  c.title as chapitre,
  q.question,
  COUNT(*) as nombre_doublons,
  STRING_AGG(q.order_index::text, ', ') as order_indexes
FROM quiz_questions q
JOIN chapters c ON q.chapter_id = c.id
JOIN subjects s ON c.subject_id = s.id
JOIN grades g ON c.grade_id = g.id
WHERE s.slug = 'mathematiques'
  AND g.slug = '4eme'
GROUP BY c.id, c.title, q.question
HAVING COUNT(*) > 1
ORDER BY c.title;

-- 3. Lister toutes les questions d'un chapitre pour vérifier
SELECT
  c.title as chapitre,
  q.order_index,
  q.question,
  q.id
FROM quiz_questions q
JOIN chapters c ON q.chapter_id = c.id
JOIN subjects s ON c.subject_id = s.id
JOIN grades g ON c.grade_id = g.id
WHERE s.slug = 'mathematiques'
  AND g.slug = '4eme'
  AND c.order_index = 1  -- Premier chapitre: Les nombres relatifs
ORDER BY q.order_index;
