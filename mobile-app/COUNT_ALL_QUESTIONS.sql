-- Compter le nombre total de questions par chapitre
SELECT
  c.title as chapitre,
  c.order_index,
  COUNT(q.id) as nombre_questions
FROM chapters c
JOIN subjects s ON c.subject_id = s.id
JOIN grades g ON c.grade_id = g.id
LEFT JOIN quiz_questions q ON q.chapter_id = c.id
WHERE s.slug = 'mathematiques'
  AND g.slug = '4eme'
GROUP BY c.id, c.title, c.order_index
ORDER BY c.order_index;

-- Si un chapitre a plus de 10 questions, il y a des doublons
-- (sauf Pythagore qui devrait en avoir 30)
