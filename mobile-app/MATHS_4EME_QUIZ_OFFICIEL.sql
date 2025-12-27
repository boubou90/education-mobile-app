-- ========================================
-- QUIZ MATHÉMATIQUES 4ÈME - PROGRAMME OFFICIEL
-- ========================================
-- Questions alignées sur les attendus de fin d'année
-- Source : Éducation Nationale - Éduscol

-- À exécuter APRÈS MATHS_4EME_OFFICIEL.sql et MATHS_4EME_OFFICIEL_PARTIE2.sql

DO $$
DECLARE
  v_math_id UUID;
  v_4eme_id UUID;
  v_chap_relatifs UUID;
  v_chap_puissances UUID;
  v_chap_racines UUID;
  v_chap_premiers UUID;
  v_chap_fractions UUID;
  v_chap_calcul_litteral UUID;
  v_chap_equations UUID;
BEGIN
  -- Récupération des IDs
  SELECT id INTO v_math_id FROM subjects WHERE slug = 'mathematiques';
  SELECT id INTO v_4eme_id FROM grades WHERE slug = '4eme';

  SELECT id INTO v_chap_relatifs FROM chapters WHERE slug = 'nombres-relatifs' AND grade_id = v_4eme_id;
  SELECT id INTO v_chap_puissances FROM chapters WHERE slug = 'puissances-10' AND grade_id = v_4eme_id;
  SELECT id INTO v_chap_racines FROM chapters WHERE slug = 'racines-carrees' AND grade_id = v_4eme_id;
  SELECT id INTO v_chap_premiers FROM chapters WHERE slug = 'nombres-premiers' AND grade_id = v_4eme_id;
  SELECT id INTO v_chap_fractions FROM chapters WHERE slug = 'fractions' AND grade_id = v_4eme_id;
  SELECT id INTO v_chap_calcul_litteral FROM chapters WHERE slug = 'calcul-litteral' AND grade_id = v_4eme_id;
  SELECT id INTO v_chap_equations FROM chapters WHERE slug = 'equations' AND grade_id = v_4eme_id;

  -- ========================================
  -- QUIZ : NOMBRES RELATIFS
  -- ========================================

  INSERT INTO quiz_questions (chapter_id, question, options, correct_answer, explanation, order_index) VALUES
  (v_chap_relatifs, 'Quel nombre est le plus grand ?', '["5", "-8", "-2", "0"]', 0, 'Un nombre positif est toujours plus grand que tous les nombres négatifs et que zéro.', 1),
  (v_chap_relatifs, 'Range ces nombres du plus petit au plus grand : -5, 3, -1, 0', '["3, 0, -1, -5", "-5, -1, 0, 3", "-1, -5, 0, 3", "0, -1, 3, -5"]', 1, 'On commence par les négatifs les plus éloignés de zéro : -5, puis -1, puis 0, puis les positifs.', 2),
  (v_chap_relatifs, 'Calcule : (-3) + (-5)', '["-8", "-2", "8", "2"]', 0, 'Deux nombres négatifs : on additionne les distances à zéro (3 + 5 = 8) et on garde le signe négatif.', 3),
  (v_chap_relatifs, 'Calcule : (+7) + (-3)', '["4", "-4", "10", "-10"]', 0, 'On soustrait les distances à zéro (7 - 3 = 4) et on garde le signe du plus grand en valeur absolue (positif).', 4),
  (v_chap_relatifs, 'Un nombre négatif est toujours...', '["Plus petit qu''un nombre positif", "Plus grand qu''un nombre positif", "Égal à un nombre positif", "Impossible à comparer"]', 0, 'Un nombre négatif est toujours inférieur à n''importe quel nombre positif.', 5),
  (v_chap_relatifs, 'Quelle est la température la plus froide ?', '["-10°C", "5°C", "0°C", "-3°C"]', 0, '-10°C est le plus éloigné de zéro dans les négatifs, donc le plus froid.', 6),
  (v_chap_relatifs, 'Calcule : (-12) + (+12)', '["0", "24", "-24", "12"]', 0, 'Les deux nombres sont opposés, ils s''annulent : -12 + 12 = 0.', 7),
  (v_chap_relatifs, 'Entre -7 et -3, quel nombre est le plus grand ?', '["-3", "-7", "Ils sont égaux", "On ne peut pas savoir"]', 0, 'Entre deux nombres négatifs, le plus grand est celui le plus proche de zéro, donc -3.', 8),
  (v_chap_relatifs, 'Calcule : (-2,5) × (-4)', '["10", "-10", "6,5", "-6,5"]', 0, 'Deux nombres de même signe donnent un résultat positif : 2,5 × 4 = 10.', 9),
  (v_chap_relatifs, 'Calcule : (-63) : (-0,7)', '["90", "-90", "44,1", "-44,1"]', 0, 'Deux nombres de même signe : résultat positif. 63 : 0,7 = 90.', 10);

  -- ========================================
  -- QUIZ : PUISSANCES DE 10
  -- ========================================

  INSERT INTO quiz_questions (chapter_id, question, options, correct_answer, explanation, order_index) VALUES
  (v_chap_puissances, 'Combien vaut 10⁴ ?', '["10 000", "1 000", "100 000", "40"]', 0, '10⁴ = 1 suivi de 4 zéros = 10 000.', 1),
  (v_chap_puissances, 'Écris 0,001 sous forme de puissance de 10', '["10⁻³", "10³", "10⁻¹", "10⁻²"]', 0, '0,001 = 1/1000 = 1/10³ = 10⁻³.', 2),
  (v_chap_puissances, 'Écris 3 900 000 000 en notation scientifique', '["3,9 × 10⁹", "39 × 10⁸", "0,39 × 10¹⁰", "3,9 × 10⁸"]', 0, 'En notation scientifique : 1 ≤ a < 10. Donc 3,9 × 10⁹.', 3),
  (v_chap_puissances, 'Combien vaut 10⁻² ?', '["0,01", "0,1", "0,001", "-100"]', 0, '10⁻² = 1/10² = 1/100 = 0,01.', 4),
  (v_chap_puissances, 'Calcule : 10³ × 10²', '["10⁵", "10⁶", "10¹", "100"]', 0, 'On additionne les exposants : 3 + 2 = 5, donc 10⁵.', 5),
  (v_chap_puissances, 'Calcule : 10⁵ : 10²', '["10³", "10⁷", "10⁻³", "100"]', 0, 'On soustrait les exposants : 5 - 2 = 3, donc 10³.', 6),
  (v_chap_puissances, '3 microlitres correspondent à...', '["3 × 10⁻⁶ litre", "3 × 10⁶ litres", "3 × 10⁻³ litre", "3 × 10³ litres"]', 0, 'Le préfixe "micro" (μ) correspond à 10⁻⁶.', 7),
  (v_chap_puissances, '7 mégamètres correspondent à...', '["7 × 10⁶ mètres", "7 × 10³ mètres", "7 × 10⁻⁶ mètres", "7 × 10⁹ mètres"]', 0, 'Le préfixe "méga" (M) correspond à 10⁶.', 8),
  (v_chap_puissances, 'Écris 0,000783 en notation scientifique', '["7,83 × 10⁻⁴", "7,83 × 10⁴", "783 × 10⁻⁶", "0,783 × 10⁻³"]', 0, '0,000783 = 7,83 × 10⁻⁴ (déplacement de la virgule de 4 rangs vers la droite).', 9),
  (v_chap_puissances, 'Que vaut 10⁰ ?', '["1", "0", "10", "Impossible"]', 0, 'Par convention, tout nombre (sauf 0) élevé à la puissance 0 vaut 1. Donc 10⁰ = 1.', 10);

  -- ========================================
  -- QUIZ : RACINES CARRÉES
  -- ========================================

  INSERT INTO quiz_questions (chapter_id, question, options, correct_answer, explanation, order_index) VALUES
  (v_chap_racines, 'Combien vaut √81 ?', '["9", "8", "40,5", "6561"]', 0, '√81 = 9 car 9 × 9 = 81.', 1),
  (v_chap_racines, 'Combien vaut 11² ?', '["121", "22", "112", "1331"]', 0, '11² = 11 × 11 = 121. C''est un carré parfait à connaître.', 2),
  (v_chap_racines, 'Combien vaut √144 ?', '["12", "11", "72", "14"]', 0, '√144 = 12 car 12 × 12 = 144.', 3),
  (v_chap_racines, 'Encadre √7 entre deux entiers consécutifs', '["2 < √7 < 3", "1 < √7 < 2", "3 < √7 < 4", "6 < √7 < 8"]', 0, '4 < 7 < 9 donc 2² < 7 < 3², d''où 2 < √7 < 3.', 4),
  (v_chap_racines, 'Encadre √50 entre deux entiers consécutifs', '["7 < √50 < 8", "6 < √50 < 7", "8 < √50 < 9", "5 < √50 < 6"]', 0, '49 < 50 < 64 donc 7² < 50 < 8², d''où 7 < √50 < 8.', 5),
  (v_chap_racines, 'Un carré a une aire de 15 cm². Son côté mesure...', '["√15 cm", "15 cm", "7,5 cm", "3,75 cm"]', 0, 'Côté du carré = √(Aire) = √15 cm (valeur exacte).', 6),
  (v_chap_racines, 'Combien vaut √25 ?', '["5", "12,5", "625", "√5"]', 0, '√25 = 5 car 5 × 5 = 25.', 7),
  (v_chap_racines, 'Combien vaut 9² ?', '["81", "18", "729", "3"]', 0, '9² = 9 × 9 = 81.', 8),
  (v_chap_racines, 'Quelle est une valeur approchée de √7 au centième ?', '["2,65", "3,5", "1,75", "7,0"]', 0, 'Avec une calculatrice : √7 ≈ 2,646..., arrondi au centième : 2,65.', 9),
  (v_chap_racines, 'Entre quels carrés parfaits se trouve 20 ?', '["16 et 25", "9 et 16", "25 et 36", "4 et 9"]', 0, '16 < 20 < 25, donc 4² < 20 < 5², d''où 4 < √20 < 5.', 10);

  -- ========================================
  -- QUIZ : NOMBRES PREMIERS
  -- ========================================

  INSERT INTO quiz_questions (chapter_id, question, options, correct_answer, explanation, order_index) VALUES
  (v_chap_premiers, 'Quel nombre est premier ?', '["13", "12", "15", "21"]', 0, '13 est premier (diviseurs : 1 et 13). Les autres ont plus de 2 diviseurs.', 1),
  (v_chap_premiers, 'Combien y a-t-il de nombres premiers entre 50 et 70 ?', '["5", "3", "7", "4"]', 0, 'Entre 50 et 70 : 53, 59, 61, 67. Soit 5 nombres premiers (en incluant 53).', 2),
  (v_chap_premiers, 'Décompose 60 en produit de facteurs premiers', '["2² × 3 × 5", "2 × 3 × 10", "4 × 15", "2³ × 3"]', 0, '60 = 2 × 30 = 2 × 2 × 15 = 2 × 2 × 3 × 5 = 2² × 3 × 5.', 3),
  (v_chap_premiers, '1 est-il un nombre premier ?', '["Non", "Oui", "Parfois", "Seulement si on le multiplie"]', 0, 'Non, 1 n''a qu''un seul diviseur (lui-même). Un nombre premier doit avoir DEUX diviseurs.', 4),
  (v_chap_premiers, 'Quel est le seul nombre premier pair ?', '["2", "4", "6", "Il n''y en a pas"]', 0, '2 est le seul nombre premier pair. Tous les autres pairs sont divisibles par 2.', 5),
  (v_chap_premiers, 'Simplifie la fraction 140/135', '["28/27", "4/3", "7/5", "20/19"]', 0, '140 = 2² × 5 × 7 et 135 = 3³ × 5. On simplifie par 5 : 28/27.', 6),
  (v_chap_premiers, 'Les fractions 62/155 et 2/5 sont-elles égales ?', '["Oui", "Non", "Seulement si on simplifie", "Impossible à dire"]', 0, '62 = 2 × 31 et 155 = 5 × 31. On simplifie par 31 : 62/155 = 2/5. Oui !', 7),
  (v_chap_premiers, 'Décompose 144 en facteurs premiers', '["2⁴ × 3²", "2³ × 3³", "2² × 3⁴", "12²"]', 0, '144 = 2 × 72 = 2 × 2 × 36 = 2 × 2 × 2 × 2 × 9 = 2⁴ × 3².', 8),
  (v_chap_premiers, 'Combien 780 a-t-il de diviseurs premiers différents ?', '["4", "2", "3", "5"]', 0, '780 = 2² × 3 × 5 × 13. Il y a 4 diviseurs premiers : 2, 3, 5, 13.', 9),
  (v_chap_premiers, '17 est-il un nombre premier ?', '["Oui", "Non", "Seulement avec 34", "Impossible"]', 0, '17 n''est divisible que par 1 et 17. C''est un nombre premier.', 10);

  -- ========================================
  -- QUIZ : FRACTIONS
  -- ========================================

  INSERT INTO quiz_questions (chapter_id, question, options, correct_answer, explanation, order_index) VALUES
  (v_chap_fractions, 'Calcule : 3/7 + 2/7', '["5/7", "5/14", "6/7", "3/7"]', 0, 'Même dénominateur : on additionne les numérateurs. 3 + 2 = 5, donc 5/7.', 1),
  (v_chap_fractions, 'Calcule : 1/3 + 1/6', '["1/2", "2/9", "1/9", "2/6"]', 0, 'Dénominateur commun : 6. 1/3 = 2/6, donc 2/6 + 1/6 = 3/6 = 1/2.', 2),
  (v_chap_fractions, 'Calcule : 2/3 × 5/7', '["10/21", "7/10", "10/10", "2/21"]', 0, 'On multiplie les numérateurs et les dénominateurs : (2×5)/(3×7) = 10/21.', 3),
  (v_chap_fractions, 'Calcule : 4/5 : 2/3', '["6/5", "8/15", "2/15", "5/6"]', 0, 'Diviser par 2/3 = Multiplier par 3/2. Donc 4/5 × 3/2 = 12/10 = 6/5.', 4),
  (v_chap_fractions, 'Quel est l''inverse de 3/4 ?', '["4/3", "3/4", "7", "1/12"]', 0, 'L''inverse de a/b est b/a. Donc l''inverse de 3/4 est 4/3.', 5),
  (v_chap_fractions, 'Calcule : 5/6 - 1/4', '["7/12", "4/2", "1/2", "4/10"]', 0, 'Dénominateur commun : 12. 5/6 = 10/12 et 1/4 = 3/12, donc 10/12 - 3/12 = 7/12.', 6),
  (v_chap_fractions, 'Calcule : 7 × 2/3', '["14/3", "9/3", "14/21", "2/21"]', 0, '7 = 7/1, donc 7/1 × 2/3 = (7×2)/(1×3) = 14/3.', 7),
  (v_chap_fractions, 'Simplifie : 12/18', '["2/3", "6/9", "4/6", "1/2"]', 0, '12 = 2 × 6 et 18 = 3 × 6. On simplifie par 6 : 12/18 = 2/3.', 8),
  (v_chap_fractions, 'Calcule : -3/5 + 2/5', '["-1/5", "1/5", "-5/5", "5/5"]', 0, 'Même dénominateur : (-3 + 2)/5 = -1/5.', 9),
  (v_chap_fractions, 'Calcule : 2/9 × 3/4', '["1/6", "5/13", "6/36", "2/3"]', 0, '(2×3)/(9×4) = 6/36 = 1/6 (après simplification).', 10);

  -- ========================================
  -- QUIZ : CALCUL LITTÉRAL
  -- ========================================

  INSERT INTO quiz_questions (chapter_id, question, options, correct_answer, explanation, order_index) VALUES
  (v_chap_calcul_litteral, '3x + 12 est une...', '["Somme", "Produit", "Différence", "Division"]', 0, '3x + 12 est une somme de deux termes : 3x et 12.', 1),
  (v_chap_calcul_litteral, '3(x + 4) est un...', '["Produit", "Somme", "Quotient", "Carré"]', 0, '3(x + 4) est un produit : 3 multiplie (x + 4).', 2),
  (v_chap_calcul_litteral, 'Développe : 3(4x - 2)', '["12x - 6", "12x - 2", "7x - 5", "3x - 6"]', 0, '3 × 4x = 12x et 3 × (-2) = -6, donc 12x - 6.', 3),
  (v_chap_calcul_litteral, 'Réduis : 5x + 3x', '["8x", "15x", "8x²", "2x"]', 0, 'On additionne les coefficients : 5 + 3 = 8, donc 8x.', 4),
  (v_chap_calcul_litteral, 'Factorise : 12x - 30', '["6(2x - 5)", "6(2x + 5)", "3(4x - 10)", "2(6x - 15)"]', 0, 'Facteur commun : 6. 12x = 6×2x et 30 = 6×5, donc 6(2x - 5).', 5),
  (v_chap_calcul_litteral, 'Développe et réduis : 3(x + 5) + 2x', '["5x + 15", "5x + 5", "3x + 17", "6x + 15"]', 0, '3(x + 5) = 3x + 15, puis 3x + 15 + 2x = 5x + 15.', 6),
  (v_chap_calcul_litteral, 'Factorise : 15x² + 18x', '["3x(5x + 6)", "3(5x² + 6x)", "15(x² + x)", "x(15x + 18)"]', 0, 'Facteur commun : 3x. 15x² = 3x×5x et 18x = 3x×6, donc 3x(5x + 6).', 7),
  (v_chap_calcul_litteral, 'Développe : 4x(3 + x)', '["12x + 4x²", "12x + x", "12 + 4x²", "7x + 4"]', 0, '4x × 3 = 12x et 4x × x = 4x², donc 12x + 4x².', 8),
  (v_chap_calcul_litteral, 'Réduis : 8x - 3 - 2x + 7', '["6x + 4", "10x + 4", "6x - 10", "10x - 4"]', 0, '8x - 2x = 6x et -3 + 7 = 4, donc 6x + 4.', 9),
  (v_chap_calcul_litteral, 'Développe : 6(3 - 1,5x)', '["18 - 9x", "9 - 7,5x", "18 - 1,5x", "3 - 9x"]', 0, '6 × 3 = 18 et 6 × (-1,5x) = -9x, donc 18 - 9x.', 10);

  -- ========================================
  -- QUIZ : ÉQUATIONS
  -- ========================================

  INSERT INTO quiz_questions (chapter_id, question, options, correct_answer, explanation, order_index) VALUES
  (v_chap_equations, '4 est-il solution de 3x + 2 = 14 ?', '["Oui", "Non", "Impossible", "Seulement si x = 3"]', 0, 'On teste : 3×4 + 2 = 12 + 2 = 14. Oui, l''égalité est vérifiée !', 1),
  (v_chap_equations, 'Résous : 4x + 2 = 0', '["x = -1/2", "x = 1/2", "x = -2", "x = 2"]', 0, '4x = -2, donc x = -2/4 = -1/2.', 2),
  (v_chap_equations, 'Résous : 5x - 7 = 3', '["x = 2", "x = -2", "x = 10", "x = -4"]', 0, '5x = 3 + 7 = 10, donc x = 10/5 = 2.', 3),
  (v_chap_equations, 'Résous : 2x + 5 = -x - 4', '["x = -3", "x = 3", "x = -1", "x = 1"]', 0, '2x + x = -4 - 5, donc 3x = -9, x = -3.', 4),
  (v_chap_equations, '5 est-il solution de 2x - 1 = 8 ?', '["Non", "Oui", "Parfois", "Impossible"]', 0, 'On teste : 2×5 - 1 = 10 - 1 = 9 ≠ 8. Non, ce n''est pas solution.', 5),
  (v_chap_equations, 'Résous : -3x + 6 = 0', '["x = 2", "x = -2", "x = 3", "x = -3"]', 0, '-3x = -6, donc x = -6/(-3) = 2.', 6),
  (v_chap_equations, 'Résous : 5x - 2 = 3x + 8', '["x = 5", "x = -5", "x = 3", "x = 10"]', 0, '5x - 3x = 8 + 2, donc 2x = 10, x = 5.', 7),
  (v_chap_equations, 'Résous : 7x + 3 = 2x - 12', '["x = -3", "x = 3", "x = -15", "x = 15"]', 0, '7x - 2x = -12 - 3, donc 5x = -15, x = -3.', 8),
  (v_chap_equations, 'L''équation 3x = 12 a pour solution...', '["x = 4", "x = 9", "x = 36", "x = 15"]', 0, 'x = 12/3 = 4.', 9),
  (v_chap_equations, 'Quelle est la première étape pour résoudre 2x + 5 = 11 ?', '["Soustraire 5 des deux côtés", "Diviser par 2", "Additionner 5", "Multiplier par 2"]', 0, 'On isole d''abord le terme en x en soustrayant 5 : 2x = 11 - 5 = 6.', 10);

  RAISE NOTICE '============================================';
  RAISE NOTICE 'Quiz de Mathematiques 4eme crees !';
  RAISE NOTICE '70 questions au total (10 par chapitre)';
  RAISE NOTICE 'Aligne sur les attendus officiels';
  RAISE NOTICE '============================================';

END $$;
