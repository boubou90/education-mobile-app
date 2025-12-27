-- MATHEMATIQUES 4EME - PROGRAMME OFFICIEL
-- Contenu aligne sur les attendus de fin d annee
-- Education Nationale - Eduscol

-- Ce fichier contient :
-- - 8 chapitres de mathematiques
-- - Lecons pour les chapitres 1 a 3
-- - Chapitres 4-7 : voir MATHS_4EME_OFFICIEL_PARTIE2.sql
-- - Questions de quiz : voir MATHS_4EME_QUIZ_OFFICIEL.sql

DO $$
DECLARE
  v_math_id UUID;
  v_4eme_id UUID;

  -- Variables pour les chapitres
  v_chap_relatifs UUID;
  v_chap_puissances UUID;
  v_chap_racines UUID;
  v_chap_premiers UUID;
  v_chap_fractions UUID;
  v_chap_litteral UUID;
  v_chap_equations UUID;
  v_chap_pythagore UUID;

BEGIN
  -- Recuperer l ID de la matiere Mathematiques
  SELECT id INTO v_math_id FROM subjects WHERE slug = 'mathematiques';

  -- Recuperer l ID du niveau 4eme
  SELECT id INTO v_4eme_id FROM grades WHERE slug = '4eme';

  -- Verifier que les IDs existent
  IF v_math_id IS NULL THEN
    RAISE EXCEPTION 'Matiere Mathematiques non trouvee. Executez d abord SCHEMA_PROGRESSION.sql';
  END IF;

  IF v_4eme_id IS NULL THEN
    RAISE EXCEPTION 'Niveau 4eme non trouve. Executez d abord SCHEMA_PROGRESSION.sql';
  END IF;

  -- ============================================
  -- CREATION DES 8 CHAPITRES
  -- ============================================

  INSERT INTO chapters (subject_id, grade_id, title, slug, description, order_index)
  VALUES
    (v_math_id, v_4eme_id, 'Les nombres relatifs', 'nombres-relatifs', 'Nombres positifs et negatifs, operations', 1),
    (v_math_id, v_4eme_id, 'Les puissances de 10', 'puissances-10', 'Notation scientifique et prefixes', 2),
    (v_math_id, v_4eme_id, 'Les racines carrees', 'racines-carrees', 'Definition et utilisation', 3),
    (v_math_id, v_4eme_id, 'Nombres premiers et divisibilite', 'nombres-premiers', 'Decomposition et simplification', 4),
    (v_math_id, v_4eme_id, 'Les fractions', 'fractions', 'Calculs avec les nombres rationnels', 5),
    (v_math_id, v_4eme_id, 'Le calcul litteral', 'calcul-litteral', 'Developper, factoriser, reduire', 6),
    (v_math_id, v_4eme_id, 'Les equations', 'equations', 'Resoudre des equations du premier degre', 7),
    (v_math_id, v_4eme_id, 'Le theoreme de Pythagore', 'pythagore', 'Calculs dans le triangle rectangle', 8);

  -- Recuperer les IDs des chapitres crees
  SELECT id INTO v_chap_relatifs FROM chapters WHERE slug = 'nombres-relatifs' AND grade_id = v_4eme_id;
  SELECT id INTO v_chap_puissances FROM chapters WHERE slug = 'puissances-10' AND grade_id = v_4eme_id;
  SELECT id INTO v_chap_racines FROM chapters WHERE slug = 'racines-carrees' AND grade_id = v_4eme_id;
  SELECT id INTO v_chap_premiers FROM chapters WHERE slug = 'nombres-premiers' AND grade_id = v_4eme_id;
  SELECT id INTO v_chap_fractions FROM chapters WHERE slug = 'fractions' AND grade_id = v_4eme_id;
  SELECT id INTO v_chap_litteral FROM chapters WHERE slug = 'calcul-litteral' AND grade_id = v_4eme_id;
  SELECT id INTO v_chap_equations FROM chapters WHERE slug = 'equations' AND grade_id = v_4eme_id;
  SELECT id INTO v_chap_pythagore FROM chapters WHERE slug = 'pythagore' AND grade_id = v_4eme_id;

  -- ============================================
  -- CHAPITRE 1 : LES NOMBRES RELATIFS
  -- ============================================

  -- Lecon 1.1 : Definition et notation
  INSERT INTO lessons (chapter_id, title, content, order_index) VALUES
  (v_chap_relatifs, 'Definition et notation', '# Les nombres relatifs

## Definition

Un **nombre relatif** est un nombre qui peut etre :
- **Positif** (exemple : +5, +12.3)
- **Negatif** (exemple : -3, -7.8)
- **Nul** (0)

## Notation

- Les nombres positifs peuvent s ecrire avec ou sans le signe + :
  - +5 ou 5 (c est la meme chose)
  - +12 ou 12

- Les nombres negatifs s ecrivent toujours avec le signe - :
  - -3 (trois negatif)
  - -7.8 (sept virgule huit negatif)

## Exemples dans la vie courante

| Situation | Nombre relatif |
|-----------|----------------|
| Temperature de 5 degres au-dessus de 0 | +5 °C |
| Temperature de 3 degres en-dessous de 0 | -3 °C |
| Un gain de 20 euros | +20 € |
| Une perte de 15 euros | -15 € |
| 10 metres au-dessus du niveau de la mer | +10 m |
| 50 metres sous le niveau de la mer | -50 m |

## A retenir

💡 **Astuce** : Le signe indique la direction par rapport a zero.
- **Positif** = dans un sens (droite, haut, gain)
- **Negatif** = dans l autre sens (gauche, bas, perte)

## Exercice mental

Represente ces situations par un nombre relatif :
1. Une dette de 30 euros → **-30**
2. Une altitude de 150 m → **+150**
3. 5 degres sous zero → **-5**
', 1);

  -- Lecon 1.2 : Comparaison des nombres relatifs
  INSERT INTO lessons (chapter_id, title, content, order_index) VALUES
  (v_chap_relatifs, 'Comparaison des nombres relatifs', '# Comparer des nombres relatifs

## Regle generale

Sur une **droite graduee**, un nombre est plus grand qu un autre s il est situe **a droite** de celui-ci.

```
    -5    -3    -1    0    +2    +4    +6
    ●-----●-----●-----●-----●-----●-----●
    |                       |           |
  plus petit             zero      plus grand
```

## Regles de comparaison

### Regle 1 : Tout nombre positif > tout nombre negatif

Exemples :
- +3 > -5 (meme si 3 < 5 en valeur absolue)
- +0.1 > -100

### Regle 2 : Comparer deux nombres negatifs

**Attention !** Entre deux nombres negatifs, le plus grand est celui qui a la plus petite **distance a zero**.

Exemples :
- -3 > -7 (car -3 est plus proche de zero)
- -1 > -5
- -10 < -2 (car -10 est plus loin de zero)

### Regle 3 : Comparer deux nombres positifs

On compare comme des nombres habituels :
- +5 < +12
- +3.5 > +2.1

## Tableau recapitulatif

| Comparaison | Resultat | Explication |
|-------------|----------|-------------|
| +7 ? -3 | +7 > -3 | Positif > Negatif |
| -2 ? -8 | -2 > -8 | -2 plus proche de 0 |
| -5 ? +1 | -5 < +1 | Negatif < Positif |
| 0 ? -4 | 0 > -4 | 0 > tout negatif |

## Methode pour comparer

1. **Placer les nombres sur une droite graduee** (mentalement ou sur papier)
2. **Le nombre le plus a droite est le plus grand**

💡 **Astuce** : Si tu hesites entre deux nombres negatifs, demande-toi : "Lequel est le plus proche de zero ?" C est celui-la le plus grand !

## Exercice

Range dans l ordre croissant :
**-5, +3, -1, 0, +7, -10**

**Solution** : -10 < -5 < -1 < 0 < +3 < +7
', 2);

  -- Lecon 1.3 : Addition et soustraction
  INSERT INTO lessons (chapter_id, title, content, order_index) VALUES
  (v_chap_relatifs, 'Addition et soustraction', '# Addition et soustraction de nombres relatifs

## Addition de deux nombres de MEME SIGNE

### Nombres positifs
On additionne normalement :
- (+3) + (+5) = +8
- (+12) + (+7) = +19

### Nombres negatifs
On additionne les **distances a zero** et on garde le signe **-** :
- (-3) + (-5) = -8
- (-12) + (-7) = -19

💡 **Regle** : Meme signe → on additionne et on garde le signe

## Addition de deux nombres de SIGNES DIFFERENTS

On calcule la **difference** des distances a zero et on prend le signe du nombre qui a la plus grande distance.

### Exemples :

**Exemple 1** : (+7) + (-3)
- Distance de +7 a zero : 7
- Distance de -3 a zero : 3
- Difference : 7 - 3 = 4
- Le plus grand en valeur absolue est +7 (positif)
- **Resultat** : +4

**Exemple 2** : (-8) + (+5)
- Distance de -8 a zero : 8
- Distance de +5 a zero : 5
- Difference : 8 - 5 = 3
- Le plus grand en valeur absolue est -8 (negatif)
- **Resultat** : -3

**Exemple 3** : (+10) + (-10)
- Distances egales : 10 et 10
- Difference : 0
- **Resultat** : 0

💡 **Regle** : Signes differents → on soustrait et on garde le signe du "plus fort"

## Soustraction de nombres relatifs

**Soustraire un nombre = Ajouter son oppose**

### Exemples :

- (+5) - (+3) = (+5) + (-3) = +2
- (+5) - (-3) = (+5) + (+3) = +8
- (-7) - (+2) = (-7) + (-2) = -9
- (-7) - (-2) = (-7) + (+2) = -5

## Tableau recapitulatif

| Operation | Transformation | Calcul | Resultat |
|-----------|----------------|--------|----------|
| (+8) - (+3) | (+8) + (-3) | 8 - 3 | +5 |
| (+8) - (-3) | (+8) + (+3) | 8 + 3 | +11 |
| (-8) - (+3) | (-8) + (-3) | -(8+3) | -11 |
| (-8) - (-3) | (-8) + (+3) | -(8-3) | -5 |

## Methode en 3 etapes

1. **Transformer** la soustraction en addition
2. **Appliquer** les regles d addition
3. **Calculer** le resultat

💡 **Astuce pour retenir** :
- **Moins et moins = plus** : -(-5) = +5
- **Moins et plus = moins** : -(+5) = -5
', 3);

  -- Lecon 1.4 : Multiplication et division
  INSERT INTO lessons (chapter_id, title, content, order_index) VALUES
  (v_chap_relatifs, 'Multiplication et division', '# Multiplication et division de nombres relatifs

## Regle des signes (TRES IMPORTANTE !)

Cette regle fonctionne pour la **multiplication** ET la **division**.

### Deux nombres de MEME SIGNE

**Positif × Positif = Positif**
- (+3) × (+5) = +15
- (+12) × (+2) = +24

**Negatif × Negatif = Positif**
- (-3) × (-5) = +15
- (-12) × (-2) = +24

💡 **Retenir** : MEME signe → Resultat POSITIF

### Deux nombres de SIGNES DIFFERENTS

**Positif × Negatif = Negatif**
- (+3) × (-5) = -15
- (+12) × (-2) = -24

**Negatif × Positif = Negatif**
- (-3) × (+5) = -15
- (-12) × (+2) = -24

💡 **Retenir** : Signes DIFFERENTS → Resultat NEGATIF

## Tableau recapitulatif

| Operation | Signe du resultat | Exemple |
|-----------|-------------------|---------|
| + × + | + | (+4) × (+3) = +12 |
| - × - | + | (-4) × (-3) = +12 |
| + × - | - | (+4) × (-3) = -12 |
| - × + | - | (-4) × (+3) = -12 |

## Division de nombres relatifs

**Les memes regles s appliquent !**

### Exemples de divisions :

- (+12) ÷ (+3) = +4
- (-12) ÷ (-3) = +4
- (+12) ÷ (-3) = -4
- (-12) ÷ (+3) = -4

## Methode en 2 etapes

1. **Determiner le signe** du resultat (selon la regle des signes)
2. **Calculer** le resultat numerique (sans les signes)

### Exemple 1 : (-15) × (+3)
1. Signes differents → resultat **negatif**
2. 15 × 3 = 45
3. **Resultat : -45**

### Exemple 2 : (-20) ÷ (-4)
1. Meme signe (tous les deux negatifs) → resultat **positif**
2. 20 ÷ 4 = 5
3. **Resultat : +5**

## Produits multiples

Quand on multiplie plusieurs nombres :

**Compter les signes negatifs** :
- **Nombre PAIR de negatifs** → Resultat POSITIF
- **Nombre IMPAIR de negatifs** → Resultat NEGATIF

### Exemples :

**(-2) × (-3) × (-5)**
- 3 signes negatifs (impair) → resultat negatif
- 2 × 3 × 5 = 30
- **Resultat : -30**

**(-2) × (-3) × (+5)**
- 2 signes negatifs (pair) → resultat positif
- 2 × 3 × 5 = 30
- **Resultat : +30**

## A retenir

💡 **Moyen mnemotechnique** :
- **Amis du meme groupe (+/+ ou -/-)** → Resultat positif (+)
- **Ennemis de groupes opposes (+/- ou -/+)** → Resultat negatif (-)

💡 **Pour les produits** :
- Nombre **PAIR** de (-) → Resultat (+)
- Nombre **IMPAIR** de (-) → Resultat (-)
', 4);

  -- ============================================
  -- CHAPITRE 2 : LES PUISSANCES DE 10
  -- ============================================

  -- Lecon 2.1 : Puissances positives et negatives
  INSERT INTO lessons (chapter_id, title, content, order_index) VALUES
  (v_chap_puissances, 'Puissances positives et negatives', '# Les puissances de 10

## Puissances de 10 POSITIVES

Une puissance de 10 positive represente le nombre de **zeros** apres le 1.

### Definition

**10^n = 1 suivi de n zeros**

### Exemples :

| Puissance | Calcul | Resultat | Nombre de zeros |
|-----------|--------|----------|-----------------|
| 10^1 | 10 | 10 | 1 zero |
| 10^2 | 10 × 10 | 100 | 2 zeros |
| 10^3 | 10 × 10 × 10 | 1 000 | 3 zeros |
| 10^4 | 10 × 10 × 10 × 10 | 10 000 | 4 zeros |
| 10^6 | 10 × ... × 10 (6 fois) | 1 000 000 | 6 zeros |

💡 **Astuce** : 10^5 = 100 000 → **5 zeros** apres le 1

## Puissances de 10 NEGATIVES

Une puissance de 10 negative represente une **fraction decimale**.

### Definition

**10^(-n) = 1 / 10^n**

C est l **inverse** de 10^n.

### Exemples :

| Puissance | Fraction | Decimal | Explication |
|-----------|----------|---------|-------------|
| 10^(-1) | 1/10 | 0,1 | 1 chiffre apres la virgule |
| 10^(-2) | 1/100 | 0,01 | 2 chiffres apres la virgule |
| 10^(-3) | 1/1000 | 0,001 | 3 chiffres apres la virgule |
| 10^(-4) | 1/10000 | 0,0001 | 4 chiffres apres la virgule |

💡 **Astuce** : 10^(-3) = 0,001 → le 1 est en **3e position** apres la virgule

## Regle generale

### Exposant POSITIF
**10^n = 1 suivi de n zeros**
- 10^7 = 10 000 000 (7 zeros)

### Exposant NEGATIF
**10^(-n) = 0, suivi de (n-1) zeros et d un 1**
- 10^(-5) = 0,00001 (4 zeros puis un 1)

## Cas particulier : 10^0

**10^0 = 1**

C est une convention mathematique : tout nombre (sauf 0) eleve a la puissance 0 vaut 1.

## Exemples d utilisation

### Multiplier par une puissance de 10

**Multiplier par 10^n (positif)** → Deplacer la virgule vers la **droite** de n rangs
- 3,5 × 10^2 = 350
- 12 × 10^3 = 12 000

**Multiplier par 10^(-n) (negatif)** → Deplacer la virgule vers la **gauche** de n rangs
- 3,5 × 10^(-2) = 0,035
- 12 × 10^(-3) = 0,012

💡 **Regle simple** :
- Exposant **positif** → virgule a **droite** (nombre plus grand)
- Exposant **negatif** → virgule a **gauche** (nombre plus petit)
', 1);

  -- Lecon 2.2 : Notation scientifique
  INSERT INTO lessons (chapter_id, title, content, order_index) VALUES
  (v_chap_puissances, 'Notation scientifique', '# La notation scientifique

## Definition

La **notation scientifique** permet d ecrire des tres grands ou tres petits nombres de facon simple.

**Format** : a × 10^n

Ou :
- **a** est un nombre decimal avec **un seul chiffre non nul avant la virgule**
- **1 ≤ a < 10**
- **n** est un entier relatif (positif ou negatif)

## Exemples de nombres en notation scientifique

### Grands nombres

| Nombre normal | Notation scientifique | Explication |
|---------------|----------------------|-------------|
| 3 000 | 3 × 10^3 | Virgule deplacee de 3 rangs |
| 58 000 | 5,8 × 10^4 | Virgule deplacee de 4 rangs |
| 1 500 000 | 1,5 × 10^6 | Virgule deplacee de 6 rangs |
| 299 792 458 | 2,99792458 × 10^8 | Vitesse de la lumiere (m/s) |

### Petits nombres

| Nombre normal | Notation scientifique | Explication |
|---------------|----------------------|-------------|
| 0,005 | 5 × 10^(-3) | Virgule deplacee de 3 rangs a gauche |
| 0,000 12 | 1,2 × 10^(-4) | Virgule deplacee de 4 rangs a gauche |
| 0,000 000 56 | 5,6 × 10^(-7) | Virgule deplacee de 7 rangs a gauche |

## Methode pour ecrire en notation scientifique

### Etape 1 : Placer la virgule
Deplacer la virgule pour avoir **un seul chiffre non nul avant la virgule**.

### Etape 2 : Compter les deplacements
- Virgule **vers la gauche** → exposant **positif**
- Virgule **vers la droite** → exposant **negatif**

### Exemple 1 : 45 000

1. Placer la virgule : 4,5
2. Compter : virgule deplacee de 4 rangs vers la **gauche**
3. **Resultat** : 4,5 × 10^4

### Exemple 2 : 0,000 38

1. Placer la virgule : 3,8
2. Compter : virgule deplacee de 4 rangs vers la **droite**
3. **Resultat** : 3,8 × 10^(-4)

## Verifications

Une notation scientifique est **correcte** si :
- ✅ Il y a **un seul chiffre non nul** avant la virgule
- ✅ Ce chiffre est entre 1 et 9 (1 ≤ a < 10)

### Exemples INCORRECTS :

| Incorrect | Pourquoi ? | Correct |
|-----------|------------|---------|
| 0,5 × 10^3 | 0 avant la virgule | 5 × 10^2 |
| 12 × 10^5 | 2 chiffres avant la virgule | 1,2 × 10^6 |
| 150 × 10^2 | 3 chiffres avant la virgule | 1,5 × 10^4 |

## Applications courantes

### Astronomie
- Distance Terre-Soleil : 1,5 × 10^11 m (150 millions de km)
- Masse du Soleil : 2 × 10^30 kg

### Biologie
- Taille d une bacterie : 2 × 10^(-6) m
- Taille d un virus : 1 × 10^(-7) m

### Physique
- Masse d un electron : 9,1 × 10^(-31) kg
- Charge elementaire : 1,6 × 10^(-19) C

💡 **Avantage** : Ecrire et comparer facilement des nombres tres grands ou tres petits !
', 2);

  -- Lecon 2.3 : Prefixes (nano a giga)
  INSERT INTO lessons (chapter_id, title, content, order_index) VALUES
  (v_chap_puissances, 'Prefixes (nano a giga)', '# Les prefixes et les puissances de 10

## Les prefixes dans la vie courante

Les **prefixes** permettent d exprimer des multiples ou sous-multiples d une unite en utilisant les puissances de 10.

## Tableau des principaux prefixes

### Prefixes pour les GRANDS nombres (positifs)

| Prefixe | Symbole | Puissance de 10 | Valeur | Exemple |
|---------|---------|-----------------|--------|---------|
| kilo | k | 10^3 | 1 000 | 1 km = 1 000 m |
| mega | M | 10^6 | 1 000 000 | 1 Mo = 1 000 000 octets |
| giga | G | 10^9 | 1 000 000 000 | 1 Go = 1 000 000 000 octets |
| tera | T | 10^12 | 1 000 000 000 000 | 1 To = 1 000 milliards d octets |

### Prefixes pour les PETITS nombres (negatifs)

| Prefixe | Symbole | Puissance de 10 | Valeur | Exemple |
|---------|---------|-----------------|--------|---------|
| milli | m | 10^(-3) | 0,001 | 1 mm = 0,001 m |
| micro | μ | 10^(-6) | 0,000 001 | 1 μm = 0,000 001 m |
| nano | n | 10^(-9) | 0,000 000 001 | 1 nm = 0,000 000 001 m |
| pico | p | 10^(-12) | 0,000 000 000 001 | 1 ps = 10^(-12) s |

## Conversions courantes

### Longueurs

**Convertir vers des unites plus petites** (× puissance de 10) :
- 5 km = 5 × 10^3 m = 5 000 m
- 3 m = 3 × 10^3 mm = 3 000 mm
- 2 cm = 2 × 10^(-2) m = 0,02 m

**Convertir vers des unites plus grandes** (÷ puissance de 10) :
- 7 500 m = 7 500 ÷ 10^3 km = 7,5 km
- 0,005 m = 5 × 10^(-3) m = 5 mm

### Masses

- 1 kg = 10^3 g = 1 000 g
- 1 g = 10^3 mg = 1 000 mg
- 1 tonne = 10^3 kg = 1 000 kg

### Informatique (octets)

- 1 Ko (kilooctet) = 10^3 octets = 1 000 octets
- 1 Mo (megaoctet) = 10^6 octets = 1 000 000 octets
- 1 Go (gigaoctet) = 10^9 octets = 1 milliard d octets
- 1 To (teraoctet) = 10^12 octets = 1 000 milliards d octets

## Methode de conversion

### Etape 1 : Identifier les prefixes
Exemple : Convertir 3,5 km en m
- kilo (k) = 10^3

### Etape 2 : Multiplier ou diviser
- Pour passer de **km a m** : multiplier par 10^3
- 3,5 km = 3,5 × 10^3 m = 3 500 m

### Exemple 2 : Convertir 250 nm en m
- nano (n) = 10^(-9)
- 250 nm = 250 × 10^(-9) m = 2,5 × 10^(-7) m

## Applications pratiques

### Technologie
- Processeur : gravure en 7 nm (nanometres)
- Disque dur : capacite de 2 To (teraoctets)

### Medecine
- Globule rouge : diametre 7 μm (micrometres)
- Virus : taille 100 nm (nanometres)

### Sciences
- Longueur d onde lumiere rouge : 650 nm
- Frequence radio FM : 100 MHz (megahertz)

💡 **Astuce pour retenir l ordre** :
**Nano < Micro < Milli < (unite) < Kilo < Mega < Giga < Tera**

Chaque etape = multiplication ou division par 1 000 (10^3)

## Exercice rapide

**Convertir en metre :**
1. 5 km = ? → **5 000 m**
2. 300 mm = ? → **0,3 m**
3. 2 000 μm = ? → **0,002 m** ou **2 × 10^(-3) m**
', 3);

  -- ============================================
  -- CHAPITRE 3 : LES RACINES CARREES
  -- ============================================

  -- Lecon 3.1 : Definition de la racine carree
  INSERT INTO lessons (chapter_id, title, content, order_index) VALUES
  (v_chap_racines, 'Definition de la racine carree', '# La racine carree

## Definition

La **racine carree** d un nombre positif a est le nombre positif dont le **carre** vaut a.

On note : **√a**

### En formule :

Si **√a = b**, alors **b^2 = a** (avec b ≥ 0)

## Exemples de base

| Nombre a | Racine carree √a | Verification (b^2) |
|----------|------------------|---------------------|
| 4 | 2 | 2^2 = 4 ✓ |
| 9 | 3 | 3^2 = 9 ✓ |
| 16 | 4 | 4^2 = 16 ✓ |
| 25 | 5 | 5^2 = 25 ✓ |
| 36 | 6 | 6^2 = 36 ✓ |
| 49 | 7 | 7^2 = 49 ✓ |
| 64 | 8 | 8^2 = 64 ✓ |
| 81 | 9 | 9^2 = 81 ✓ |
| 100 | 10 | 10^2 = 100 ✓ |
| 144 | 12 | 12^2 = 144 ✓ |

## Carres parfaits

Un **carre parfait** est un nombre qui est le carre d un entier.

### Liste des carres parfaits de 1 a 144 :

**1, 4, 9, 16, 25, 36, 49, 64, 81, 100, 121, 144**

💡 **A connaitre par cœur** jusqu a 12^2 = 144 !

## Proprietes importantes

### Propriete 1 : Racine carree de 0 et 1
- √0 = 0
- √1 = 1

### Propriete 2 : Racine et carre s annulent
- (√a)^2 = a
- √(a^2) = a (si a ≥ 0)

**Exemples** :
- (√5)^2 = 5
- √(7^2) = √49 = 7

### Propriete 3 : Seuls les nombres POSITIFS ont une racine carree

❌ **√(-4) n existe pas** (dans les nombres que tu connais)

✅ **√4 = 2** existe

## Utilisation de la calculatrice

Sur la plupart des calculatrices, le bouton racine carree est note **√** ou **√x**.

**Exemple** : Pour calculer √50
1. Taper 50
2. Appuyer sur √
3. Resultat : 7,071... (nombre decimal non entier)

## Racines carrees exactes et approchees

### Racine carree EXACTE
Quand le resultat est un **nombre entier** :
- √25 = 5 (exactement)
- √64 = 8 (exactement)

### Racine carree APPROCHEE
Quand le resultat n est **pas un entier** :
- √2 ≈ 1,414
- √3 ≈ 1,732
- √50 ≈ 7,071

💡 Le symbole **≈** signifie "environ egal a"

## Application : Calculer un cote

Si l aire d un carre est **36 cm^2**, quel est son cote ?

**Solution** :
- Aire = cote^2 = 36
- cote = √36 = 6 cm

## A retenir

✅ **√a** est le nombre positif dont le carre vaut a

✅ Connaitre les carres de 1 a 12

✅ (√a)^2 = a

✅ La racine carree d un nombre negatif n existe pas
', 1);

  -- Lecon 3.2 : Encadrement entre deux entiers
  INSERT INTO lessons (chapter_id, title, content, order_index) VALUES
  (v_chap_racines, 'Encadrement entre deux entiers', '# Encadrer une racine carree

## Pourquoi encadrer ?

Beaucoup de nombres ne sont **pas des carres parfaits**. Leur racine carree n est donc **pas un entier**.

Mais on peut **encadrer** cette racine entre deux entiers consecutifs.

## Methode pour encadrer √a

### Etape 1 : Trouver deux carres parfaits qui encadrent a

Chercher deux entiers n et n+1 tels que :
**n^2 < a < (n+1)^2**

### Etape 2 : Prendre les racines carrees

**n < √a < n+1**

## Exemples detailles

### Exemple 1 : Encadrer √50

**Etape 1** : Chercher deux carres parfaits autour de 50
- 7^2 = 49
- 8^2 = 64
- Donc : 49 < 50 < 64

**Etape 2** : Prendre les racines
- √49 < √50 < √64
- **7 < √50 < 8**

**Verification avec calculatrice** : √50 ≈ 7,07 ✓

### Exemple 2 : Encadrer √20

**Etape 1** : Chercher deux carres parfaits autour de 20
- 4^2 = 16
- 5^2 = 25
- Donc : 16 < 20 < 25

**Etape 2** : Prendre les racines
- √16 < √20 < √25
- **4 < √20 < 5**

**Verification avec calculatrice** : √20 ≈ 4,47 ✓

### Exemple 3 : Encadrer √100

**Attention !** 100 est un carre parfait.
- √100 = 10 (exactement)
- Pas besoin d encadrement

## Tableau des carres parfaits utiles

| n | n^2 | Racine |
|---|-----|--------|
| 1 | 1 | √1 = 1 |
| 2 | 4 | √4 = 2 |
| 3 | 9 | √9 = 3 |
| 4 | 16 | √16 = 4 |
| 5 | 25 | √25 = 5 |
| 6 | 36 | √36 = 6 |
| 7 | 49 | √49 = 7 |
| 8 | 64 | √64 = 8 |
| 9 | 81 | √81 = 9 |
| 10 | 100 | √100 = 10 |
| 11 | 121 | √121 = 11 |
| 12 | 144 | √144 = 12 |

💡 **Apprendre ce tableau par cœur** facilite beaucoup les encadrements !

## Exercices d entrainement

**Encadre les racines carrees suivantes :**

1. √10
   - 3^2 = 9 et 4^2 = 16
   - 9 < 10 < 16
   - **3 < √10 < 4**

2. √75
   - 8^2 = 64 et 9^2 = 81
   - 64 < 75 < 81
   - **8 < √75 < 9**

3. √130
   - 11^2 = 121 et 12^2 = 144
   - 121 < 130 < 144
   - **11 < √130 < 12**

## Encadrement plus precis (decimal)

On peut affiner l encadrement en testant des decimaux.

**Exemple** : Encadrer √50 a 0,1 pres

On sait que 7 < √50 < 8.

Testons :
- 7,0^2 = 49
- 7,1^2 = 50,41

Donc : **7,0 < √50 < 7,1**

Encore plus precis :
- 7,07^2 = 49,9849
- 7,08^2 = 50,1264

Donc : **7,07 < √50 < 7,08**

## Application avec le theoreme de Pythagore

Dans un triangle rectangle de cotes 5 cm et 12 cm, l hypotenuse h verifie :
- h^2 = 5^2 + 12^2 = 25 + 144 = 169
- h = √169 = 13 cm (carre parfait !)

Si les cotes sont 3 cm et 4 cm :
- h^2 = 9 + 16 = 25
- h = √25 = 5 cm

💡 **Astuce** : Retenir les triplets pythagoriciens classiques (3-4-5, 5-12-13, 8-15-17...)
', 2);

  RAISE NOTICE '============================================';
  RAISE NOTICE 'Donnees inserees avec succes !';
  RAISE NOTICE '============================================';
  RAISE NOTICE 'Chapitres crees : 8';
  RAISE NOTICE 'Lecons creees : 9 (Chapitres 1-3)';
  RAISE NOTICE '';
  RAISE NOTICE 'PROCHAINES ETAPES :';
  RAISE NOTICE '1. Executer MATHS_4EME_OFFICIEL_PARTIE2.sql';
  RAISE NOTICE '2. Executer MATHS_4EME_QUIZ_OFFICIEL.sql';
  RAISE NOTICE '============================================';

END $$;
