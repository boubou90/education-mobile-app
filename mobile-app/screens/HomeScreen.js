import React, { useState, useEffect } from 'react';
import {
  View,
  Text,
  StyleSheet,
  TouchableOpacity,
  SafeAreaView,
  ActivityIndicator,
} from 'react-native';
import { LinearGradient } from 'expo-linear-gradient';
import { useAuth } from '../contexts/AuthContext';
import { supabase } from '../config/supabase';

export default function HomeScreen({ navigation }) {
  const { userProfile, user } = useAuth();
  const [stats, setStats] = useState(null);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    if (user) {
      loadStats();
    }
  }, [user]);

  const loadStats = async () => {
    try {
      const { data, error } = await supabase
        .from('user_statistics')
        .select('*')
        .eq('user_id', user.id)
        .single();

      if (error && error.code !== 'PGRST116') {
        throw error;
      }

      setStats(data || {
        total_stars: 0,
        total_chapters_completed: 0,
        total_quizzes_taken: 0,
        average_quiz_score: 0,
      });
    } catch (error) {
      console.error('Erreur chargement stats:', error);
      setStats({
        total_stars: 0,
        total_chapters_completed: 0,
        total_quizzes_taken: 0,
        average_quiz_score: 0,
      });
    } finally {
      setLoading(false);
    }
  };

  return (
    <SafeAreaView style={styles.container}>
      <LinearGradient
        colors={['#4A90E2', '#357ABD', '#2E5F8F']}
        style={styles.gradient}
      >
        <TouchableOpacity
          style={styles.profileButton}
          onPress={() => navigation.navigate('Profile')}
        >
          <Text style={styles.profileButtonText}>👤 Mon Profil</Text>
        </TouchableOpacity>

        <View style={styles.content}>
          <Text style={styles.emoji}>📚</Text>
          <Text style={styles.title}>
            Bienvenue {userProfile?.prenom || ''} !
          </Text>
          <Text style={styles.subtitle}>
            Révise tes cours et gagne des étoiles
          </Text>

          {!loading && stats && (
            <View style={styles.statsContainer}>
              <View style={styles.statCard}>
                <Text style={styles.statEmoji}>⭐</Text>
                <Text style={styles.statValue}>{stats.total_stars || 0}</Text>
                <Text style={styles.statLabel}>Étoiles</Text>
              </View>
              <View style={styles.statCard}>
                <Text style={styles.statEmoji}>📖</Text>
                <Text style={styles.statValue}>{stats.total_chapters_completed || 0}</Text>
                <Text style={styles.statLabel}>Chapitres</Text>
              </View>
              <View style={styles.statCard}>
                <Text style={styles.statEmoji}>🎯</Text>
                <Text style={styles.statValue}>{Math.round(stats.average_quiz_score || 0)}%</Text>
                <Text style={styles.statLabel}>Moyenne</Text>
              </View>
            </View>
          )}

          <View style={styles.buttonContainer}>
            <TouchableOpacity
              style={styles.primaryButton}
              onPress={() => navigation.navigate('SelectGrade')}
            >
              <Text style={styles.buttonText}>🎯 Commencer à réviser</Text>
            </TouchableOpacity>
          </View>

          <View style={styles.subjectsPreview}>
            <Text style={styles.previewTitle}>Matières disponibles</Text>
            <View style={styles.subjectsRow}>
              <View style={styles.subjectIcon}>
                <Text style={styles.subjectEmoji}>📐</Text>
                <Text style={styles.subjectName}>Maths</Text>
              </View>
              <View style={styles.subjectIcon}>
                <Text style={styles.subjectEmoji}>📚</Text>
                <Text style={styles.subjectName}>Français</Text>
              </View>
              <View style={styles.subjectIcon}>
                <Text style={styles.subjectEmoji}>🌍</Text>
                <Text style={styles.subjectName}>Histoire-Géo</Text>
              </View>
              <View style={styles.subjectIcon}>
                <Text style={styles.subjectEmoji}>🔬</Text>
                <Text style={styles.subjectName}>Sciences</Text>
              </View>
            </View>
          </View>
        </View>
      </LinearGradient>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
  },
  gradient: {
    flex: 1,
  },
  content: {
    flex: 1,
    alignItems: 'center',
    justifyContent: 'center',
    padding: 20,
  },
  emoji: {
    fontSize: 80,
    marginBottom: 20,
  },
  title: {
    fontSize: 32,
    fontWeight: 'bold',
    color: '#fff',
    marginBottom: 10,
    textAlign: 'center',
  },
  subtitle: {
    fontSize: 18,
    color: '#E8F4F8',
    marginBottom: 30,
    textAlign: 'center',
  },
  statsContainer: {
    flexDirection: 'row',
    gap: 15,
    marginBottom: 30,
  },
  statCard: {
    backgroundColor: 'rgba(255, 255, 255, 0.2)',
    borderRadius: 15,
    padding: 15,
    alignItems: 'center',
    minWidth: 90,
    borderWidth: 1,
    borderColor: 'rgba(255, 255, 255, 0.3)',
  },
  statEmoji: {
    fontSize: 28,
    marginBottom: 5,
  },
  statValue: {
    fontSize: 24,
    fontWeight: 'bold',
    color: '#fff',
    marginBottom: 2,
  },
  statLabel: {
    fontSize: 12,
    color: '#fff',
    opacity: 0.9,
  },
  buttonContainer: {
    width: '100%',
    maxWidth: 300,
    marginBottom: 30,
  },
  primaryButton: {
    backgroundColor: '#fff',
    padding: 18,
    borderRadius: 12,
    shadowColor: '#000',
    shadowOffset: { width: 0, height: 4 },
    shadowOpacity: 0.3,
    shadowRadius: 4,
    elevation: 5,
  },
  buttonText: {
    color: '#4A90E2',
    fontSize: 18,
    fontWeight: 'bold',
    textAlign: 'center',
  },
  subjectsPreview: {
    width: '100%',
  },
  previewTitle: {
    fontSize: 16,
    color: '#fff',
    fontWeight: '600',
    marginBottom: 15,
    textAlign: 'center',
    opacity: 0.9,
  },
  subjectsRow: {
    flexDirection: 'row',
    justifyContent: 'space-around',
    flexWrap: 'wrap',
    gap: 10,
  },
  subjectIcon: {
    alignItems: 'center',
    backgroundColor: 'rgba(255, 255, 255, 0.15)',
    padding: 12,
    borderRadius: 10,
    minWidth: 70,
  },
  subjectEmoji: {
    fontSize: 28,
    marginBottom: 5,
  },
  subjectName: {
    color: '#fff',
    fontSize: 11,
    textAlign: 'center',
  },
  profileButton: {
    position: 'absolute',
    top: 50,
    right: 20,
    backgroundColor: 'rgba(255, 255, 255, 0.3)',
    paddingHorizontal: 15,
    paddingVertical: 10,
    borderRadius: 20,
    borderWidth: 1,
    borderColor: '#fff',
    zIndex: 10,
  },
  profileButtonText: {
    color: '#fff',
    fontSize: 14,
    fontWeight: 'bold',
  },
});
