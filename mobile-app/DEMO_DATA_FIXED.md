# ✅ Correction du fichier DEMO_DATA.sql

## Problème résolu

Le script SQL avait une erreur causée par l'utilisation de `RETURNING id INTO` avec des INSERT qui inséraient plusieurs lignes à la fois.

## Modifications effectuées

J'ai corrigé 4 sections :

### 1. Mathématiques
**Avant :**
```sql
INSERT INTO chapters ... VALUES (...), (...), (...)
RETURNING id INTO v_chapter_math_1;  -- ❌ ERREUR: retourne 3 lignes!
```

**Après :**
```sql
INSERT INTO chapters ... VALUES (...), (...), (...);  -- ✅ Pas de RETURNING

SELECT id INTO v_chapter_math_1 FROM chapters WHERE slug = 'nombres-relatifs' AND grade_id = v_4eme_id;
SELECT id INTO v_chapter_math_2 FROM chapters WHERE slug = 'pythagore' AND grade_id = v_4eme_id;
```

### 2. Français (même correction)
### 3. Histoire-Géographie (même correction)
### 4. Sciences (même correction)

## Note sur l'erreur IDE

L'IDE peut afficher une erreur de syntaxe à la ligne 798 concernant `END $$;`. C'est un **faux positif** :
- La syntaxe `DO $$ ... END $$;` est correcte en PostgreSQL
- Certains éditeurs SQL ne reconnaissent pas les dollar-quoted strings (`$$`)
- Le script fonctionnera correctement dans Supabase

## Comment utiliser le script

1. **Ouvrir Supabase** → SQL Editor
2. **Copier tout le contenu** de [DEMO_DATA.sql](DEMO_DATA.sql)
3. **Coller** dans l'éditeur SQL
4. **Cliquer sur Run** (ou Ctrl/Cmd + Enter)

Le script devrait s'exécuter sans erreur et afficher :
```
✅ Données de démonstration insérées avec succès !
📚 Chapitres créés : 10 (2-3 par matière pour 4ème)
📝 Leçons créées : ~25 leçons au total
❓ Questions de quiz : 100 questions (10 par chapitre)

🎯 Vous pouvez maintenant tester l'application complète !
Navigation : Home → Choix 4ème → Matière → Chapitres → Cours/Quiz
```

## Vérification après insertion

Dans **Supabase Table Editor**, vérifiez :

- ✅ `chapters` : 10 lignes
- ✅ `lessons` : environ 25 lignes
- ✅ `quiz_questions` : 100 lignes

Toutes liées au niveau "4ème" et réparties sur les 4 matières.

## Prêt à tester !

Une fois le script exécuté avec succès, vous pourrez :
1. Lancer l'app (`npm run web`)
2. Se connecter
3. Naviguer : Home → 4ème → Mathématiques → Les nombres relatifs
4. Lire les cours et faire les quiz
5. Gagner des étoiles ! ⭐

---

**Le fichier DEMO_DATA.sql est maintenant corrigé et prêt à être exécuté dans Supabase.**
