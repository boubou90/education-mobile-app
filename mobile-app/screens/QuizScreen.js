import React, { useState, useEffect } from 'react';
import {
  View,
  Text,
  TouchableOpacity,
  StyleSheet,
  SafeAreaView,
  ScrollView,
  ActivityIndicator,
} from 'react-native';
import { supabase } from '../config/supabase';
import { useAuth } from '../contexts/AuthContext';

export default function QuizScreen({ navigation, route }) {
  const { chapter, subject, grade } = route.params;
  const { user } = useAuth();
  const [questions, setQuestions] = useState([]);
  const [loading, setLoading] = useState(true);
  const [currentQuestionIndex, setCurrentQuestionIndex] = useState(0);
  const [selectedAnswer, setSelectedAnswer] = useState(null);
  const [score, setScore] = useState(0);
  const [showExplanation, setShowExplanation] = useState(false);
  const [quizFinished, setQuizFinished] = useState(false);

  useEffect(() => {
    loadQuiz();
  }, []);

  const loadQuiz = async () => {
    try {
      const { data, error } = await supabase
        .from('quiz_questions')
        .select('*')
        .eq('chapter_id', chapter.id)
        .order('order_index');

      if (error) throw error;

      setQuestions(data || []);
    } catch (error) {
      console.error('Erreur chargement quiz:', error);
    } finally {
      setLoading(false);
    }
  };

  const handleAnswerSelect = (answerIndex) => {
    if (selectedAnswer !== null) return; // Already answered

    setSelectedAnswer(answerIndex);
    setShowExplanation(true);

    const currentQuestion = questions[currentQuestionIndex];
    if (answerIndex === currentQuestion.correct_answer) {
      setScore(score + 1);
    }
  };

  const handleNextQuestion = () => {
    if (currentQuestionIndex < questions.length - 1) {
      setCurrentQuestionIndex(currentQuestionIndex + 1);
      setSelectedAnswer(null);
      setShowExplanation(false);
    } else {
      finishQuiz();
    }
  };

  const finishQuiz = async () => {
    setQuizFinished(true);

    // Calculer le pourcentage
    const percentage = (score / questions.length) * 100;

    // Calculer les étoiles selon le barème
    let quizStars = 0;
    if (percentage >= 90) quizStars = 3;
    else if (percentage >= 75) quizStars = 2;
    else if (percentage >= 50) quizStars = 1;

    try {
      // Vérifier si la progression existe
      const { data: existing } = await supabase
        .from('user_chapter_stars')
        .select('*')
        .eq('user_id', user.id)
        .eq('chapter_id', chapter.id)
        .single();

      const totalStars = (existing?.lessons_completed ? 1 : 0) + quizStars;

      if (existing) {
        // Mettre à jour
        await supabase
          .from('user_chapter_stars')
          .update({
            quiz_completed: true,
            stars: totalStars,
          })
          .eq('user_id', user.id)
          .eq('chapter_id', chapter.id);
      } else {
        // Créer
        await supabase
          .from('user_chapter_stars')
          .insert({
            user_id: user.id,
            chapter_id: chapter.id,
            lessons_completed: false,
            quiz_completed: true,
            stars: totalStars,
          });
      }
    } catch (error) {
      console.error('Erreur sauvegarde résultat quiz:', error);
    }
  };

  const restartQuiz = () => {
    setCurrentQuestionIndex(0);
    setSelectedAnswer(null);
    setScore(0);
    setShowExplanation(false);
    setQuizFinished(false);
  };

  if (loading) {
    return (
      <View style={styles.loadingContainer}>
        <ActivityIndicator size="large" color="#667eea" />
        <Text style={styles.loadingText}>Chargement du quiz...</Text>
      </View>
    );
  }

  if (questions.length === 0) {
    return (
      <SafeAreaView style={styles.container}>
        <View style={styles.emptyContainer}>
          <Text style={styles.emptyEmoji}>❓</Text>
          <Text style={styles.emptyText}>Aucune question disponible pour ce chapitre</Text>
          <TouchableOpacity
            style={styles.backButton}
            onPress={() => navigation.goBack()}
          >
            <Text style={styles.backButtonText}>Retour</Text>
          </TouchableOpacity>
        </View>
      </SafeAreaView>
    );
  }

  if (quizFinished) {
    const percentage = Math.round((score / questions.length) * 100);
    let quizStars = 0;
    if (percentage >= 90) quizStars = 3;
    else if (percentage >= 75) quizStars = 2;
    else if (percentage >= 50) quizStars = 1;

    return (
      <SafeAreaView style={styles.container}>
        <ScrollView contentContainerStyle={styles.scrollContent}>
          <View style={styles.resultsContainer}>
            <Text style={styles.resultsEmoji}>🎉</Text>
            <Text style={styles.resultsTitle}>Quiz terminé !</Text>

            <View style={styles.scoreContainer}>
              <Text style={styles.scoreText}>
                {score} / {questions.length}
              </Text>
              <Text style={styles.percentageText}>{percentage}%</Text>
            </View>

            <View style={styles.starsEarned}>
              <Text style={styles.starsEarnedText}>
                Étoiles gagnées pour le quiz :
              </Text>
              <View style={styles.starsRow}>
                {[...Array(3)].map((_, index) => (
                  <Text key={index} style={styles.starIcon}>
                    {index < quizStars ? '⭐' : '☆'}
                  </Text>
                ))}
              </View>
            </View>

            <View style={styles.totalStarsInfo}>
              <Text style={styles.totalStarsText}>
                Total du chapitre : {(chapter.lessons_completed ? 1 : 0) + quizStars}/4 ⭐
              </Text>
              <Text style={styles.totalStarsSubtext}>
                1 étoile pour les leçons + jusqu'à 3 étoiles pour le quiz
              </Text>
            </View>

            <View style={styles.buttonGroup}>
              <TouchableOpacity
                style={styles.restartButton}
                onPress={restartQuiz}
              >
                <Text style={styles.restartButtonText}>🔄 Recommencer</Text>
              </TouchableOpacity>

              <TouchableOpacity
                style={styles.homeButton}
                onPress={() => navigation.navigate('Chapters', { subject, grade })}
              >
                <Text style={styles.homeButtonText}>📚 Retour aux chapitres</Text>
              </TouchableOpacity>
            </View>
          </View>
        </ScrollView>
      </SafeAreaView>
    );
  }

  const currentQuestion = questions[currentQuestionIndex];
  if (!currentQuestion) {
    return (
      <View style={styles.loadingContainer}>
        <ActivityIndicator size="large" color="#667eea" />
      </View>
    );
  }

  let options = [];
  try {
    options = typeof currentQuestion.options === 'string'
      ? JSON.parse(currentQuestion.options)
      : currentQuestion.options;
  } catch (error) {
    console.error('Error parsing options:', error, currentQuestion.options);
    options = [];
  }

  return (
    <SafeAreaView style={styles.container}>
      <View style={styles.header}>
        <Text style={styles.chapterName}>{chapter.title}</Text>
        <Text style={styles.questionCounter}>
          Question {currentQuestionIndex + 1} / {questions.length}
        </Text>
        <Text style={styles.scoreCounter}>Score: {score}</Text>
      </View>

      <ScrollView contentContainerStyle={styles.scrollContent}>
        <View style={styles.questionCard}>
          <Text style={styles.questionText}>{currentQuestion.question}</Text>
        </View>

        <View style={styles.optionsContainer}>
          {options.map((option, index) => {
            const isSelected = selectedAnswer === index;
            const isCorrect = index === currentQuestion.correct_answer;
            const showResult = selectedAnswer !== null;

            let optionStyle = styles.optionButton;
            if (showResult) {
              if (isCorrect) {
                optionStyle = styles.optionCorrect;
              } else if (isSelected && !isCorrect) {
                optionStyle = styles.optionIncorrect;
              }
            }

            return (
              <TouchableOpacity
                key={index}
                style={optionStyle}
                onPress={() => handleAnswerSelect(index)}
                disabled={selectedAnswer !== null}
              >
                <Text style={styles.optionText}>{option}</Text>
                {showResult && isCorrect && <Text style={styles.checkmark}>✓</Text>}
                {showResult && isSelected && !isCorrect && <Text style={styles.cross}>✗</Text>}
              </TouchableOpacity>
            );
          })}
        </View>

        {showExplanation && (
          <View style={styles.explanationCard}>
            <Text style={styles.explanationTitle}>Explication :</Text>
            <Text style={styles.explanationText}>{currentQuestion.explanation}</Text>
          </View>
        )}

        {selectedAnswer !== null && (
          <TouchableOpacity
            style={styles.nextButton}
            onPress={handleNextQuestion}
          >
            <Text style={styles.nextButtonText}>
              {currentQuestionIndex < questions.length - 1 ? 'Question suivante →' : 'Voir les résultats 🎯'}
            </Text>
          </TouchableOpacity>
        )}
      </ScrollView>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: '#F5F7FA',
  },
  loadingContainer: {
    flex: 1,
    justifyContent: 'center',
    alignItems: 'center',
    backgroundColor: '#F5F7FA',
  },
  loadingText: {
    marginTop: 10,
    fontSize: 16,
    color: '#666',
  },
  header: {
    backgroundColor: '#fff',
    padding: 20,
    borderBottomWidth: 1,
    borderBottomColor: '#e0e0e0',
    shadowColor: '#000',
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.1,
    shadowRadius: 4,
    elevation: 3,
  },
  chapterName: {
    fontSize: 18,
    fontWeight: 'bold',
    color: '#2C3E50',
    marginBottom: 8,
  },
  questionCounter: {
    fontSize: 16,
    color: '#667eea',
    fontWeight: '600',
  },
  scoreCounter: {
    fontSize: 14,
    color: '#666',
    marginTop: 4,
  },
  scrollContent: {
    padding: 20,
  },
  questionCard: {
    backgroundColor: '#fff',
    padding: 20,
    borderRadius: 15,
    marginBottom: 20,
    shadowColor: '#000',
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.1,
    shadowRadius: 4,
    elevation: 3,
  },
  questionText: {
    fontSize: 18,
    color: '#2C3E50',
    lineHeight: 26,
    fontWeight: '600',
  },
  optionsContainer: {
    marginBottom: 20,
  },
  optionButton: {
    backgroundColor: '#fff',
    padding: 16,
    borderRadius: 12,
    marginBottom: 12,
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    borderWidth: 2,
    borderColor: '#e0e0e0',
  },
  optionCorrect: {
    backgroundColor: '#d4edda',
    padding: 16,
    borderRadius: 12,
    marginBottom: 12,
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    borderWidth: 2,
    borderColor: '#43e97b',
  },
  optionIncorrect: {
    backgroundColor: '#f8d7da',
    padding: 16,
    borderRadius: 12,
    marginBottom: 12,
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    borderWidth: 2,
    borderColor: '#f85032',
  },
  optionText: {
    fontSize: 16,
    color: '#2C3E50',
    flex: 1,
  },
  checkmark: {
    fontSize: 24,
    color: '#43e97b',
    fontWeight: 'bold',
  },
  cross: {
    fontSize: 24,
    color: '#f85032',
    fontWeight: 'bold',
  },
  explanationCard: {
    backgroundColor: '#e8f4f8',
    padding: 16,
    borderRadius: 12,
    marginBottom: 20,
    borderLeftWidth: 4,
    borderLeftColor: '#667eea',
  },
  explanationTitle: {
    fontSize: 16,
    fontWeight: 'bold',
    color: '#2C3E50',
    marginBottom: 8,
  },
  explanationText: {
    fontSize: 15,
    color: '#34495E',
    lineHeight: 22,
  },
  nextButton: {
    backgroundColor: '#667eea',
    padding: 16,
    borderRadius: 12,
    alignItems: 'center',
  },
  nextButtonText: {
    color: '#fff',
    fontSize: 16,
    fontWeight: 'bold',
  },
  resultsContainer: {
    alignItems: 'center',
    padding: 20,
  },
  resultsEmoji: {
    fontSize: 80,
    marginBottom: 20,
  },
  resultsTitle: {
    fontSize: 28,
    fontWeight: 'bold',
    color: '#2C3E50',
    marginBottom: 30,
  },
  scoreContainer: {
    backgroundColor: '#fff',
    padding: 30,
    borderRadius: 20,
    marginBottom: 30,
    width: '100%',
    alignItems: 'center',
    shadowColor: '#000',
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.1,
    shadowRadius: 4,
    elevation: 3,
  },
  scoreText: {
    fontSize: 48,
    fontWeight: 'bold',
    color: '#667eea',
    marginBottom: 10,
  },
  percentageText: {
    fontSize: 32,
    fontWeight: '600',
    color: '#43e97b',
  },
  starsEarned: {
    alignItems: 'center',
    marginBottom: 20,
  },
  starsEarnedText: {
    fontSize: 16,
    color: '#666',
    marginBottom: 10,
  },
  starsRow: {
    flexDirection: 'row',
  },
  starIcon: {
    fontSize: 36,
    marginHorizontal: 4,
  },
  totalStarsInfo: {
    backgroundColor: '#fff',
    padding: 20,
    borderRadius: 15,
    marginBottom: 30,
    width: '100%',
    alignItems: 'center',
    shadowColor: '#000',
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.1,
    shadowRadius: 4,
    elevation: 3,
  },
  totalStarsText: {
    fontSize: 18,
    fontWeight: 'bold',
    color: '#2C3E50',
    marginBottom: 8,
  },
  totalStarsSubtext: {
    fontSize: 14,
    color: '#666',
    textAlign: 'center',
  },
  buttonGroup: {
    width: '100%',
  },
  restartButton: {
    backgroundColor: '#667eea',
    padding: 16,
    borderRadius: 12,
    marginBottom: 12,
  },
  restartButtonText: {
    color: '#fff',
    fontSize: 16,
    fontWeight: 'bold',
    textAlign: 'center',
  },
  homeButton: {
    backgroundColor: '#43e97b',
    padding: 16,
    borderRadius: 12,
  },
  homeButtonText: {
    color: '#fff',
    fontSize: 16,
    fontWeight: 'bold',
    textAlign: 'center',
  },
  emptyContainer: {
    flex: 1,
    justifyContent: 'center',
    alignItems: 'center',
    padding: 40,
  },
  emptyEmoji: {
    fontSize: 80,
    marginBottom: 20,
  },
  emptyText: {
    fontSize: 18,
    color: '#666',
    textAlign: 'center',
    marginBottom: 30,
  },
  backButton: {
    backgroundColor: '#667eea',
    paddingHorizontal: 30,
    paddingVertical: 15,
    borderRadius: 12,
  },
  backButtonText: {
    color: '#fff',
    fontSize: 16,
    fontWeight: 'bold',
  },
});
