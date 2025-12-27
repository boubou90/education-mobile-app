-- Vérifier le format exact des options dans quiz_questions
SELECT
  c.title as chapitre,
  q.question,
  q.options,
  pg_typeof(q.options) as type_colonne,
  q.correct_answer
FROM quiz_questions q
JOIN chapters c ON q.chapter_id = c.id
JOIN subjects s ON c.subject_id = s.id
JOIN grades g ON c.grade_id = g.id
WHERE s.slug = 'mathematiques'
  AND g.slug = '4eme'
ORDER BY c.order_index, q.order_index
LIMIT 5;
