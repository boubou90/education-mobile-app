import React, { useState, useEffect } from 'react';
import {
  View,
  Text,
  StyleSheet,
  SafeAreaView,
  ScrollView,
  TouchableOpacity,
  ActivityIndicator,
} from 'react-native';
import { supabase } from '../config/supabase';
import { useAuth } from '../contexts/AuthContext';

export default function CourseScreen({ navigation, route }) {
  const { chapter, subject, grade } = route.params;
  const { user } = useAuth();
  const [lessons, setLessons] = useState([]);
  const [loading, setLoading] = useState(true);
  const [expandedLesson, setExpandedLesson] = useState(null);

  useEffect(() => {
    loadLessons();
  }, []);

  const loadLessons = async () => {
    try {
      const { data, error } = await supabase
        .from('lessons')
        .select('*')
        .eq('chapter_id', chapter.id)
        .order('order_index');

      if (error) throw error;

      setLessons(data || []);
    } catch (error) {
      console.error('Erreur chargement leçons:', error);
    } finally {
      setLoading(false);
    }
  };

  const toggleLesson = (index) => {
    setExpandedLesson(expandedLesson === index ? null : index);
  };

  const markLessonsCompleted = async () => {
    try {
      // Vérifier si la progression existe
      const { data: existing } = await supabase
        .from('user_chapter_stars')
        .select('*')
        .eq('user_id', user.id)
        .eq('chapter_id', chapter.id)
        .single();

      if (existing) {
        // Mettre à jour
        await supabase
          .from('user_chapter_stars')
          .update({ lessons_completed: true })
          .eq('user_id', user.id)
          .eq('chapter_id', chapter.id);
      } else {
        // Créer
        await supabase
          .from('user_chapter_stars')
          .insert({
            user_id: user.id,
            chapter_id: chapter.id,
            lessons_completed: true,
            quiz_completed: false,
            stars: 1, // 1 étoile pour avoir terminé les leçons
          });
      }

      // Naviguer vers le quiz
      navigation.navigate('Quiz', { chapter, subject, grade });
    } catch (error) {
      console.error('Erreur marquage leçons:', error);
      // Naviguer quand même vers le quiz
      navigation.navigate('Quiz', { chapter, subject, grade });
    }
  };

  if (loading) {
    return (
      <View style={styles.loadingContainer}>
        <ActivityIndicator size="large" color="#667eea" />
        <Text style={styles.loadingText}>Chargement des leçons...</Text>
      </View>
    );
  }

  return (
    <SafeAreaView style={styles.container}>
      <ScrollView contentContainerStyle={styles.scrollContent}>
        <View style={styles.header}>
          <Text style={styles.chapterTitle}>{chapter.title}</Text>
          <Text style={styles.chapterDescription}>{chapter.description}</Text>
        </View>

        {lessons.length === 0 ? (
          <View style={styles.emptyContainer}>
            <Text style={styles.emptyEmoji}>📚</Text>
            <Text style={styles.emptyText}>Aucune leçon disponible pour ce chapitre</Text>
          </View>
        ) : (
          <>
            {lessons.map((lesson, index) => (
              <View key={lesson.id} style={styles.lessonCard}>
                <TouchableOpacity
                  style={styles.lessonHeader}
                  onPress={() => toggleLesson(index)}
                >
                  <View style={styles.lessonTitleContainer}>
                    <Text style={styles.lessonNumber}>Leçon {index + 1}</Text>
                    <Text style={styles.lessonTitle}>{lesson.title}</Text>
                  </View>
                  <Text style={styles.expandIcon}>
                    {expandedLesson === index ? '▼' : '▶'}
                  </Text>
                </TouchableOpacity>

                {expandedLesson === index && (
                  <View style={styles.lessonContent}>
                    <Text style={styles.lessonText}>{lesson.content}</Text>
                  </View>
                )}
              </View>
            ))}

            <TouchableOpacity
              style={styles.quizButton}
              onPress={markLessonsCompleted}
            >
              <Text style={styles.quizButtonText}>
                ✏️ Tester mes connaissances avec le quiz
              </Text>
            </TouchableOpacity>
          </>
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
  scrollContent: {
    padding: 20,
  },
  header: {
    marginBottom: 20,
    padding: 20,
    backgroundColor: '#fff',
    borderRadius: 15,
    shadowColor: '#000',
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.1,
    shadowRadius: 4,
    elevation: 3,
  },
  chapterTitle: {
    fontSize: 24,
    fontWeight: 'bold',
    color: '#2C3E50',
    marginBottom: 8,
  },
  chapterDescription: {
    fontSize: 16,
    color: '#666',
    lineHeight: 22,
  },
  lessonCard: {
    backgroundColor: '#fff',
    borderRadius: 12,
    marginBottom: 15,
    shadowColor: '#000',
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.1,
    shadowRadius: 4,
    elevation: 3,
    overflow: 'hidden',
  },
  lessonHeader: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    padding: 15,
    backgroundColor: '#667eea',
  },
  lessonTitleContainer: {
    flex: 1,
  },
  lessonNumber: {
    fontSize: 12,
    color: 'rgba(255,255,255,0.8)',
    marginBottom: 4,
  },
  lessonTitle: {
    fontSize: 16,
    fontWeight: 'bold',
    color: '#fff',
  },
  expandIcon: {
    fontSize: 16,
    color: '#fff',
    marginLeft: 10,
  },
  lessonContent: {
    padding: 15,
    backgroundColor: '#fff',
  },
  lessonText: {
    fontSize: 15,
    lineHeight: 24,
    color: '#34495E',
  },
  quizButton: {
    backgroundColor: '#43e97b',
    padding: 18,
    borderRadius: 12,
    marginTop: 20,
    shadowColor: '#000',
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.2,
    shadowRadius: 4,
    elevation: 4,
  },
  quizButtonText: {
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
    marginTop: 50,
  },
  emptyEmoji: {
    fontSize: 80,
    marginBottom: 20,
  },
  emptyText: {
    fontSize: 18,
    color: '#666',
    textAlign: 'center',
  },
});
