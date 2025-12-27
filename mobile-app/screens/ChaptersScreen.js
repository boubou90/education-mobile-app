import React, { useState, useEffect } from 'react';
import {
  View,
  Text,
  TouchableOpacity,
  StyleSheet,
  FlatList,
  ActivityIndicator,
} from 'react-native';
import { LinearGradient } from 'expo-linear-gradient';
import { supabase } from '../config/supabase';
import { useAuth } from '../contexts/AuthContext';

export default function ChaptersScreen({ route, navigation }) {
  const { subject, grade } = route.params;
  const { user } = useAuth();
  const [chapters, setChapters] = useState([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    loadChapters();
  }, []);

  const loadChapters = async () => {
    try {
      // Récupérer les chapitres
      const { data: chaptersData, error: chaptersError } = await supabase
        .from('chapters')
        .select('*')
        .eq('subject_id', subject.id)
        .eq('grade_id', grade.id)
        .order('order_index');

      if (chaptersError) throw chaptersError;

      // Récupérer la progression de l'utilisateur
      const { data: starsData, error: starsError } = await supabase
        .from('user_chapter_stars')
        .select('*')
        .eq('user_id', user.id);

      if (starsError) throw starsError;

      // Combiner les données
      const chaptersWithProgress = chaptersData.map(chapter => {
        const progress = starsData?.find(s => s.chapter_id === chapter.id);
        return {
          ...chapter,
          stars: progress?.stars || 0,
          lessons_completed: progress?.lessons_completed || false,
          quiz_completed: progress?.quiz_completed || false,
        };
      });

      setChapters(chaptersWithProgress);
    } catch (error) {
      console.error('Erreur chargement chapitres:', error);
    } finally {
      setLoading(false);
    }
  };

  const renderStars = (stars) => {
    const maxStars = 4;
    return (
      <View style={styles.starsContainer}>
        {[...Array(maxStars)].map((_, index) => (
          <Text key={index} style={styles.star}>
            {index < stars ? '⭐' : '☆'}
          </Text>
        ))}
      </View>
    );
  };

  const renderChapter = ({ item }) => (
    <TouchableOpacity
      style={styles.chapterCard}
      onPress={() => navigation.navigate('Course', { chapter: item, subject, grade })}
      activeOpacity={0.7}
    >
      <View style={styles.chapterHeader}>
        <Text style={styles.chapterTitle}>{item.title}</Text>
        <View style={styles.progressInfo}>
          {renderStars(item.stars)}
          <Text style={styles.starsText}>{item.stars}/4 étoiles</Text>
        </View>
      </View>

      {item.description && (
        <Text style={styles.chapterDescription}>{item.description}</Text>
      )}

      <View style={styles.statusContainer}>
        <View style={styles.statusItem}>
          {item.lessons_completed ? (
            <Text style={styles.statusCompleted}>✅ Cours terminé</Text>
          ) : (
            <Text style={styles.statusPending}>📖 Commencer le cours</Text>
          )}
        </View>
        <View style={styles.statusItem}>
          {item.quiz_completed ? (
            <Text style={styles.statusCompleted}>✅ Quiz terminé</Text>
          ) : (
            <Text style={styles.statusPending}>🎯 Faire le quiz</Text>
          )}
        </View>
      </View>
    </TouchableOpacity>
  );

  if (loading) {
    return (
      <View style={styles.loadingContainer}>
        <ActivityIndicator size="large" color="#667eea" />
      </View>
    );
  }

  return (
    <LinearGradient colors={[subject.color, '#ffffff']} style={styles.container}>
      <View style={styles.header}>
        <Text style={styles.headerEmoji}>{subject.icon}</Text>
        <Text style={styles.headerTitle}>{subject.name}</Text>
        <Text style={styles.headerSubtitle}>{grade.name}</Text>
      </View>

      {chapters.length === 0 ? (
        <View style={styles.emptyContainer}>
          <Text style={styles.emptyEmoji}>📚</Text>
          <Text style={styles.emptyText}>
            Les chapitres seront bientôt disponibles !
          </Text>
          <Text style={styles.emptySubtext}>
            Le contenu est en cours de préparation.
          </Text>
        </View>
      ) : (
        <FlatList
          data={chapters}
          renderItem={renderChapter}
          keyExtractor={(item) => item.id}
          contentContainerStyle={styles.listContainer}
          showsVerticalScrollIndicator={false}
        />
      )}
    </LinearGradient>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
  },
  loadingContainer: {
    flex: 1,
    justifyContent: 'center',
    alignItems: 'center',
  },
  header: {
    padding: 20,
    alignItems: 'center',
    backgroundColor: 'rgba(255, 255, 255, 0.2)',
  },
  headerEmoji: {
    fontSize: 48,
    marginBottom: 10,
  },
  headerTitle: {
    fontSize: 24,
    fontWeight: 'bold',
    color: '#fff',
    marginBottom: 5,
  },
  headerSubtitle: {
    fontSize: 16,
    color: '#fff',
    opacity: 0.9,
  },
  listContainer: {
    padding: 15,
  },
  chapterCard: {
    backgroundColor: '#fff',
    borderRadius: 15,
    padding: 20,
    marginBottom: 15,
    elevation: 3,
    shadowColor: '#000',
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.1,
    shadowRadius: 4,
  },
  chapterHeader: {
    marginBottom: 10,
  },
  chapterTitle: {
    fontSize: 18,
    fontWeight: 'bold',
    color: '#333',
    marginBottom: 10,
  },
  chapterDescription: {
    fontSize: 14,
    color: '#666',
    marginBottom: 15,
    lineHeight: 20,
  },
  progressInfo: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
  },
  starsContainer: {
    flexDirection: 'row',
  },
  star: {
    fontSize: 20,
    marginRight: 2,
  },
  starsText: {
    fontSize: 14,
    color: '#666',
    fontWeight: '600',
  },
  statusContainer: {
    marginTop: 10,
    gap: 8,
  },
  statusItem: {
    flexDirection: 'row',
    alignItems: 'center',
  },
  statusCompleted: {
    fontSize: 14,
    color: '#43e97b',
    fontWeight: '600',
  },
  statusPending: {
    fontSize: 14,
    color: '#999',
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
    fontSize: 20,
    fontWeight: 'bold',
    color: '#333',
    textAlign: 'center',
    marginBottom: 10,
  },
  emptySubtext: {
    fontSize: 16,
    color: '#666',
    textAlign: 'center',
  },
});
