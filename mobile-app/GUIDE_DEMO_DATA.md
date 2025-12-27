# 📚 Guide des Données de Démonstration

## 🎯 Objectif

Ce fichier contient **du contenu de test** pour vous permettre de tester immédiatement toutes les fonctionnalités de l'application sans attendre le contenu officiel.

---

## 📊 Contenu créé

### Vue d'ensemble

- ✅ **10 chapitres** (2-3 par matière pour la 4ème uniquement)
- ✅ **~25 leçons** au total (2-3 leçons par chapitre)
- ✅ **100 questions de quiz** (10 questions par chapitre)

### Détail par matière

#### 📐 Mathématiques (3 chapitres)

1. **Les nombres relatifs**
   - 3 leçons : Définition, Comparaison, Addition
   - 10 questions de quiz

2. **Le théorème de Pythagore**
   - 3 leçons : Triangle rectangle, Le théorème, Calculs pratiques
   - 10 questions de quiz

3. **Les fractions**
   - Chapitre créé (contenu peut être ajouté plus tard)

#### 📚 Français (2 chapitres)

1. **Les classes grammaticales**
   - 2 leçons : Noms et déterminants, Les verbes
   - 10 questions de quiz

2. **Le présent de l'indicatif**
   - 2 leçons : 1er groupe, 2e et 3e groupes
   - 10 questions de quiz

#### 🌍 Histoire-Géographie (2 chapitres)

1. **La Révolution française**
   - 2 leçons : Les causes, Le 14 juillet 1789
   - 10 questions de quiz

2. **Les grandes découvertes**
   - 1 leçon : Christophe Colomb et l'Amérique (1492)
   - 10 questions de quiz

#### 🔬 Sciences (2 chapitres)

1. **Les états de la matière**
   - 2 leçons : Les 3 états, Les changements d'état
   - 10 questions de quiz

2. **La digestion**
   - 2 leçons : Le trajet des aliments, Les organes digestifs
   - 10 questions de quiz

---

## 🚀 Comment insérer ces données

### Étape 1 : Ouvrir Supabase

1. Allez sur [https://supabase.com](https://supabase.com)
2. Connectez-vous
3. Ouvrez votre projet **college-revisions**

### Étape 2 : Ouvrir le SQL Editor

1. Dans le menu de gauche, cliquez sur **SQL Editor**
2. Cliquez sur **New query**

### Étape 3 : Copier-coller le script

1. Ouvrez le fichier `DEMO_DATA.sql`
2. Copiez TOUT le contenu
3. Collez-le dans l'éditeur SQL de Supabase

### Étape 4 : Exécuter le script

1. Cliquez sur **Run** (ou appuyez sur Ctrl+Entrée / Cmd+Entrée)
2. Attendez quelques secondes
3. ✅ Vous devriez voir un message de succès !

---

## ✅ Vérification

### Dans Supabase Table Editor

Allez dans **Table Editor** et vérifiez :

#### Table `chapters`
- 10 lignes (chapitres)
- Tous pour le niveau "4ème"
- Répartis dans les 4 matières

#### Table `lessons`
- ~25 lignes (leçons)
- Chaque leçon a du contenu au format Markdown

#### Table `quiz_questions`
- 100 lignes (questions)
- Chaque question a :
  - 4 options de réponse (format JSON)
  - La bonne réponse (0, 1, 2 ou 3)
  - Une explication

---

## 🧪 Tester l'application

### 1. Lancer l'application

```bash
cd /Users/admin/Downloads/essai-main/mobile-app
npm run web
```

### 2. Parcours de test complet

#### Étape 1 : Connexion
- Connectez-vous avec votre compte (email ou Google)

#### Étape 2 : Page d'accueil
- Vérifiez que vos stats s'affichent (0 étoiles au début)
- Cliquez sur **"Commencer à réviser"**

#### Étape 3 : Choix du niveau
- Sélectionnez **4ème** (c'est le seul avec du contenu pour l'instant)

#### Étape 4 : Choix de la matière
- Vous voyez les 4 matières avec leurs couleurs
- Choisissez par exemple **Mathématiques** 📐

#### Étape 5 : Liste des chapitres
- Vous devriez voir 3 chapitres :
  - Les nombres relatifs (0 ⭐)
  - Le théorème de Pythagore (0 ⭐)
  - Les fractions (0 ⭐)

#### Étape 6 : Lire un cours
- Cliquez sur **"Les nombres relatifs"**
- Cliquez sur **"📖 Commencer le cours"**
- Vous devriez voir les leçons s'afficher
- Lisez le contenu
- Cliquez sur **"Cours suivant"** ou **"J'ai terminé ce cours"**

#### Étape 7 : Faire le quiz
- Une fois tous les cours terminés, cliquez sur **"🎯 Faire le quiz"**
- Répondez aux 10 questions
- Validez vos réponses

#### Étape 8 : Voir les résultats
- Vous voyez votre score (en %)
- Vous voyez les étoiles gagnées :
  - 1 ⭐ pour avoir terminé les cours
  - 0-3 ⭐ supplémentaires selon votre score au quiz
- **Maximum : 4 étoiles par chapitre**

#### Étape 9 : Vérifier la progression
- Retournez à l'accueil
- Vos stats se sont mises à jour :
  - Nombre d'étoiles total
  - Chapitres complétés
  - Score moyen

---

## 📝 Structure du contenu

### Format des leçons

Les leçons sont en **Markdown** :

```markdown
# Titre principal

## Sous-titre

**Texte en gras**
*Texte en italique*

### Liste
- Point 1
- Point 2

💡 **Astuce** : Texte important
```

### Format des questions de quiz

Chaque question a :

1. **Question** (texte)
2. **Options** (tableau JSON de 4 réponses)
3. **Correct_answer** (index 0-3 de la bonne réponse)
4. **Explanation** (pourquoi cette réponse est bonne)

Exemple :
```json
{
  "question": "Quel nombre est le plus grand ?",
  "options": ["5", "-8", "-2", "0"],
  "correct_answer": 0,
  "explanation": "Le nombre 5 est positif, donc plus grand que tous les négatifs."
}
```

---

## 🎨 Ce que vous pouvez tester

### Système de progression ⭐

- ✅ Lire des cours et les marquer comme terminés
- ✅ Faire des quiz et voir le score
- ✅ Gagner des étoiles (1 pour les cours + 0-3 pour le quiz)
- ✅ Voir la progression par chapitre
- ✅ Statistiques globales

### Navigation

- ✅ Accueil → Niveau → Matières → Chapitres → Cours/Quiz
- ✅ Retour en arrière à tout moment
- ✅ Affichage des chapitres avec état (terminé ou non)

### Données en temps réel

- ✅ Les triggers SQL calculent automatiquement les étoiles
- ✅ Les statistiques se mettent à jour en temps réel
- ✅ Chaque utilisateur a sa propre progression

---

## 🔄 Réinitialiser la progression

Si vous voulez recommencer à zéro pour retester :

```sql
-- Dans Supabase SQL Editor
DELETE FROM user_lesson_progress WHERE user_id = 'VOTRE_USER_ID';
DELETE FROM user_quiz_progress WHERE user_id = 'VOTRE_USER_ID';
DELETE FROM user_chapter_stars WHERE user_id = 'VOTRE_USER_ID';
```

Remplacez `VOTRE_USER_ID` par votre ID utilisateur (visible dans la table `auth.users`).

---

## 🎯 Limitations des données de démo

### Ce qui est inclus ✅
- Contenu pédagogique simplifié mais cohérent
- Quiz avec vraies questions et explications
- Structure complète pour tester toutes les fonctionnalités

### Ce qui manque ❌
- Seulement 4ème (pas de contenu pour 3ème)
- Contenu limité (2-3 chapitres par matière au lieu de 10-15)
- Pas aligné sur le programme officiel de l'Éducation Nationale

---

## 📌 Prochaines étapes

Une fois que vous aurez testé avec ces données de démo :

### Option 1 : Garder les données de démo
Si elles vous conviennent, on peut ajouter plus de chapitres sur le même modèle.

### Option 2 : Remplacer par du contenu officiel
Quand vous aurez les PDF de l'Éducation Nationale :
1. Je supprimerai les données de démo
2. J'extrairai le contenu des PDF
3. Je créerai des cours et quiz alignés sur le programme officiel
4. Je les insérerai dans Supabase

### Option 3 : Les deux
1. Tester maintenant avec les données de démo
2. Remplacer progressivement par le contenu officiel matière par matière

---

## ❓ Questions fréquentes

### Les données de démo vont-elles disparaître ?
Non, elles restent jusqu'à ce que vous les supprimiez ou les remplaciez.

### Puis-je modifier le contenu des leçons ?
Oui ! Dans Supabase Table Editor, vous pouvez éditer directement le contenu des leçons.

### Puis-je ajouter mes propres chapitres ?
Oui ! Vous pouvez utiliser `DEMO_DATA.sql` comme modèle pour créer vos propres chapitres.

### Le niveau 3ème est vide ?
Oui, les données de démo sont uniquement pour la 4ème. On peut ajouter du contenu pour la 3ème si besoin.

---

## 🎉 Amusez-vous bien !

Testez toutes les fonctionnalités, gagnez des étoiles, et voyez comment le système fonctionne en conditions réelles.

**N'hésitez pas à me dire :**
- ✅ Ce qui fonctionne bien
- ❌ Ce qui ne fonctionne pas
- 💡 Ce que vous aimeriez améliorer
- 🎨 Ce que vous aimeriez modifier au niveau du design

Bonne révision ! 📚⭐
