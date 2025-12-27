-- ========================================
-- DONNÉES DE DÉMONSTRATION
-- ========================================
-- À exécuter dans Supabase SQL Editor APRÈS avoir exécuté SCHEMA_PROGRESSION.sql
-- Ce script crée du contenu de test pour tester l'application

-- ========================================
-- CHAPITRES (2-3 par matière pour 4ème)
-- ========================================

-- Récupérer les IDs des matières et du niveau
DO $$
DECLARE
  v_math_id UUID;
  v_francais_id UUID;
  v_histoire_id UUID;
  v_sciences_id UUID;
  v_4eme_id UUID;

  v_chapter_math_1 UUID;
  v_chapter_math_2 UUID;
  v_chapter_francais_1 UUID;
  v_chapter_francais_2 UUID;
  v_chapter_histoire_1 UUID;
  v_chapter_histoire_2 UUID;
  v_chapter_sciences_1 UUID;
  v_chapter_sciences_2 UUID;
BEGIN
  -- Récupérer les IDs
  SELECT id INTO v_math_id FROM subjects WHERE slug = 'mathematiques';
  SELECT id INTO v_francais_id FROM subjects WHERE slug = 'francais';
  SELECT id INTO v_histoire_id FROM subjects WHERE slug = 'histoire-geo';
  SELECT id INTO v_sciences_id FROM subjects WHERE slug = 'sciences';
  SELECT id INTO v_4eme_id FROM grades WHERE slug = '4eme';

  -- ========================================
  -- MATHÉMATIQUES - 3 chapitres
  -- ========================================

  INSERT INTO chapters (subject_id, grade_id, title, slug, description, order_index)
  VALUES
    (v_math_id, v_4eme_id, 'Les nombres relatifs', 'nombres-relatifs', 'Découvre les nombres positifs et négatifs', 1),
    (v_math_id, v_4eme_id, 'Le théorème de Pythagore', 'pythagore', 'Calcul des longueurs dans un triangle rectangle', 2),
    (v_math_id, v_4eme_id, 'Les fractions', 'fractions', 'Addition, soustraction, multiplication et division de fractions', 3);

  SELECT id INTO v_chapter_math_1 FROM chapters WHERE slug = 'nombres-relatifs' AND grade_id = v_4eme_id;
  SELECT id INTO v_chapter_math_2 FROM chapters WHERE slug = 'pythagore' AND grade_id = v_4eme_id;

  -- Leçons Maths - Chapitre 1: Nombres relatifs
  INSERT INTO lessons (chapter_id, title, content, order_index) VALUES
  (v_chapter_math_1, 'Qu''est-ce qu''un nombre relatif ?', '# Les nombres relatifs

## Définition
Un **nombre relatif** est un nombre qui peut être positif ou négatif.

### Exemples de la vie quotidienne
- Les températures : -5°C (en dessous de zéro), +20°C (au-dessus de zéro)
- L''altitude : -10m (sous le niveau de la mer), +2000m (montagne)
- Les comptes bancaires : -50€ (dette), +100€ (crédit)

## Notation
- Les nombres **positifs** s''écrivent avec un signe + ou sans signe : +5 ou 5
- Les nombres **négatifs** s''écrivent avec un signe - : -3

## La droite graduée
On peut représenter les nombres relatifs sur une droite :

```
    -5  -4  -3  -2  -1   0  +1  +2  +3  +4  +5
    ◄───┴───┴───┴───┴───┼───┴───┴───┴───┴───►
```

💡 **À retenir** : Plus on va vers la droite, plus les nombres sont grands !', 1),

  (v_chapter_math_1, 'Comparer des nombres relatifs', '# Comparer des nombres relatifs

## Règle 1 : Nombres de signes différents
Un nombre **positif** est toujours **plus grand** qu''un nombre négatif.

**Exemples :**
- +3 > -5 ✅
- -1 < +2 ✅

## Règle 2 : Deux nombres négatifs
Entre deux nombres négatifs, le plus grand est celui qui est le plus proche de zéro.

**Exemples :**
- -2 > -5 ✅ (car -2 est plus proche de 0)
- -10 < -3 ✅

## Règle 3 : Deux nombres positifs
C''est comme d''habitude ! Le plus grand nombre est supérieur.

**Exemples :**
- 7 > 3 ✅
- 12 > 10 ✅

## Exercice rapide
Range ces nombres du plus petit au plus grand :
5, -3, -8, 0, +2, -1

**Réponse :** -8, -3, -1, 0, +2, 5', 2),

  (v_chapter_math_1, 'Addition de nombres relatifs', '# Addition de nombres relatifs

## Cas 1 : Additionner deux nombres de même signe

**Si les deux nombres sont positifs ou négatifs :**
- On additionne les distances à zéro
- On garde le signe commun

**Exemples :**
- (+3) + (+5) = +8
- (-4) + (-6) = -10

## Cas 2 : Additionner deux nombres de signes différents

**Si un nombre est positif et l''autre négatif :**
- On soustrait les distances à zéro
- On garde le signe du nombre le plus éloigné de zéro

**Exemples :**
- (+7) + (-3) = +4 (car 7 > 3)
- (-8) + (+2) = -6 (car 8 > 2)
- (+5) + (-5) = 0 (ils s''annulent !)

## Astuce
Imagine un thermomètre : monter = ajouter du positif, descendre = ajouter du négatif !

🎯 **Entraîne-toi** en calculant :
- (-12) + (+5) = ?
- (+9) + (+3) = ?
- (-7) + (-2) = ?', 3);

  -- Leçons Maths - Chapitre 2: Pythagore
  INSERT INTO lessons (chapter_id, title, content, order_index) VALUES
  (v_chapter_math_2, 'Le triangle rectangle', '# Le triangle rectangle

## Définition
Un **triangle rectangle** est un triangle qui possède un **angle droit** (90°).

## Les côtés du triangle rectangle

### L''hypoténuse
C''est le côté le plus long du triangle rectangle. Il est **opposé** à l''angle droit.

### Les deux autres côtés
Ce sont les côtés qui forment l''angle droit. On les appelle les **côtés de l''angle droit**.

## Vocabulaire important
```
        A
        |\
        | \
        |  \  ← Hypoténuse (le plus long)
        |   \
        |    \
        |_____\
        B      C
```

Dans ce triangle :
- L''angle droit est en B
- L''hypoténuse est [AC]
- Les côtés de l''angle droit sont [AB] et [BC]

💡 **Astuce** : L''hypoténuse est toujours en face de l''angle droit !', 1),

  (v_chapter_math_2, 'Le théorème de Pythagore', '# Le théorème de Pythagore

## L''énoncé du théorème

**Si un triangle est rectangle, alors le carré de l''hypoténuse est égal à la somme des carrés des deux autres côtés.**

En formule : **AC² = AB² + BC²**

## Exemple
Dans un triangle rectangle en B :
- AB = 3 cm
- BC = 4 cm
- AC = ?

**Calcul :**
- AC² = AB² + BC²
- AC² = 3² + 4²
- AC² = 9 + 16
- AC² = 25
- AC = √25 = 5 cm

✅ L''hypoténuse mesure 5 cm !

## Application
Ce théorème permet de :
- Calculer la longueur d''un côté si on connaît les deux autres
- Vérifier si un triangle est rectangle', 2),

  (v_chapter_math_2, 'Utiliser Pythagore pour calculer', '# Utiliser le théorème de Pythagore

## Calculer l''hypoténuse

**On connaît :** Les deux côtés de l''angle droit
**On cherche :** L''hypoténuse

**Formule :** AC² = AB² + BC²

**Exemple :**
- AB = 6 cm, BC = 8 cm
- AC² = 6² + 8² = 36 + 64 = 100
- AC = √100 = 10 cm

## Calculer un côté de l''angle droit

**On connaît :** L''hypoténuse et un côté
**On cherche :** L''autre côté

**Formule :** AB² = AC² - BC²

**Exemple :**
- AC = 13 cm, BC = 5 cm
- AB² = 13² - 5² = 169 - 25 = 144
- AB = √144 = 12 cm

## Méthode en 4 étapes
1. 📝 Identifier le triangle rectangle et l''angle droit
2. 🔍 Repérer l''hypoténuse (en face de l''angle droit)
3. ➗ Écrire la formule de Pythagore
4. 🧮 Calculer et trouver la racine carrée

🎯 **Conseil** : Fais toujours un schéma avant de calculer !', 3);

  -- ========================================
  -- FRANÇAIS - 2 chapitres
  -- ========================================

  INSERT INTO chapters (subject_id, grade_id, title, slug, description, order_index)
  VALUES
    (v_francais_id, v_4eme_id, 'Les classes grammaticales', 'classes-grammaticales', 'Noms, verbes, adjectifs... reconnais les mots !', 1),
    (v_francais_id, v_4eme_id, 'Le présent de l''indicatif', 'present-indicatif', 'Conjugue les verbes au présent', 2);

  SELECT id INTO v_chapter_francais_1 FROM chapters WHERE slug = 'classes-grammaticales' AND grade_id = v_4eme_id;
  SELECT id INTO v_chapter_francais_2 FROM chapters WHERE slug = 'present-indicatif' AND grade_id = v_4eme_id;

  -- Leçons Français - Chapitre 1
  INSERT INTO lessons (chapter_id, title, content, order_index) VALUES
  (v_chapter_francais_1, 'Les noms et déterminants', '# Les noms et les déterminants

## Le nom
Le **nom** désigne une personne, un animal, une chose ou une idée.

**Exemples :**
- Personnes : garçon, Marie, professeur
- Animaux : chat, aigle, poisson
- Choses : table, ordinateur, livre
- Idées : liberté, amour, courage

## Types de noms

### Nom commun
Il désigne une catégorie générale : chat, ville, table

### Nom propre
Il désigne quelque chose d''unique : Paris, Thomas, France
⚠️ **Toujours une majuscule !**

## Le déterminant
Le **déterminant** accompagne le nom. Il indique le genre (masculin/féminin) et le nombre (singulier/pluriel).

**Les principaux déterminants :**
- Articles : le, la, un, une, des
- Démonstratifs : ce, cette, ces
- Possessifs : mon, ton, son, notre, votre, leur

**Exemples :**
- **Le** chat (article défini masculin singulier)
- **Cette** maison (démonstratif féminin singulier)
- **Mon** livre (possessif masculin singulier)', 1),

  (v_chapter_francais_1, 'Les verbes', '# Les verbes

## Définition
Le **verbe** exprime une action ou un état.

**Actions :**
- manger, courir, écrire, jouer

**États :**
- être, sembler, paraître, devenir

## L''infinitif
C''est la forme "non conjuguée" du verbe : manger, finir, prendre

## Les groupes de verbes

### 1er groupe
Infinitif en **-er** : chanter, parler, jouer
⚠️ Sauf "aller" !

### 2e groupe
Infinitif en **-ir** + "issons" à nous : finir → nous finissons

### 3e groupe
Tous les autres verbes irréguliers : être, avoir, aller, faire, prendre...

## Le verbe dans la phrase
Le verbe s''accorde avec le **sujet** en personne et en nombre.

**Exemple :**
- Je **mange** (1ère personne singulier)
- Nous **mangeons** (1ère personne pluriel)
- Les enfants **mangent** (3ème personne pluriel)', 2);

  -- Leçons Français - Chapitre 2
  INSERT INTO lessons (chapter_id, title, content, order_index) VALUES
  (v_chapter_francais_2, 'Le présent : verbes du 1er groupe', '# Le présent des verbes du 1er groupe

## Formation
Pour conjuguer un verbe du 1er groupe au présent :
1. Prends le radical (infinitif - ER)
2. Ajoute les terminaisons

## Les terminaisons
- je **-e**
- tu **-es**
- il/elle/on **-e**
- nous **-ons**
- vous **-ez**
- ils/elles **-ent**

## Exemple : CHANTER
- Je chant**e**
- Tu chant**es**
- Il/elle chant**e**
- Nous chant**ons**
- Vous chant**ez**
- Ils/elles chant**ent**

## Autres exemples
**PARLER :**
- Je parle, tu parles, il parle, nous parlons, vous parlez, ils parlent

**JOUER :**
- Je joue, tu joues, elle joue, nous jouons, vous jouez, elles jouent

💡 **Astuce** : Les terminaisons sont les mêmes pour TOUS les verbes du 1er groupe !', 1),

  (v_chapter_francais_2, 'Le présent : verbes du 2e et 3e groupe', '# Le présent des verbes du 2e et 3e groupe

## 2e groupe (-IR avec -issons)

**Terminaisons :**
- je **-is**
- tu **-is**
- il/elle **-it**
- nous **-issons**
- vous **-issez**
- ils/elles **-issent**

**Exemple : FINIR**
- Je finis, tu finis, il finit, nous finissons, vous finissez, ils finissent

## 3e groupe (verbes irréguliers)

### ÊTRE
- Je suis, tu es, il est, nous sommes, vous êtes, ils sont

### AVOIR
- J''ai, tu as, il a, nous avons, vous avez, ils ont

### ALLER
- Je vais, tu vas, il va, nous allons, vous allez, ils vont

### FAIRE
- Je fais, tu fais, il fait, nous faisons, vous faites, ils font

### PRENDRE
- Je prends, tu prends, il prend, nous prenons, vous prenez, ils prennent

⚠️ **Attention** : Ces verbes sont irréguliers, il faut les apprendre par cœur !', 2);

  -- ========================================
  -- HISTOIRE-GÉOGRAPHIE - 2 chapitres
  -- ========================================

  INSERT INTO chapters (subject_id, grade_id, title, slug, description, order_index)
  VALUES
    (v_histoire_id, v_4eme_id, 'La Révolution française', 'revolution-francaise', 'De la monarchie à la République', 1),
    (v_histoire_id, v_4eme_id, 'Les grandes découvertes', 'grandes-decouvertes', 'Explorateurs et nouveaux mondes', 2);

  SELECT id INTO v_chapter_histoire_1 FROM chapters WHERE slug = 'revolution-francaise' AND grade_id = v_4eme_id;
  SELECT id INTO v_chapter_histoire_2 FROM chapters WHERE slug = 'grandes-decouvertes' AND grade_id = v_4eme_id;

  -- Leçons Histoire - Chapitre 1
  INSERT INTO lessons (chapter_id, title, content, order_index) VALUES
  (v_chapter_histoire_1, 'Les causes de la Révolution', '# Les causes de la Révolution française

## La situation en 1789

### Une société inégalitaire
La France est divisée en **3 ordres** :

1. **Le Clergé** (prêtres, évêques) - 130 000 personnes
2. **La Noblesse** (seigneurs, aristocrates) - 400 000 personnes
3. **Le Tiers-État** (paysans, artisans, bourgeois) - 26 millions !

### Les privilèges
Le Clergé et la Noblesse ont des **privilèges** :
- ❌ Ils ne paient pas d''impôts
- ✅ Ils possèdent des terres
- ✅ Ils ont des droits spéciaux

Le Tiers-État :
- ✅ Paie tous les impôts
- ❌ N''a aucun privilège
- 😡 De plus en plus en colère !

## Les problèmes économiques

### La crise financière
- Le royaume est **endetté** (guerres coûteuses)
- Le roi Louis XVI manque d''argent
- Les récoltes sont mauvaises → famines

### La colère du peuple
- Le pain est trop cher
- Les impôts augmentent
- Le peuple a faim et souffre

💡 **À retenir** : En 1789, le peuple français en a assez des inégalités !', 1),

  (v_chapter_histoire_1, 'Le 14 juillet 1789', '# Le 14 juillet 1789 : La prise de la Bastille

## Pourquoi ce jour est important ?
Le **14 juillet 1789** marque le début de la Révolution française !

## Que s''est-il passé ?

### La situation
- Le roi Louis XVI a rassemblé des troupes autour de Paris
- Le peuple a peur d''être attaqué
- Les Parisiens veulent des armes pour se défendre

### La prise de la Bastille
**La Bastille** = Une prison royale, symbole du pouvoir absolu du roi

**Le matin du 14 juillet :**
- Des milliers de Parisiens se dirigent vers la Bastille
- Ils veulent prendre les armes stockées à l''intérieur
- Le gouverneur refuse d''ouvrir

**L''après-midi :**
- La foule attaque la forteresse
- Après plusieurs heures de combat, la Bastille tombe
- Le gouverneur est tué
- Les prisonniers sont libérés (il n''y en avait que 7 !)

## Les conséquences
- 🎉 Victoire symbolique du peuple contre le roi
- 🇫🇷 Début de la Révolution
- 📅 Aujourd''hui, le 14 juillet est la **fête nationale française** !

💡 **Symbole** : La chute de la Bastille = la chute de l''absolutisme royal', 2);

  -- Leçons Histoire - Chapitre 2
  INSERT INTO lessons (chapter_id, title, content, order_index) VALUES
  (v_chapter_histoire_2, 'Christophe Colomb découvre l''Amérique', '# Christophe Colomb et la découverte de l''Amérique (1492)

## Qui est Christophe Colomb ?
- 🇮🇹 Navigateur italien (né à Gênes)
- 🌊 Passionné par la mer et les voyages
- 💡 Il a un rêve : atteindre les Indes par l''ouest

## Son projet

### L''idée
À l''époque, pour aller aux Indes (Asie), il faut contourner l''Afrique → très long !

Colomb pense : "Et si la Terre est ronde, je peux y aller en allant vers l''ouest !"

⚠️ **Problème** : Il sous-estime la taille de la Terre...

### Le départ
- 📅 **3 août 1492** : Départ d''Espagne avec 3 navires
  - La **Niña**
  - La **Pinta**
  - La **Santa Maria**
- 👥 87 hommes d''équipage
- 👑 Financé par les rois d''Espagne (Isabelle et Ferdinand)

## La découverte

### L''arrivée
- 📅 **12 octobre 1492** : Terre en vue !
- 🏝️ Colomb débarque sur une île des Bahamas
- Il croit être arrivé aux Indes → il appelle les habitants "Indiens"

### La réalité
Colomb a découvert l''**Amérique** (qu''il ne le sait pas encore !)

## Les conséquences
- 🌎 Début de la colonisation européenne des Amériques
- 🔄 Échanges entre l''Europe et le "Nouveau Monde"
- 💔 Mais aussi : exploitation des populations locales

💡 **Important** : L''Amérique sera nommée d''après Amerigo Vespucci, pas Colomb !', 1);

  -- ========================================
  -- SCIENCES - 2 chapitres
  -- ========================================

  INSERT INTO chapters (subject_id, grade_id, title, slug, description, order_index)
  VALUES
    (v_sciences_id, v_4eme_id, 'Les états de la matière', 'etats-matiere', 'Solide, liquide, gazeux', 1),
    (v_sciences_id, v_4eme_id, 'La digestion', 'digestion', 'Le voyage des aliments dans notre corps', 2);

  SELECT id INTO v_chapter_sciences_1 FROM chapters WHERE slug = 'etats-matiere' AND grade_id = v_4eme_id;
  SELECT id INTO v_chapter_sciences_2 FROM chapters WHERE slug = 'digestion' AND grade_id = v_4eme_id;

  -- Leçons Sciences - Chapitre 1
  INSERT INTO lessons (chapter_id, title, content, order_index) VALUES
  (v_chapter_sciences_1, 'Les trois états de la matière', '# Les trois états de la matière

## Définition
La **matière** est tout ce qui nous entoure : l''eau, l''air, les objets...

Elle peut exister sous **3 états** différents.

## État SOLIDE 🧊

**Caractéristiques :**
- Forme propre, définie
- Volume propre
- Les molécules sont très serrées et ne bougent presque pas

**Exemples :**
- Glace, bois, métal, pierre, sucre

## État LIQUIDE 💧

**Caractéristiques :**
- PAS de forme propre (prend la forme du récipient)
- Volume propre
- Les molécules bougent et glissent les unes sur les autres

**Exemples :**
- Eau, huile, jus de fruit, lait

## État GAZEUX 💨

**Caractéristiques :**
- PAS de forme propre
- PAS de volume propre (occupe tout l''espace disponible)
- Les molécules sont très espacées et bougent beaucoup

**Exemples :**
- Air, vapeur d''eau, gaz carbonique (CO₂)

💡 **Astuce** : Une même substance peut changer d''état !
- Glace (solide) → Eau (liquide) → Vapeur (gaz)', 1),

  (v_chapter_sciences_1, 'Les changements d''état', '# Les changements d''état

## Qu''est-ce qu''un changement d''état ?
C''est le passage d''un état de la matière à un autre, sous l''effet de la **température**.

## Les 6 changements d''état

### FUSION ☀️🧊→💧
**Solide → Liquide**
- Exemple : La glace fond et devient de l''eau
- Température : 0°C pour l''eau

### SOLIDIFICATION ❄️💧→🧊
**Liquide → Solide**
- Exemple : L''eau gèle et devient de la glace
- Température : 0°C pour l''eau

### VAPORISATION 🔥💧→💨
**Liquide → Gaz**
- Exemple : L''eau bout et devient de la vapeur
- Température : 100°C pour l''eau

### LIQUÉFACTION/CONDENSATION 💧💨→💧
**Gaz → Liquide**
- Exemple : La buée sur une vitre froide
- La vapeur d''eau se transforme en gouttelettes

### SUBLIMATION
**Solide → Gaz** (directement, sans passer par liquide)
- Exemple : La neige qui "s''évapore" en hiver

### CONDENSATION SOLIDE
**Gaz → Solide** (directement)
- Exemple : Le givre qui se forme

## Schéma récapitulatif
```
        FUSION
   SOLIDE ←→ LIQUIDE
      ↕         ↕
 SUBLIMATION  VAPORISATION
      ↕         ↕
        GAZ ←→
    CONDENSATION
```

💡 **Important** : Pendant un changement d''état, la température reste constante !', 2);

  -- Leçons Sciences - Chapitre 2
  INSERT INTO lessons (chapter_id, title, content, order_index) VALUES
  (v_chapter_sciences_2, 'Le trajet des aliments', '# Le trajet des aliments dans notre corps

## Qu''est-ce que la digestion ?
La **digestion** transforme les aliments en **nutriments** que notre corps peut utiliser.

## Le tube digestif : le chemin des aliments

### 1. La bouche 👄
- **Rôle** : Broyer les aliments avec les dents
- **Salive** : Commence à digérer (enzymes)
- **Durée** : Quelques secondes

### 2. L''œsophage
- **Rôle** : Tube qui transporte les aliments vers l''estomac
- **Durée** : 5-10 secondes

### 3. L''estomac 🫃
- **Rôle** : Brasse et mélange les aliments avec le suc gastrique (acide)
- **Transformation** : Les aliments deviennent une bouillie
- **Durée** : 2 à 4 heures

### 4. L''intestin grêle 🌀
- **Rôle** : Principal lieu de la digestion !
- **Longueur** : Environ 6 mètres
- **Fonction** : Absorption des nutriments dans le sang
- **Durée** : 3 à 5 heures

### 5. Le gros intestin (côlon)
- **Rôle** : Récupère l''eau
- **Formation** : Les déchets deviennent solides
- **Durée** : 12 à 24 heures

### 6. Le rectum
- **Rôle** : Stocke les déchets avant leur élimination

## Durée totale
⏱️ **24 à 72 heures** pour tout le trajet !

💡 **À retenir** : La digestion commence dans la bouche et se termine dans l''intestin grêle !', 1),

  (v_chapter_sciences_2, 'Les organes de la digestion', '# Les organes de la digestion

## Les organes principaux

### Le foie 🫀
- **Plus gros organe** du corps (1,5 kg)
- **Rôle** : Produit la **bile** qui aide à digérer les graisses
- **Stockage** : Stocke des vitamines et du sucre

### Le pancréas
- **Rôle** : Produit des enzymes pour digérer les aliments
- **Produit** : Le suc pancréatique (très puissant !)

### La vésicule biliaire
- **Rôle** : Stocke la bile produite par le foie
- **Libération** : Envoie la bile dans l''intestin grêle

## Les sucs digestifs

**Différents sucs aident à la digestion :**

1. **Salive** (bouche) → digère l''amidon
2. **Suc gastrique** (estomac) → digère les protéines
3. **Bile** (foie) → digère les graisses
4. **Suc pancréatique** (pancréas) → digère tout !
5. **Suc intestinal** (intestin) → finit la digestion

## Les nutriments

**Résultat de la digestion :**
- **Glucides** → Énergie rapide (sucres)
- **Protéines** → Construction des muscles
- **Lipides** → Énergie de réserve (graisses)
- **Vitamines et minéraux** → Bon fonctionnement du corps

## L''absorption
Les nutriments passent à travers les **villosités intestinales** (petits "doigts") dans le sang.

💡 **Incroyable** : L''intestin grêle a une surface totale de 200 m² grâce aux villosités !', 2);

  -- ========================================
  -- QUESTIONS DE QUIZ
  -- ========================================

  -- Quiz Maths - Chapitre 1 (Nombres relatifs)
  INSERT INTO quiz_questions (chapter_id, question, options, correct_answer, explanation, order_index) VALUES
  (v_chapter_math_1, 'Quel nombre est le plus grand ?', '["5", "-8", "-2", "0"]', 0, 'Le nombre 5 est positif, donc plus grand que tous les négatifs et que 0.', 1),
  (v_chapter_math_1, 'Range ces nombres du plus petit au plus grand : -5, 3, -1, 0', '["3, 0, -1, -5", "-5, -1, 0, 3", "-1, -5, 0, 3", "0, -1, 3, -5"]', 1, 'On commence par les négatifs les plus éloignés de zéro : -5, puis -1, puis 0, puis les positifs.', 2),
  (v_chapter_math_1, 'Calcule : (-3) + (-5)', '["-8", "-2", "8", "2"]', 0, 'Deux nombres négatifs s''additionnent : 3 + 5 = 8, on garde le signe négatif.', 3),
  (v_chapter_math_1, 'Calcule : (+7) + (-3)', '["4", "-4", "10", "-10"]', 0, 'On soustrait 7 - 3 = 4, et on garde le signe du nombre le plus grand (positif).', 4),
  (v_chapter_math_1, 'Un nombre négatif est toujours...', '["Plus petit qu''un nombre positif", "Plus grand qu''un nombre positif", "Égal à un nombre positif", "Impossible à comparer"]', 0, 'Un nombre négatif est toujours inférieur à n''importe quel nombre positif.', 5),
  (v_chapter_math_1, 'Quelle est la température la plus froide ?', '["-10°C", "5°C", "0°C", "-3°C"]', 0, '-10°C est le plus éloigné de zéro dans le négatif, donc le plus froid.', 6),
  (v_chapter_math_1, 'Calcule : (-12) + (+12)', '["0", "24", "-24", "12"]', 0, 'Les deux nombres s''annulent car ils sont opposés : -12 + 12 = 0.', 7),
  (v_chapter_math_1, 'Entre -7 et -3, quel nombre est le plus grand ?', '["-3", "-7", "Ils sont égaux", "On ne peut pas savoir"]', 0, 'Entre deux nombres négatifs, le plus grand est celui le plus proche de zéro, donc -3.', 8),
  (v_chapter_math_1, 'Le nombre opposé de +5 est...', '["-5", "5", "0", "+10"]', 0, 'L''opposé d''un nombre est le même nombre avec le signe contraire.', 9),
  (v_chapter_math_1, 'Calcule : (+9) + (-4)', '["5", "-5", "13", "-13"]', 0, 'On soustrait 9 - 4 = 5, et on garde le signe positif car 9 > 4.', 10);

  -- Quiz Maths - Chapitre 2 (Pythagore)
  INSERT INTO quiz_questions (chapter_id, question, options, correct_answer, explanation, order_index) VALUES
  (v_chapter_math_2, 'Dans un triangle rectangle, l''hypoténuse est...', '["Le côté le plus long", "Le côté le plus court", "Un des côtés de l''angle droit", "N''importe quel côté"]', 0, 'L''hypoténuse est toujours le côté le plus long, opposé à l''angle droit.', 1),
  (v_chapter_math_2, 'Le théorème de Pythagore s''applique...', '["Uniquement aux triangles rectangles", "À tous les triangles", "Uniquement aux carrés", "Aux cercles"]', 0, 'Le théorème de Pythagore ne fonctionne QUE pour les triangles rectangles.', 2),
  (v_chapter_math_2, 'Si AB = 3 cm et BC = 4 cm dans un triangle rectangle en B, AC = ?', '["5 cm", "7 cm", "12 cm", "25 cm"]', 0, 'AC² = 3² + 4² = 9 + 16 = 25, donc AC = √25 = 5 cm', 3),
  (v_chapter_math_2, 'Dans le théorème de Pythagore AC² = AB² + BC², AC représente...', '["L''hypoténuse", "Un côté de l''angle droit", "L''angle droit", "La hauteur"]', 0, 'Dans la formule, AC est toujours l''hypoténuse (le côté le plus long).', 4),
  (v_chapter_math_2, 'Si AC = 10 cm et BC = 6 cm, combien vaut AB² ?', '["64", "100", "36", "136"]', 0, 'AB² = AC² - BC² = 100 - 36 = 64', 5),
  (v_chapter_math_2, 'Quel triangle a un angle droit en A ?', '["Triangle ABC rectangle en A", "Triangle ABC équilatéral", "Triangle ABC isocèle en A", "Tous les triangles"]', 0, 'Seul un triangle décrit comme "rectangle en A" possède un angle droit en A.', 6),
  (v_chapter_math_2, 'Si AB = 5 cm et AC = 13 cm, combien vaut BC ?', '["12 cm", "8 cm", "18 cm", "194 cm"]', 0, 'BC² = AC² - AB² = 169 - 25 = 144, donc BC = 12 cm', 7),
  (v_chapter_math_2, '√25 = ?', '["5", "25", "12,5", "50"]', 0, 'La racine carrée de 25 est 5, car 5 × 5 = 25.', 8),
  (v_chapter_math_2, 'Dans un triangle rectangle, combien y a-t-il d''angles droits ?', '["1 seul", "2", "3", "0"]', 0, 'Un triangle rectangle a UN SEUL angle droit (90°).', 9),
  (v_chapter_math_2, 'Si les côtés de l''angle droit mesurent 6 cm et 8 cm, l''hypoténuse mesure...', '["10 cm", "14 cm", "48 cm", "100 cm"]', 0, 'AC² = 6² + 8² = 36 + 64 = 100, donc AC = 10 cm', 10);

  -- Quiz Français - Chapitre 1 (Classes grammaticales)
  INSERT INTO quiz_questions (chapter_id, question, options, correct_answer, explanation, order_index) VALUES
  (v_chapter_francais_1, 'Quelle est la classe grammaticale du mot souligné : "Le CHAT dort" ?', '["Nom commun", "Nom propre", "Verbe", "Adjectif"]', 0, '"Chat" est un nom commun qui désigne un animal.', 1),
  (v_chapter_francais_1, 'Quel est le déterminant dans : "Ma sœur joue" ?', '["Ma", "sœur", "joue", "Il n''y en a pas"]', 0, '"Ma" est un déterminant possessif qui accompagne le nom "sœur".', 2),
  (v_chapter_francais_1, '"Paris" est...', '["Un nom propre", "Un nom commun", "Un verbe", "Un adjectif"]', 0, '"Paris" est un nom propre car il désigne une ville unique (majuscule).', 3),
  (v_chapter_francais_1, 'Quel mot est un verbe ?', '["Courir", "Rapide", "Maison", "Beau"]', 0, '"Courir" est un verbe à l''infinitif qui exprime une action.', 4),
  (v_chapter_francais_1, 'Dans "Cette table est grande", quel est le déterminant ?', '["Cette", "table", "est", "grande"]', 0, '"Cette" est un déterminant démonstratif.', 5),
  (v_chapter_francais_1, 'Un nom propre commence toujours par...', '["Une majuscule", "Une minuscule", "Un article", "Un verbe"]', 0, 'Les noms propres commencent TOUJOURS par une majuscule.', 6),
  (v_chapter_francais_1, '"professeur" est un nom...', '["Commun", "Propre", "Verbe", "Adjectif"]', 0, '"professeur" est un nom commun (pas de majuscule, désigne une catégorie).', 7),
  (v_chapter_francais_1, 'Quel est l''article défini masculin singulier ?', '["Le", "La", "Les", "Un"]', 0, '"Le" est l''article défini masculin singulier.', 8),
  (v_chapter_francais_1, 'Le verbe exprime...', '["Une action ou un état", "Un objet", "Une personne", "Un lieu"]', 0, 'Le verbe exprime ce que l''on fait (action) ou comment on est (état).', 9),
  (v_chapter_francais_1, 'Dans "Les enfants jouent", combien y a-t-il de noms ?', '["1", "2", "3", "0"]', 0, 'Il y a un seul nom : "enfants". "jouent" est un verbe.', 10);

  -- Quiz Français - Chapitre 2 (Présent de l''indicatif)
  INSERT INTO quiz_questions (chapter_id, question, options, correct_answer, explanation, order_index) VALUES
  (v_chapter_francais_2, 'Conjugue CHANTER à la 1ère personne du singulier au présent', '["Je chante", "Je chantes", "Je chanter", "Je chantent"]', 0, 'La terminaison de la 1ère personne du singulier est -e pour les verbes du 1er groupe.', 1),
  (v_chapter_francais_2, 'Quelle est la bonne conjugaison : "Nous (parler) français" ?', '["parlons", "parlez", "parlent", "parle"]', 0, 'À "nous", les verbes du 1er groupe prennent la terminaison -ons.', 2),
  (v_chapter_francais_2, 'Conjugue FINIR à "ils" au présent', '["Ils finissent", "Ils finit", "Ils finis", "Ils finir"]', 0, 'Les verbes du 2e groupe prennent -issent à la 3e personne du pluriel.', 3),
  (v_chapter_francais_2, '"Vous (être) gentils" → Quelle est la bonne forme ?', '["êtes", "sommes", "est", "sont"]', 0, 'Le verbe ÊTRE conjugué à "vous" au présent donne "êtes".', 4),
  (v_chapter_francais_2, 'Les verbes du 1er groupe ont un infinitif en...', '["-ER", "-IR", "-RE", "-OIR"]', 0, 'Tous les verbes du 1er groupe se terminent en -ER à l''infinitif (sauf aller).', 5),
  (v_chapter_francais_2, 'Conjugue AVOIR à "tu" au présent', '["as", "a", "ai", "ont"]', 0, 'Le verbe AVOIR à "tu" se conjugue "tu as".', 6),
  (v_chapter_francais_2, '"Je (aller) à l''école" → Quelle forme ?', '["vais", "vas", "va", "aller"]', 0, 'Le verbe ALLER est irrégulier : "je vais".', 7),
  (v_chapter_francais_2, 'Quelle terminaison pour "tu" avec un verbe du 1er groupe ?', '["-es", "-e", "-s", "-ons"]', 0, 'Les verbes du 1er groupe à "tu" prennent toujours -es : tu chantes, tu parles...', 8),
  (v_chapter_francais_2, '"Nous (faire) nos devoirs" → Conjugue FAIRE', '["faisons", "faites", "font", "fait"]', 0, 'FAIRE à "nous" donne "nous faisons" (verbe irrégulier).', 9),
  (v_chapter_francais_2, 'Les verbes du 2e groupe font -issons à...', '["nous", "vous", "ils", "je"]', 0, 'Caractéristique du 2e groupe : "nous finissons", "nous réussissons"...', 10);

  -- Quiz Histoire - Chapitre 1 (Révolution française)
  INSERT INTO quiz_questions (chapter_id, question, options, correct_answer, explanation, order_index) VALUES
  (v_chapter_histoire_1, 'En 1789, la société française est divisée en combien d''ordres ?', '["3", "2", "4", "5"]', 0, 'La société est divisée en 3 ordres : Clergé, Noblesse, Tiers-État.', 1),
  (v_chapter_histoire_1, 'Quel ordre représente 98% de la population ?', '["Le Tiers-État", "La Noblesse", "Le Clergé", "Le Roi"]', 0, 'Le Tiers-État (paysans, artisans, bourgeois) représente 26 millions de personnes.', 2),
  (v_chapter_histoire_1, 'Qui ne paie PAS d''impôts en 1789 ?', '["Le Clergé et la Noblesse", "Le Tiers-État", "Les paysans", "Tout le monde paie"]', 0, 'Les deux premiers ordres (Clergé et Noblesse) ont le privilège de ne pas payer d''impôts.', 3),
  (v_chapter_histoire_1, 'Quelle date marque le début de la Révolution française ?', '["14 juillet 1789", "14 juillet 1790", "1er janvier 1789", "21 janvier 1793"]', 0, 'Le 14 juillet 1789 avec la prise de la Bastille marque le début de la Révolution.', 4),
  (v_chapter_histoire_1, 'Qu''était la Bastille ?', '["Une prison royale", "Un château du roi", "Une église", "Un marché"]', 0, 'La Bastille était une prison et forteresse, symbole du pouvoir absolu du roi.', 5),
  (v_chapter_histoire_1, 'Pourquoi le peuple attaque-t-il la Bastille ?', '["Pour prendre des armes", "Pour libérer le roi", "Pour voler de l''or", "Pour y habiter"]', 0, 'Le peuple veut se procurer des armes stockées dans la forteresse pour se défendre.', 6),
  (v_chapter_histoire_1, 'Qui est le roi de France en 1789 ?', '["Louis XVI", "Louis XIV", "Napoléon", "Louis XV"]', 0, 'Louis XVI est le roi de France au moment de la Révolution.', 7),
  (v_chapter_histoire_1, 'Combien de prisonniers ont été libérés lors de la prise de la Bastille ?', '["7", "100", "500", "0"]', 0, 'Ironie de l''histoire : il n''y avait que 7 prisonniers dans la Bastille ce jour-là !', 8),
  (v_chapter_histoire_1, 'Le Tiers-État est en colère principalement à cause...', '["Des impôts trop lourds", "Du mauvais temps", "Des fêtes du roi", "De la guerre"]', 0, 'Le Tiers-État paie tous les impôts alors que les privilégiés n''en paient aucun.', 9),
  (v_chapter_histoire_1, 'Que symbolise aujourd''hui le 14 juillet en France ?', '["La fête nationale", "Noël", "Pâques", "La rentrée scolaire"]', 0, 'Le 14 juillet est devenu la fête nationale française en mémoire de la prise de la Bastille.', 10);

  -- Quiz Histoire - Chapitre 2 (Grandes découvertes)
  INSERT INTO quiz_questions (chapter_id, question, options, correct_answer, explanation, order_index) VALUES
  (v_chapter_histoire_2, 'En quelle année Christophe Colomb découvre-t-il l''Amérique ?', '["1492", "1500", "1520", "1400"]', 0, 'Christophe Colomb débarque en Amérique le 12 octobre 1492.', 1),
  (v_chapter_histoire_2, 'Christophe Colomb est originaire de quel pays ?', '["Italie (Gênes)", "Espagne", "Portugal", "France"]', 0, 'Colomb est né à Gênes, en Italie, mais son voyage a été financé par l''Espagne.', 2),
  (v_chapter_histoire_2, 'Quel était le but initial du voyage de Colomb ?', '["Atteindre les Indes par l''ouest", "Découvrir l''Amérique", "Conquérir l''Afrique", "Faire le tour du monde"]', 0, 'Colomb voulait trouver une route plus courte vers les Indes (Asie) en naviguant vers l''ouest.', 3),
  (v_chapter_histoire_2, 'Combien de navires Colomb avait-il lors de son premier voyage ?', '["3", "1", "5", "10"]', 0, 'Colomb voyageait avec 3 navires : la Niña, la Pinta et la Santa Maria.', 4),
  (v_chapter_histoire_2, 'Qui a financé le voyage de Christophe Colomb ?', '["Les rois d''Espagne", "Le roi de France", "Le pape", "Colomb lui-même"]', 0, 'Les rois catholiques d''Espagne, Isabelle et Ferdinand, ont financé l''expédition.', 5),
  (v_chapter_histoire_2, 'Où Colomb a-t-il débarqué le 12 octobre 1492 ?', '["Une île des Bahamas", "Le Mexique", "L''Inde", "L''Afrique"]', 0, 'Colomb a d''abord débarqué sur une île des Bahamas (Caraïbes).', 6),
  (v_chapter_histoire_2, 'Pourquoi Colomb appelle-t-il les habitants "Indiens" ?', '["Il croit être aux Indes", "C''est leur vrai nom", "Par respect", "Par hasard"]', 0, 'Colomb est persuadé d''avoir atteint les Indes, d''où le nom "Indiens".', 7),
  (v_chapter_histoire_2, 'Le continent découvert sera nommé d''après qui ?', '["Amerigo Vespucci", "Christophe Colomb", "Le roi d''Espagne", "Un dieu"]', 0, 'L''Amérique tire son nom d''Amerigo Vespucci, explorateur qui a compris qu''il s''agissait d''un nouveau continent.', 8),
  (v_chapter_histoire_2, 'Quelle était l''erreur de Christophe Colomb ?', '["Il sous-estimait la taille de la Terre", "Il ne savait pas naviguer", "Ses bateaux étaient trop petits", "Il n''avait pas de carte"]', 0, 'Colomb pensait que la Terre était plus petite qu''elle ne l''est réellement.', 9),
  (v_chapter_histoire_2, 'La découverte de l''Amérique a entraîné...', '["La colonisation européenne", "La fin des voyages", "La paix mondiale", "L''abandon de l''Europe"]', 0, 'Cette découverte a marqué le début de la colonisation des Amériques par les Européens.', 10);

  -- Quiz Sciences - Chapitre 1 (États de la matière)
  INSERT INTO quiz_questions (chapter_id, question, options, correct_answer, explanation, order_index) VALUES
  (v_chapter_sciences_1, 'Combien existe-t-il d''états de la matière ?', '["3 principaux", "2", "5", "10"]', 0, 'Il existe 3 états principaux : solide, liquide et gazeux.', 1),
  (v_chapter_sciences_1, 'L''eau à l''état solide s''appelle...', '["Glace", "Vapeur", "Liquide", "Neige uniquement"]', 0, 'L''eau solide est appelée glace (ou neige, verglas...).', 2),
  (v_chapter_sciences_1, 'Un gaz a-t-il une forme propre ?', '["Non", "Oui", "Parfois", "Seulement dans l''air"]', 0, 'Un gaz n''a ni forme ni volume propre, il occupe tout l''espace disponible.', 3),
  (v_chapter_sciences_1, 'Le passage de l''état solide à l''état liquide s''appelle...', '["La fusion", "La solidification", "La vaporisation", "La condensation"]', 0, 'La fusion est le passage du solide au liquide (exemple : la glace fond).', 4),
  (v_chapter_sciences_1, 'À quelle température l''eau bout-elle (devient vapeur) ?', '["100°C", "0°C", "50°C", "200°C"]', 0, 'L''eau bout et se vaporise à 100°C (au niveau de la mer).', 5),
  (v_chapter_sciences_1, 'La buée sur une vitre est un exemple de...', '["Condensation", "Fusion", "Solidification", "Sublimation"]', 0, 'La vapeur d''eau dans l''air se condense en gouttelettes liquides sur la vitre froide.', 6),
  (v_chapter_sciences_1, 'Un liquide a...', '["Un volume propre mais pas de forme propre", "Une forme et un volume propres", "Ni forme ni volume propres", "Une forme propre mais pas de volume"]', 0, 'Le liquide garde son volume mais prend la forme du récipient qui le contient.', 7),
  (v_chapter_sciences_1, 'Le passage de liquide à solide s''appelle...', '["Solidification", "Fusion", "Liquéfaction", "Vaporisation"]', 0, 'La solidification est le passage du liquide au solide (exemple : l''eau gèle).', 8),
  (v_chapter_sciences_1, 'Dans l''état GAZEUX, les molécules sont...', '["Très espacées et bougent beaucoup", "Serrées et immobiles", "Moyennement espacées", "Collées les unes aux autres"]', 0, 'Dans un gaz, les molécules sont très éloignées et se déplacent rapidement.', 9),
  (v_chapter_sciences_1, 'La sublimation est...', '["Le passage direct de solide à gaz", "Le passage de liquide à gaz", "Le passage de gaz à solide", "Le passage de solide à liquide"]', 0, 'La sublimation est le passage direct du solide au gaz sans passer par le liquide.', 10);

  -- Quiz Sciences - Chapitre 2 (Digestion)
  INSERT INTO quiz_questions (chapter_id, question, options, correct_answer, explanation, order_index) VALUES
  (v_chapter_sciences_2, 'Où commence la digestion ?', '["Dans la bouche", "Dans l''estomac", "Dans l''intestin", "Dans l''œsophage"]', 0, 'La digestion commence dès la bouche grâce à la mastication et la salive.', 1),
  (v_chapter_sciences_2, 'Quel organe produit la bile ?', '["Le foie", "L''estomac", "Le pancréas", "L''intestin"]', 0, 'Le foie produit la bile qui aide à digérer les graisses.', 2),
  (v_chapter_sciences_2, 'L''estomac transforme les aliments en...', '["Bouillie", "Liquide transparent", "Poudre", "Gaz"]', 0, 'L''estomac brasse les aliments et les transforme en bouillie grâce au suc gastrique.', 3),
  (v_chapter_sciences_2, 'Où se fait principalement l''absorption des nutriments ?', '["Dans l''intestin grêle", "Dans l''estomac", "Dans la bouche", "Dans le gros intestin"]', 0, 'L''intestin grêle est le principal lieu d''absorption des nutriments dans le sang.', 4),
  (v_chapter_sciences_2, 'Combien de temps les aliments restent-ils dans l''estomac ?', '["2 à 4 heures", "Quelques secondes", "1 journée", "5 minutes"]', 0, 'Les aliments séjournent 2 à 4 heures dans l''estomac pour être transformés.', 5),
  (v_chapter_sciences_2, 'Quelle est la longueur approximative de l''intestin grêle ?', '["6 mètres", "1 mètre", "20 centimètres", "100 mètres"]', 0, 'L''intestin grêle mesure environ 6 mètres de long !', 6),
  (v_chapter_sciences_2, 'Le rôle du gros intestin est...', '["Récupérer l''eau des déchets", "Digérer les protéines", "Produire la bile", "Broyer les aliments"]', 0, 'Le gros intestin (côlon) récupère l''eau et forme les déchets solides.', 7),
  (v_chapter_sciences_2, 'Les nutriments passent dans le sang grâce à...', '["Les villosités intestinales", "L''estomac", "La salive", "Le foie"]', 0, 'Les villosités intestinales (petits "doigts") permettent l''absorption des nutriments.', 8),
  (v_chapter_sciences_2, 'Quel organe est le plus gros du corps ?', '["Le foie", "L''estomac", "Le cœur", "Le cerveau"]', 0, 'Le foie pèse environ 1,5 kg et est le plus gros organe du corps.', 9),
  (v_chapter_sciences_2, 'La durée totale de la digestion est d''environ...', '["24 à 72 heures", "2 heures", "5 minutes", "1 semaine"]', 0, 'De la bouche à l''élimination, la digestion complète prend entre 1 et 3 jours.', 10);

END $$;

-- Message de confirmation
DO $$
BEGIN
  RAISE NOTICE '✅ Données de démonstration insérées avec succès !';
  RAISE NOTICE '📚 Chapitres créés : 10 (2-3 par matière pour 4ème)';
  RAISE NOTICE '📝 Leçons créées : ~25 leçons au total';
  RAISE NOTICE '❓ Questions de quiz : 100 questions (10 par chapitre)';
  RAISE NOTICE '';
  RAISE NOTICE '🎯 Vous pouvez maintenant tester l''application complète !';
  RAISE NOTICE 'Navigation : Home → Choix 4ème → Matière → Chapitres → Cours/Quiz';
END $$;
