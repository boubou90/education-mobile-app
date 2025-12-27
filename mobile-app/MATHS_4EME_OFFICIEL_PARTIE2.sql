-- ========================================
-- MATHÉMATIQUES 4ÈME - PROGRAMME OFFICIEL (PARTIE 2)
-- ========================================
-- Suite des leçons : Nombres premiers, Fractions, Calcul littéral, Équations, Pythagore

-- Ce script fait suite à MATHS_4EME_OFFICIEL.sql
-- À exécuter APRÈS la partie 1

DO $$
DECLARE
  v_math_id UUID;
  v_4eme_id UUID;
  v_chap_premiers UUID;
  v_chap_fractions UUID;
  v_chap_calcul_litteral UUID;
  v_chap_equations UUID;
  v_chap_pythagore UUID;
BEGIN
  -- Récupération des IDs
  SELECT id INTO v_math_id FROM subjects WHERE slug = 'mathematiques';
  SELECT id INTO v_4eme_id FROM grades WHERE slug = '4eme';

  SELECT id INTO v_chap_premiers FROM chapters WHERE slug = 'nombres-premiers' AND grade_id = v_4eme_id;
  SELECT id INTO v_chap_fractions FROM chapters WHERE slug = 'fractions' AND grade_id = v_4eme_id;
  SELECT id INTO v_chap_calcul_litteral FROM chapters WHERE slug = 'calcul-litteral' AND grade_id = v_4eme_id;
  SELECT id INTO v_chap_equations FROM chapters WHERE slug = 'equations' AND grade_id = v_4eme_id;
  SELECT id INTO v_chap_pythagore FROM chapters WHERE slug = 'pythagore' AND grade_id = v_4eme_id;

  -- ========================================
  -- CHAPITRE 4 : NOMBRES PREMIERS
  -- ========================================

  INSERT INTO lessons (chapter_id, title, content, order_index) VALUES
  (v_chap_premiers, 'Les nombres premiers', '# Les nombres premiers

## Définition

Un **nombre premier** est un nombre entier qui n''a que **deux diviseurs** : 1 et lui-même.

### Exemples de nombres premiers

- **2** : diviseurs → 1 et 2 ✅
- **3** : diviseurs → 1 et 3 ✅
- **5** : diviseurs → 1 et 5 ✅
- **7** : diviseurs → 1 et 7 ✅
- **11** : diviseurs → 1 et 11 ✅

### Exemples de nombres NON premiers

- **4** : diviseurs → 1, 2, 4 ❌ (3 diviseurs)
- **6** : diviseurs → 1, 2, 3, 6 ❌ (4 diviseurs)
- **9** : diviseurs → 1, 3, 9 ❌ (3 diviseurs)

## Cas particuliers

- **1** n''est PAS un nombre premier (un seul diviseur)
- **2** est le SEUL nombre premier pair

## Liste des nombres premiers < 100

2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53, 59, 61, 67, 71, 73, 79, 83, 89, 97

💡 **À retenir** : Il y a **25 nombres premiers** inférieurs à 100 !

## Comment reconnaître un nombre premier ?

**Méthode** : Tester la divisibilité par tous les nombres premiers jusqu''à sa racine carrée.

**Exemple** : 37 est-il premier ?
- √37 ≈ 6, donc on teste 2, 3, 5
- 37 : 2 = 18,5 ❌
- 37 : 3 = 12,33... ❌
- 37 : 5 = 7,4 ❌
- **37 est premier** ✅', 1),

  (v_chap_premiers, 'Décomposition en facteurs premiers', '# Décomposition en facteurs premiers

## Principe

Tout nombre entier peut s''écrire comme un **produit de nombres premiers**.

## Méthode

1. On divise par le plus petit nombre premier possible
2. On continue jusqu''à obtenir 1

### Exemple 1 : Décomposer 60

```
60 | 2
30 | 2
15 | 3
 5 | 5
 1 |
```

**60 = 2 × 2 × 3 × 5 = 2² × 3 × 5**

### Exemple 2 : Décomposer 780

```
780 | 2
390 | 2
195 | 3
 65 | 5
 13 | 13
  1 |
```

**780 = 2² × 3 × 5 × 13**

### Exemple 3 : Décomposer 144

```
144 | 2
 72 | 2
 36 | 2
 18 | 2
  9 | 3
  3 | 3
  1 |
```

**144 = 2<sup>4</sup> × 3²**

## Notation avec puissances

Au lieu d''écrire : 2 × 2 × 2 × 2 × 3 × 3

On écrit : **2<sup>4</sup> × 3²**

💡 **Plus simple et plus court** !', 2),

  (v_chap_premiers, 'Simplifier des fractions', '# Utiliser les nombres premiers pour simplifier

## Simplifier une fraction

**Méthode** :
1. Décomposer le numérateur et le dénominateur
2. Barrer les facteurs communs
3. Multiplier ce qui reste

### Exemple 1 : Simplifier 140/135

**Décomposition :**
- 140 = 2² × 5 × 7
- 135 = 3<sup>3</sup> × 5

**Simplification :**
- On barre le 5 (commun)
- 140/135 = (2² × 7)/3<sup>3</sup> = **28/27**

### Exemple 2 : Simplifier 62/155

**Décomposition :**
- 62 = 2 × 31
- 155 = 5 × 31

**Simplification :**
- On barre le 31 (commun)
- 62/155 = **2/5**

### Exemple 3 : Simplifier 85/34

**Décomposition :**
- 85 = 5 × 17
- 34 = 2 × 17

**Simplification :**
- On barre le 17 (commun)
- 85/34 = **5/2**

## Reconnaître des fractions égales

**55/22 = 85/34 ?**

- 55 = 5 × 11
- 22 = 2 × 11
- 55/22 = 5/2

- 85 = 5 × 17
- 34 = 2 × 17
- 85/34 = 5/2

**OUI, elles sont égales** ✅ (toutes deux égales à 5/2)

🎯 **Astuce** : La décomposition permet de simplifier très rapidement !', 3);

  -- ========================================
  -- CHAPITRE 5 : FRACTIONS
  -- ========================================

  INSERT INTO lessons (chapter_id, title, content, order_index) VALUES
  (v_chap_fractions, 'Addition et soustraction de fractions', '# Addition et soustraction de fractions

## Cas 1 : Même dénominateur

**Règle** : On additionne (ou soustrait) les numérateurs et on garde le dénominateur.

**Exemples :**
- 3/7 + 2/7 = (3+2)/7 = **5/7**
- 5/9 - 1/9 = (5-1)/9 = **4/9**
- 2/5 + 1/5 + 3/5 = (2+1+3)/5 = **6/5**

## Cas 2 : Dénominateurs différents

**Méthode** : Mettre au même dénominateur.

### Exemple 1 : 1/3 + 1/6

- Dénominateur commun : 6
- 1/3 = 2/6
- 1/3 + 1/6 = 2/6 + 1/6 = **3/6 = 1/2**

### Exemple 2 : 5/6 - 1/4

- Dénominateur commun : 12
- 5/6 = 10/12
- 1/4 = 3/12
- 5/6 - 1/4 = 10/12 - 3/12 = **7/12**

### Exemple 3 : 2/3 + 5/4

- Dénominateur commun : 12
- 2/3 = 8/12
- 5/4 = 15/12
- 2/3 + 5/4 = 8/12 + 15/12 = **23/12**

## Avec des nombres négatifs

**Exemples :**
- (-3/5) + 2/5 = -1/5
- 7/8 - 9/8 = -2/8 = **-1/4**

💡 **Astuce** : Toujours simplifier le résultat final !', 1),

  (v_chap_fractions, 'Multiplication et division', '# Multiplication et division de fractions

## Multiplication

**Règle** : On multiplie les numérateurs entre eux et les dénominateurs entre eux.

**a/b × c/d = (a×c)/(b×d)**

### Exemples

- 2/3 × 5/7 = (2×5)/(3×7) = **10/21**
- 4/5 × 3/8 = (4×3)/(5×8) = 12/40 = **3/10**
- 7/9 × 3/7 = (7×3)/(9×7) = 21/63 = **1/3**

### Multiplication par un entier

- 5 × 2/3 = 5/1 × 2/3 = 10/3
- 3/4 × 6 = 3/4 × 6/1 = 18/4 = **9/2**

## Division

**Règle** : Diviser par une fraction = Multiplier par son **inverse**.

**a/b : c/d = a/b × d/c**

### Exemples

- 2/3 : 5/7 = 2/3 × 7/5 = **14/15**
- 4/9 : 2/3 = 4/9 × 3/2 = 12/18 = **2/3**
- 5/6 : 2 = 5/6 : 2/1 = 5/6 × 1/2 = **5/12**

## L''inverse d''une fraction

L''**inverse** de a/b est **b/a**.

**Exemples :**
- L''inverse de 3/4 est **4/3**
- L''inverse de 5/2 est **2/5**
- L''inverse de 7 (= 7/1) est **1/7**

💡 **Propriété** : a/b × b/a = 1', 2),

  (v_chap_fractions, 'Calculs complexes avec fractions', '# Calculs complexes avec des fractions

## Plusieurs opérations

### Exemple 1

Calculer : 5/3 - 6 × 1/5

**Étape 1** : Multiplication d''abord
- 6 × 1/5 = 6/5

**Étape 2** : Soustraction
- 5/3 - 6/5
- Dénominateur commun : 15
- 25/15 - 18/15 = **7/15**

### Exemple 2

Calculer : (5/6 - 1/2) × 7/4

**Étape 1** : Parenthèses d''abord
- 5/6 - 1/2 = 5/6 - 3/6 = 2/6 = 1/3

**Étape 2** : Multiplication
- 1/3 × 7/4 = **7/12**

### Exemple 3

Calculer : -7/4 + 1/9 × 4

**Étape 1** : Multiplication
- 1/9 × 4 = 4/9

**Étape 2** : Addition
- -7/4 + 4/9
- Dénominateur commun : 36
- -63/36 + 16/36 = **-47/36**

## Problèmes

**Ex** : Pierre a mangé 2/5 d''un gâteau et Marie 1/4. Quelle fraction reste-t-il ?

**Solution** :
- Total mangé : 2/5 + 1/4 = 8/20 + 5/20 = 13/20
- Reste : 1 - 13/20 = 20/20 - 13/20 = **7/20**

🎯 **Méthode** : Toujours respecter les priorités opératoires !', 3);

  -- ========================================
  -- CHAPITRE 6 : CALCUL LITTÉRAL
  -- ========================================

  INSERT INTO lessons (chapter_id, title, content, order_index) VALUES
  (v_chap_calcul_litteral, 'Expressions littérales', '# Les expressions littérales

## Qu''est-ce qu''une expression littérale ?

Une **expression littérale** contient des **lettres** (variables) et des **nombres**.

### Exemples

- 3x + 5
- 2a - 7
- 4x + 8x
- 3(x + 4)

## Identifier la structure

### Somme ou différence

**3x + 12** est une **SOMME** (deux termes additionnés)
**5x - 7** est une **DIFFÉRENCE** (soustraction)

### Produit

**3(x + 4)** est un **PRODUIT** (multiplication)
**5 × a** s''écrit simplement **5a**

## Vocabulaire

- **Terme** : Partie séparée par + ou -
  - Dans 3x + 5 : les termes sont **3x** et **5**

- **Coefficient** : Nombre devant la lettre
  - Dans 7x : le coefficient est **7**
  - Dans -2a : le coefficient est **-2**

- **Variable** : La lettre (x, a, n, etc.)

## Exemples

**Expression : 4x + 3 - 2x**
- Termes : 4x, 3, -2x
- C''est une somme de 3 termes

**Expression : 5(2x - 1)**
- C''est un produit
- 5 multiplie (2x - 1)

💡 **Important** : Bien identifier la structure avant de calculer !', 1),

  (v_chap_calcul_litteral, 'Développer et réduire', '# Développer et réduire

## Développer un produit

**Développer** = Supprimer les parenthèses en distribuant.

**Règle** : k(a + b) = k×a + k×b

### Exemples

- 3(x + 5) = 3×x + 3×5 = **3x + 15**
- 5(2a - 4) = 5×2a + 5×(-4) = **10a - 20**
- -2(x + 7) = -2×x + (-2)×7 = **-2x - 14**
- 4x(3 + x) = 4x×3 + 4x×x = **12x + 4x²**

## Réduire une expression

**Réduire** = Regrouper les termes semblables.

### Exemples

- 5x + 3x = **8x**
- 7a - 2a + 4a = **9a**
- 3x + 5 + 2x - 1 = 3x + 2x + 5 - 1 = **5x + 4**
- 8x - 3 - 2x + 7 = 8x - 2x - 3 + 7 = **6x + 4**

## Développer ET réduire

### Exemple 1

3(4x - 2) + 5x
= 12x - 6 + 5x
= **17x - 6**

### Exemple 2

6(3 - 1,5x) - 9x
= 18 - 9x - 9x
= **18 - 18x**

### Exemple 3

17x + 4x(5 - x)
= 17x + 20x - 4x²
= **37x - 4x²**

💡 **Attention** : On ne peut additionner que des termes **avec la même lettre** !', 2),

  (v_chap_calcul_litteral, 'Factoriser', '# Factoriser une expression

## Qu''est-ce que factoriser ?

**Factoriser** = Transformer une somme en produit (l''inverse de développer).

## Facteur commun

On cherche ce qui est **commun** à tous les termes.

**Règle** : ka + kb = k(a + b)

### Exemples

**12x - 30**
- Facteur commun : 6
- 12x - 30 = 6×2x - 6×5 = **6(2x - 5)**

**15x² + 18x**
- Facteur commun : 3x
- 15x² + 18x = 3x×5x + 3x×6 = **3x(5x + 6)**

**27x² + 3**
- Facteur commun : 3
- 27x² + 3 = 3×9x² + 3×1 = **3(9x² + 1)**

### Exemple avec soustraction

**20x - 35**
- Facteur commun : 5
- 20x - 35 = 5×4x - 5×7 = **5(4x - 7)**

## Vérification

Pour vérifier, on **développe** le résultat :

5(4x - 7) = 20x - 35 ✅

## Utilité

La factorisation permet de :
- Résoudre des équations
- Simplifier des calculs
- Comparer des programmes de calcul

💡 **Méthode** : Chercher le plus grand facteur commun !', 3);

  -- ========================================
  -- CHAPITRE 7 : ÉQUATIONS
  -- ========================================

  INSERT INTO lessons (chapter_id, title, content, order_index) VALUES
  (v_chap_equations, 'Qu''est-ce qu''une équation ?', '# Les équations

## Définition

Une **équation** est une égalité contenant une **inconnue** (souvent x).

**Résoudre** une équation = Trouver la valeur de x qui rend l''égalité vraie.

### Exemples d''équations

- 3x + 2 = 8
- 5x - 7 = 3
- 2x + 5 = -x - 4

## Tester si un nombre est solution

**Exemple** : 4 est-il solution de 3x + 2 = 14 ?

**Test** : Remplacer x par 4
- 3×4 + 2 = 12 + 2 = 14 ✅
- **OUI, 4 est solution** !

**Exemple 2** : 5 est-il solution de 2x - 1 = 8 ?

**Test** : Remplacer x par 5
- 2×5 - 1 = 10 - 1 = 9 ❌
- **NON, 5 n''est pas solution** !

## Vocabulaire

- **Inconnue** : La lettre à trouver (x)
- **Solution** : La valeur qui vérifie l''équation
- **Résoudre** : Trouver la ou les solutions

## Principe

Pour résoudre, on **isole x** en effectuant les mêmes opérations des deux côtés de l''égalité.

💡 **Important** : Ce qu''on fait à gauche, on le fait aussi à droite !', 1),

  (v_chap_equations, 'Résoudre des équations simples', '# Résoudre des équations du type ax + b = c

## Méthode en 2 étapes

1. **Isoler le terme en x**
2. **Diviser par le coefficient de x**

### Exemple 1 : 4x + 2 = 0

**Étape 1** : On enlève 2 des deux côtés
- 4x + 2 - 2 = 0 - 2
- 4x = -2

**Étape 2** : On divise par 4
- x = -2/4
- **x = -1/2**

### Exemple 2 : 5x - 7 = 3

**Étape 1** : On ajoute 7 aux deux côtés
- 5x - 7 + 7 = 3 + 7
- 5x = 10

**Étape 2** : On divise par 5
- x = 10/5
- **x = 2**

### Exemple 3 : -3x + 6 = 0

**Étape 1** : On enlève 6
- -3x = -6

**Étape 2** : On divise par -3
- x = -6/(-3)
- **x = 2**

## Vérification

Pour l''exemple 2 : 5x - 7 = 3 avec x = 2
- 5×2 - 7 = 10 - 7 = 3 ✅

🎯 **Toujours vérifier** en remplaçant x dans l''équation initiale !', 2),

  (v_chap_equations, 'Équations avec x des deux côtés', '# Résoudre 2x + 5 = -x - 4

## Méthode

Quand x est des deux côtés, on **regroupe tous les x d''un côté**.

### Exemple : 2x + 5 = -x - 4

**Étape 1** : Ajouter x des deux côtés
- 2x + x + 5 = -x + x - 4
- 3x + 5 = -4

**Étape 2** : Enlever 5 des deux côtés
- 3x = -4 - 5
- 3x = -9

**Étape 3** : Diviser par 3
- x = -9/3
- **x = -3**

### Exemple 2 : 5x - 2 = 3x + 8

**Étape 1** : Soustraire 3x des deux côtés
- 5x - 3x - 2 = 3x - 3x + 8
- 2x - 2 = 8

**Étape 2** : Ajouter 2 des deux côtés
- 2x = 10

**Étape 3** : Diviser par 2
- **x = 5**

### Exemple 3 : 7x + 3 = 2x - 12

**Étape 1** : Soustraire 2x
- 5x + 3 = -12

**Étape 2** : Soustraire 3
- 5x = -15

**Étape 3** : Diviser par 5
- **x = -3**

## Vérification (Exemple 1)

2x + 5 = -x - 4 avec x = -3
- Gauche : 2×(-3) + 5 = -6 + 5 = -1
- Droite : -(-3) - 4 = 3 - 4 = -1 ✅

💡 **Objectif** : Avoir tous les x d''un côté, tous les nombres de l''autre !', 3);

  RAISE NOTICE '============================================';
  RAISE NOTICE 'Partie 2/2 des lecons de Mathematiques 4eme creee';
  RAISE NOTICE 'Chapitres : Nombres premiers, Fractions, Calcul litteral, Equations';
  RAISE NOTICE 'Contenu aligne sur le programme officiel';
  RAISE NOTICE '============================================';

END $$;
