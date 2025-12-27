-- MATHEMATIQUES 4EME - CHAPITRE 8 : THEOREME DE PYTHAGORE
-- Contenu aligne sur les attendus de fin d annee
-- Education Nationale - Eduscol

-- A executer APRES MATHS_4EME_QUIZ_OFFICIEL.sql

DO $$
DECLARE
  v_math_id UUID;
  v_4eme_id UUID;
  v_chap_pythagore UUID;
BEGIN
  -- Recuperer les IDs
  SELECT id INTO v_math_id FROM subjects WHERE slug = 'mathematiques';
  SELECT id INTO v_4eme_id FROM grades WHERE slug = '4eme';
  SELECT id INTO v_chap_pythagore FROM chapters WHERE slug = 'pythagore' AND grade_id = v_4eme_id;

  -- Verifier que le chapitre existe
  IF v_chap_pythagore IS NULL THEN
    RAISE EXCEPTION 'Chapitre Pythagore non trouve. Executez d abord MATHS_4EME_OFFICIEL.sql';
  END IF;

  -- ============================================
  -- LECONS DU CHAPITRE PYTHAGORE
  -- ============================================

  -- Lecon 1 : Le triangle rectangle et l hypotenuse
  INSERT INTO lessons (chapter_id, title, content, order_index) VALUES
  (v_chap_pythagore, 'Le triangle rectangle et l hypotenuse', '# Le triangle rectangle

## Definition

Un **triangle rectangle** est un triangle qui possede un **angle droit** (90 degres).

## Les 3 cotes du triangle rectangle

### 1. L hypotenuse

L **hypotenuse** est le cote **le plus long** du triangle rectangle. C est le cote **oppose** a l angle droit.

💡 **A retenir** : L hypotenuse est TOUJOURS le cote en face de l angle droit !

### 2. Les deux autres cotes

Les deux autres cotes sont appeles les **cotes de l angle droit**. Ils forment l angle droit.

## Identifier l hypotenuse

**Methode** : Chercher l angle droit, puis le cote oppose.

### Exemple 1

```
    A
    |\
    | \
    |  \  <- Hypotenuse (cote le plus long)
  5 |   \ 13
    |    \
    |_____\
    B  12  C
```

- Angle droit en B
- Hypotenuse : **AC** (oppose a l angle droit)
- Cotes de l angle droit : AB et BC

### Exemple 2

Dans un triangle DEF rectangle en E :
- Angle droit : en **E**
- Hypotenuse : **DF** (oppose a E)
- Cotes de l angle droit : DE et EF

## Notation

Pour indiquer qu un triangle ABC est rectangle en B, on ecrit :
- "Triangle ABC rectangle en B"
- Ou on dessine un petit carre a l angle droit

## Propriete importante

Dans un triangle rectangle :
- L **hypotenuse** est toujours le **cote le plus long**
- Les deux autres cotes sont toujours **plus courts** que l hypotenuse

### Exemples de longueurs

**Triangle 1** : cotes 3 cm, 4 cm, 5 cm
- Hypotenuse = **5 cm** (le plus long)

**Triangle 2** : cotes 5 cm, 12 cm, 13 cm
- Hypotenuse = **13 cm** (le plus long)

**Triangle 3** : cotes 6 cm, 8 cm, 10 cm
- Hypotenuse = **10 cm** (le plus long)

## Exercice mental

**Triangle RST rectangle en S. Quel est l hypotenuse ?**

**Reponse** : RT (le cote oppose a l angle droit en S)

💡 **Astuce** : Pour trouver l hypotenuse, cherche le cote qui ne touche PAS l angle droit !
', 1);

  -- Lecon 2 : Enonce du theoreme de Pythagore
  INSERT INTO lessons (chapter_id, title, content, order_index) VALUES
  (v_chap_pythagore, 'Enonce du theoreme de Pythagore', '# Le theoreme de Pythagore

## Enonce officiel

**Si un triangle est rectangle, alors le carre de l hypotenuse est egal a la somme des carres des deux autres cotes.**

## Formule mathematique

Dans un triangle ABC rectangle en B :

**AC² = AB² + BC²**

Ou :
- **AC** = hypotenuse
- **AB** et **BC** = cotes de l angle droit

## Comprendre la formule

### Les carres

- **AC²** signifie AC × AC
- **AB²** signifie AB × AB
- **BC²** signifie BC × BC

### L egalite

Le carre de l hypotenuse **=** La somme des carres des deux autres cotes

**Hypotenuse² = Cote1² + Cote2²**

## Exemple concret

**Triangle rectangle avec les cotes :**
- AB = 3 cm
- BC = 4 cm
- AC = ? (hypotenuse)

**Verification de Pythagore :**
- AC² = 5² = 25
- AB² + BC² = 3² + 4² = 9 + 16 = 25

**25 = 25** ✓ Le theoreme est verifie !

## Attention a l ordre !

**IMPORTANT** : Le carre de l **hypotenuse** doit etre seul d un cote de l egalite.

✅ **CORRECT** : AC² = AB² + BC²

❌ **INCORRECT** : AB² = AC² + BC² (si AC est l hypotenuse)

## Les triplets pythagoriciens celebres

Certains triangles rectangles ont des longueurs **entieres**. Ce sont les **triplets pythagoriciens**.

### Les plus connus :

| Cote 1 | Cote 2 | Hypotenuse | Verification |
|--------|--------|------------|--------------|
| 3 | 4 | 5 | 9 + 16 = 25 ✓ |
| 5 | 12 | 13 | 25 + 144 = 169 ✓ |
| 8 | 15 | 17 | 64 + 225 = 289 ✓ |
| 7 | 24 | 25 | 49 + 576 = 625 ✓ |

💡 **Astuce** : Retenir le triplet **3-4-5** permet de verifier rapidement si un triangle est rectangle !

## Multiples des triplets

Si on **multiplie** tous les cotes d un triplet pythagoricien par le meme nombre, on obtient un nouveau triplet.

**Exemple** : Triplet 3-4-5 multiplie par 2
- 6-8-10 est aussi un triplet pythagoricien
- Verification : 6² + 8² = 36 + 64 = 100 = 10² ✓

## A retenir

✅ **Theoreme de Pythagore** : Hypotenuse² = Cote1² + Cote2²

✅ S applique UNIQUEMENT aux **triangles rectangles**

✅ L **hypotenuse** est toujours le cote le plus long
', 2);

  -- Lecon 3 : Calculer une longueur avec Pythagore
  INSERT INTO lessons (chapter_id, title, content, order_index) VALUES
  (v_chap_pythagore, 'Calculer une longueur avec Pythagore', '# Calculer une longueur avec Pythagore

## Deux cas possibles

### Cas 1 : Calculer l hypotenuse

On connait les **deux cotes de l angle droit**, on cherche **l hypotenuse**.

### Cas 2 : Calculer un cote de l angle droit

On connait **l hypotenuse et un cote**, on cherche **l autre cote**.

## CAS 1 : Calculer l hypotenuse

### Methode

1. Identifier l hypotenuse (cote oppose a l angle droit)
2. Appliquer : **Hypotenuse² = Cote1² + Cote2²**
3. Calculer la somme des carres
4. Prendre la **racine carree** du resultat

### Exemple 1

**Triangle ABC rectangle en B**
- AB = 6 cm
- BC = 8 cm
- Calculer AC

**Etape 1** : AC est l hypotenuse (oppose a B)

**Etape 2** : AC² = AB² + BC²

**Etape 3** : AC² = 6² + 8² = 36 + 64 = 100

**Etape 4** : AC = √100 = **10 cm**

### Exemple 2

**Triangle DEF rectangle en E**
- DE = 5 cm
- EF = 12 cm
- Calculer DF

**Resolution** :
- DF² = DE² + EF²
- DF² = 5² + 12² = 25 + 144 = 169
- DF = √169 = **13 cm**

## CAS 2 : Calculer un cote de l angle droit

### Methode

1. Identifier l hypotenuse
2. Appliquer : **Hypotenuse² = Cote1² + Cote2²**
3. Isoler le cote cherche : **Cote cherche² = Hypotenuse² - Autre cote²**
4. Prendre la **racine carree**

### Exemple 3

**Triangle RST rectangle en S**
- RT = 10 cm (hypotenuse)
- RS = 6 cm
- Calculer ST

**Etape 1** : RT est l hypotenuse

**Etape 2** : RT² = RS² + ST²

**Etape 3** : ST² = RT² - RS² = 10² - 6² = 100 - 36 = 64

**Etape 4** : ST = √64 = **8 cm**

### Exemple 4

**Triangle XYZ rectangle en Y**
- XZ = 13 cm (hypotenuse)
- YZ = 5 cm
- Calculer XY

**Resolution** :
- XZ² = XY² + YZ²
- XY² = XZ² - YZ² = 13² - 5² = 169 - 25 = 144
- XY = √144 = **12 cm**

## Cas avec racines carrees non entieres

### Exemple 5

**Triangle ABC rectangle en B**
- AB = 4 cm
- BC = 5 cm
- Calculer AC

**Resolution** :
- AC² = 4² + 5² = 16 + 25 = 41
- AC = √41 ≈ **6,4 cm** (valeur approchee)

Ou on peut laisser la **valeur exacte** : AC = **√41 cm**

## Recapitulatif des formules

**Pour calculer l hypotenuse c :**
- c² = a² + b²
- c = √(a² + b²)

**Pour calculer un cote a :**
- a² = c² - b²
- a = √(c² - b²)

💡 **Astuce** : Toujours verifier que le resultat est coherent (l hypotenuse doit etre le plus grand cote) !
', 3);

  -- Lecon 4 : Applications geometriques
  INSERT INTO lessons (chapter_id, title, content, order_index) VALUES
  (v_chap_pythagore, 'Applications geometriques', '# Applications du theoreme de Pythagore

## Verifier qu un triangle est rectangle

On peut utiliser Pythagore **a l envers** : si l egalite de Pythagore est verifiee, alors le triangle **EST** rectangle.

### Methode

1. Identifier le cote le plus long (hypotenuse potentielle)
2. Calculer le carre du plus long cote
3. Calculer la somme des carres des deux autres cotes
4. Comparer les resultats

**Si egalite** → Triangle rectangle ✓
**Si different** → Triangle NON rectangle ✗

### Exemple 1 : Triangle avec cotes 6, 8, 10

**Etape 1** : Plus long cote = 10

**Etape 2** : 10² = 100

**Etape 3** : 6² + 8² = 36 + 64 = 100

**Etape 4** : 100 = 100 ✓

**Conclusion** : Le triangle EST rectangle (angle droit oppose au cote de 10)

### Exemple 2 : Triangle avec cotes 5, 6, 7

**Plus long cote** : 7
- 7² = 49
- 5² + 6² = 25 + 36 = 61

**49 ≠ 61** ✗

**Conclusion** : Le triangle N EST PAS rectangle

## Calculer une diagonale de rectangle

Dans un rectangle, les diagonales forment des triangles rectangles.

### Exemple

**Rectangle ABCD**
- Longueur AB = 12 cm
- Largeur BC = 5 cm
- Calculer la diagonale AC

**Resolution** :
- Le triangle ABC est rectangle en B
- AC² = AB² + BC²
- AC² = 12² + 5² = 144 + 25 = 169
- AC = √169 = **13 cm**

## Probleme : Hauteur d un mur

**Enonce** : Une echelle de 5 m est appuyee contre un mur. Le pied de l echelle est a 3 m du mur. A quelle hauteur l echelle touche-t-elle le mur ?

**Schema** :
```
Mur |
    |\
  h |  \ 5 m (echelle)
    |    \
    |_____\
      3 m
```

**Resolution** :
- Triangle rectangle
- Hypotenuse = 5 m (echelle)
- Un cote = 3 m (distance au sol)
- Hauteur h = ?

h² = 5² - 3² = 25 - 9 = 16
h = √16 = **4 m**

**Reponse** : L echelle touche le mur a 4 m de hauteur.

## Probleme : Distance a vol d oiseau

**Enonce** : Pierre marche 600 m vers le Nord, puis 800 m vers l Est. Quelle est la distance a vol d oiseau entre son point de depart et son point d arrivee ?

**Schema** :
```
        Arrivee
        |
   600m |
        |
Depart--+
   800m
```

**Resolution** :
- Triangle rectangle
- Cotes : 600 m et 800 m
- Distance d = ?

d² = 600² + 800² = 360 000 + 640 000 = 1 000 000
d = √1 000 000 = **1 000 m** = **1 km**

**Reponse** : La distance a vol d oiseau est de 1 km.

## Probleme : Carre inscrit

**Enonce** : Un carre a un cote de 7 cm. Quelle est la longueur de sa diagonale ?

**Resolution** :
- La diagonale divise le carre en deux triangles rectangles
- Cotes de l angle droit : 7 cm et 7 cm
- Diagonale d = ?

d² = 7² + 7² = 49 + 49 = 98
d = √98 = √(49 × 2) = 7√2 ≈ **9,9 cm**

**Valeur exacte** : d = 7√2 cm
**Valeur approchee** : d ≈ 9,9 cm

## Astuces de resolution

1. **Toujours faire un schema** pour visualiser la situation
2. **Identifier l angle droit** (souvent implicite dans les problemes)
3. **Reperer l hypotenuse** (cote le plus long ou oppose a l angle droit)
4. **Verifier la coherence** du resultat (l hypotenuse doit etre > aux autres cotes)

💡 **Pythagore est partout** : echelles, distances, diagonales, cables, toits, etc.
', 4);

  -- ============================================
  -- QUIZ PYTHAGORE (10 questions)
  -- ============================================

  INSERT INTO quiz_questions (chapter_id, question, options, correct_answer, explanation, order_index) VALUES
  (v_chap_pythagore, 'Dans un triangle rectangle, l hypotenuse est...', '["Le cote le plus long", "Le cote le plus court", "Un des cotes de l angle droit", "N importe quel cote"]', 0, 'L hypotenuse est toujours le cote oppose a l angle droit, et c est le plus long.', 1),

  (v_chap_pythagore, 'Triangle ABC rectangle en B. Quelle est l hypotenuse ?', '["AC", "AB", "BC", "On ne peut pas savoir"]', 0, 'L hypotenuse est le cote oppose a l angle droit. Ici, l angle droit est en B, donc l hypotenuse est AC.', 2),

  (v_chap_pythagore, 'Quelle est la formule du theoreme de Pythagore ?', '["Hypotenuse² = Cote1² + Cote2²", "Hypotenuse = Cote1 + Cote2", "Hypotenuse² = Cote1 × Cote2", "Hypotenuse = Cote1² + Cote2²"]', 0, 'Le theoreme de Pythagore dit : le carre de l hypotenuse = somme des carres des deux autres cotes.', 3),

  (v_chap_pythagore, 'Triangle rectangle : cotes 3 cm et 4 cm. Hypotenuse = ?', '["5 cm", "7 cm", "12 cm", "25 cm"]', 0, 'h² = 3² + 4² = 9 + 16 = 25, donc h = √25 = 5 cm. C est le triplet 3-4-5 !', 4),

  (v_chap_pythagore, 'Triangle rectangle : cotes 5 cm et 12 cm. Hypotenuse = ?', '["13 cm", "17 cm", "7 cm", "60 cm"]', 0, 'h² = 5² + 12² = 25 + 144 = 169, donc h = √169 = 13 cm. Triplet 5-12-13.', 5),

  (v_chap_pythagore, 'Triangle rectangle : hypotenuse 10 cm, un cote 6 cm. Autre cote = ?', '["8 cm", "4 cm", "16 cm", "60 cm"]', 0, 'c² = 10² - 6² = 100 - 36 = 64, donc c = √64 = 8 cm.', 6),

  (v_chap_pythagore, 'Le triangle de cotes 6, 8, 10 est-il rectangle ?', '["Oui", "Non", "On ne peut pas savoir", "Seulement si on le mesure"]', 0, '10² = 100 et 6² + 8² = 36 + 64 = 100. Egalite verifiee, donc rectangle !', 7),

  (v_chap_pythagore, 'Rectangle : longueur 9 cm, largeur 12 cm. Diagonale = ?', '["15 cm", "21 cm", "3 cm", "108 cm"]', 0, 'd² = 9² + 12² = 81 + 144 = 225, donc d = √225 = 15 cm.', 8),

  (v_chap_pythagore, 'Echelle de 13 m, pied a 5 m du mur. Hauteur sur le mur = ?', '["12 m", "8 m", "18 m", "65 m"]', 0, 'h² = 13² - 5² = 169 - 25 = 144, donc h = √144 = 12 m. Triplet 5-12-13.', 9),

  (v_chap_pythagore, 'Le triangle de cotes 5, 6, 7 est-il rectangle ?', '["Non", "Oui", "On ne sait pas", "Seulement en degres"]', 0, '7² = 49 et 5² + 6² = 25 + 36 = 61. 49 ≠ 61, donc PAS rectangle.', 10);

  RAISE NOTICE '============================================';
  RAISE NOTICE 'Chapitre Pythagore complete !';
  RAISE NOTICE '4 lecons creees';
  RAISE NOTICE '10 questions de quiz ajoutees';
  RAISE NOTICE '============================================';
  RAISE NOTICE ' ';
  RAISE NOTICE 'PROGRAMME MATHS 4EME COMPLET !';
  RAISE NOTICE '8 chapitres - 25 lecons - 80 questions';
  RAISE NOTICE '============================================';

END $$;
