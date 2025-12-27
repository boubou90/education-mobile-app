-- ========================================
-- SCHÉMA SUPABASE POUR LE SYSTÈME DE PROGRESSION
-- ========================================
-- À exécuter dans Supabase SQL Editor

-- Table des matières
CREATE TABLE IF NOT EXISTS subjects (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  name TEXT NOT NULL,
  slug TEXT NOT NULL UNIQUE,
  icon TEXT NOT NULL,
  color TEXT NOT NULL,
  description TEXT,
  order_index INTEGER NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Table des niveaux (4ème, 3ème)
CREATE TABLE IF NOT EXISTS grades (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  name TEXT NOT NULL,
  slug TEXT NOT NULL UNIQUE,
  order_index INTEGER NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Table des chapitres
CREATE TABLE IF NOT EXISTS chapters (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  subject_id UUID REFERENCES subjects(id) ON DELETE CASCADE NOT NULL,
  grade_id UUID REFERENCES grades(id) ON DELETE CASCADE NOT NULL,
  title TEXT NOT NULL,
  slug TEXT NOT NULL,
  description TEXT,
  order_index INTEGER NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  UNIQUE(subject_id, grade_id, slug)
);

-- Table du contenu des cours
CREATE TABLE IF NOT EXISTS lessons (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  chapter_id UUID REFERENCES chapters(id) ON DELETE CASCADE NOT NULL,
  title TEXT NOT NULL,
  content TEXT NOT NULL, -- Markdown ou HTML
  order_index INTEGER NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Table des questions de quiz
CREATE TABLE IF NOT EXISTS quiz_questions (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  chapter_id UUID REFERENCES chapters(id) ON DELETE CASCADE NOT NULL,
  question TEXT NOT NULL,
  options JSONB NOT NULL, -- Array de réponses possibles
  correct_answer INTEGER NOT NULL, -- Index de la bonne réponse
  explanation TEXT, -- Explication de la réponse
  order_index INTEGER NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Table de progression des utilisateurs (cours terminés)
CREATE TABLE IF NOT EXISTS user_lesson_progress (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
  lesson_id UUID REFERENCES lessons(id) ON DELETE CASCADE NOT NULL,
  completed BOOLEAN DEFAULT FALSE,
  completed_at TIMESTAMP WITH TIME ZONE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  UNIQUE(user_id, lesson_id)
);

-- Table de progression des quiz
CREATE TABLE IF NOT EXISTS user_quiz_progress (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
  chapter_id UUID REFERENCES chapters(id) ON DELETE CASCADE NOT NULL,
  score INTEGER NOT NULL, -- Score en pourcentage (0-100)
  total_questions INTEGER NOT NULL,
  correct_answers INTEGER NOT NULL,
  stars INTEGER NOT NULL, -- Nombre d'étoiles gagnées (0-3)
  completed_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Table des étoiles par chapitre
CREATE TABLE IF NOT EXISTS user_chapter_stars (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
  chapter_id UUID REFERENCES chapters(id) ON DELETE CASCADE NOT NULL,
  stars INTEGER NOT NULL DEFAULT 0, -- 0-3 étoiles
  lessons_completed BOOLEAN DEFAULT FALSE,
  quiz_completed BOOLEAN DEFAULT FALSE,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  UNIQUE(user_id, chapter_id)
);

-- Activer Row Level Security sur toutes les tables
ALTER TABLE subjects ENABLE ROW LEVEL SECURITY;
ALTER TABLE grades ENABLE ROW LEVEL SECURITY;
ALTER TABLE chapters ENABLE ROW LEVEL SECURITY;
ALTER TABLE lessons ENABLE ROW LEVEL SECURITY;
ALTER TABLE quiz_questions ENABLE ROW LEVEL SECURITY;
ALTER TABLE user_lesson_progress ENABLE ROW LEVEL SECURITY;
ALTER TABLE user_quiz_progress ENABLE ROW LEVEL SECURITY;
ALTER TABLE user_chapter_stars ENABLE ROW LEVEL SECURITY;

-- Politiques RLS pour les tables publiques (lecture seule)
CREATE POLICY "Subjects are viewable by everyone"
  ON subjects FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Grades are viewable by everyone"
  ON grades FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Chapters are viewable by everyone"
  ON chapters FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Lessons are viewable by everyone"
  ON lessons FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Quiz questions are viewable by everyone"
  ON quiz_questions FOR SELECT
  TO authenticated
  USING (true);

-- Politiques RLS pour les données utilisateur
CREATE POLICY "Users can view own lesson progress"
  ON user_lesson_progress FOR SELECT
  TO authenticated
  USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own lesson progress"
  ON user_lesson_progress FOR INSERT
  TO authenticated
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own lesson progress"
  ON user_lesson_progress FOR UPDATE
  TO authenticated
  USING (auth.uid() = user_id);

CREATE POLICY "Users can view own quiz progress"
  ON user_quiz_progress FOR SELECT
  TO authenticated
  USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own quiz progress"
  ON user_quiz_progress FOR INSERT
  TO authenticated
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can view own chapter stars"
  ON user_chapter_stars FOR SELECT
  TO authenticated
  USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own chapter stars"
  ON user_chapter_stars FOR INSERT
  TO authenticated
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own chapter stars"
  ON user_chapter_stars FOR UPDATE
  TO authenticated
  USING (auth.uid() = user_id);

-- Insérer les données de base (niveaux)
INSERT INTO grades (name, slug, order_index) VALUES
  ('4ème', '4eme', 1),
  ('3ème', '3eme', 2)
ON CONFLICT (slug) DO NOTHING;

-- Insérer les matières
INSERT INTO subjects (name, slug, icon, color, description, order_index) VALUES
  ('Mathématiques', 'mathematiques', '📐', '#667eea', 'Algèbre, géométrie, calculs et théorèmes', 1),
  ('Français', 'francais', '📚', '#f093fb', 'Grammaire, conjugaison, orthographe et littérature', 2),
  ('Histoire-Géographie', 'histoire-geo', '🌍', '#4facfe', 'Histoire et géographie', 3),
  ('Sciences', 'sciences', '🔬', '#43e97b', 'SVT et Physique-Chimie', 4)
ON CONFLICT (slug) DO NOTHING;

-- Fonction pour calculer les étoiles automatiquement
CREATE OR REPLACE FUNCTION calculate_chapter_stars()
RETURNS TRIGGER AS $$
DECLARE
  v_chapter_id UUID;
  v_user_id UUID;
  v_lessons_completed BOOLEAN;
  v_quiz_completed BOOLEAN;
  v_total_stars INTEGER;
  v_best_quiz_stars INTEGER;
BEGIN
  -- Récupérer les infos selon le type de trigger
  IF TG_TABLE_NAME = 'user_lesson_progress' THEN
    v_user_id := NEW.user_id;
    SELECT chapter_id INTO v_chapter_id
    FROM lessons
    WHERE id = NEW.lesson_id;
  ELSIF TG_TABLE_NAME = 'user_quiz_progress' THEN
    v_user_id := NEW.user_id;
    v_chapter_id := NEW.chapter_id;
  END IF;

  -- Vérifier si tous les cours du chapitre sont complétés
  SELECT
    CASE
      WHEN COUNT(l.id) = 0 THEN false
      ELSE COUNT(ulp.id) FILTER (WHERE ulp.completed = true) = COUNT(l.id)
    END INTO v_lessons_completed
  FROM lessons l
  LEFT JOIN user_lesson_progress ulp ON l.id = ulp.lesson_id AND ulp.user_id = v_user_id
  WHERE l.chapter_id = v_chapter_id;

  -- Vérifier si un quiz a été complété et récupérer le meilleur score en étoiles
  SELECT
    COUNT(*) > 0,
    COALESCE(MAX(stars), 0)
  INTO v_quiz_completed, v_best_quiz_stars
  FROM user_quiz_progress
  WHERE user_id = v_user_id AND chapter_id = v_chapter_id;

  -- Calculer les étoiles totales
  v_total_stars := 0;

  IF v_lessons_completed THEN
    v_total_stars := v_total_stars + 1; -- 1 étoile pour avoir terminé tous les cours
  END IF;

  v_total_stars := v_total_stars + v_best_quiz_stars; -- Ajouter les étoiles du meilleur quiz

  -- Insérer ou mettre à jour les étoiles du chapitre
  INSERT INTO user_chapter_stars (user_id, chapter_id, stars, lessons_completed, quiz_completed, updated_at)
  VALUES (v_user_id, v_chapter_id, v_total_stars, v_lessons_completed, v_quiz_completed, NOW())
  ON CONFLICT (user_id, chapter_id)
  DO UPDATE SET
    stars = v_total_stars,
    lessons_completed = v_lessons_completed,
    quiz_completed = v_quiz_completed,
    updated_at = NOW();

  RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Triggers pour calculer automatiquement les étoiles
DROP TRIGGER IF EXISTS trigger_calculate_stars_lesson ON user_lesson_progress;
CREATE TRIGGER trigger_calculate_stars_lesson
  AFTER INSERT OR UPDATE ON user_lesson_progress
  FOR EACH ROW
  EXECUTE FUNCTION calculate_chapter_stars();

DROP TRIGGER IF EXISTS trigger_calculate_stars_quiz ON user_quiz_progress;
CREATE TRIGGER trigger_calculate_stars_quiz
  AFTER INSERT ON user_quiz_progress
  FOR EACH ROW
  EXECUTE FUNCTION calculate_chapter_stars();

-- Vue pour les statistiques utilisateur (optionnel mais pratique)
CREATE OR REPLACE VIEW user_statistics AS
SELECT
  ucs.user_id,
  COUNT(DISTINCT ucs.chapter_id) as total_chapters_started,
  COUNT(DISTINCT ucs.chapter_id) FILTER (WHERE ucs.lessons_completed AND ucs.quiz_completed) as total_chapters_completed,
  COALESCE(SUM(ucs.stars), 0) as total_stars,
  COUNT(DISTINCT uqp.id) as total_quizzes_taken,
  COALESCE(AVG(uqp.score), 0) as average_quiz_score
FROM user_chapter_stars ucs
LEFT JOIN user_quiz_progress uqp ON ucs.user_id = uqp.user_id AND ucs.chapter_id = uqp.chapter_id
GROUP BY ucs.user_id;

-- Permettre la lecture de la vue
GRANT SELECT ON user_statistics TO authenticated;

COMMENT ON TABLE subjects IS 'Liste des matières disponibles (Maths, Français, etc.)';
COMMENT ON TABLE grades IS 'Niveaux scolaires (4ème, 3ème)';
COMMENT ON TABLE chapters IS 'Chapitres par matière et niveau';
COMMENT ON TABLE lessons IS 'Contenu des cours (markdown/HTML)';
COMMENT ON TABLE quiz_questions IS 'Questions des quiz avec réponses';
COMMENT ON TABLE user_lesson_progress IS 'Progression utilisateur dans les cours';
COMMENT ON TABLE user_quiz_progress IS 'Résultats des quiz par utilisateur';
COMMENT ON TABLE user_chapter_stars IS 'Étoiles gagnées par chapitre';
