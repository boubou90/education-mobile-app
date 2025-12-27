import React, { useState, useEffect } from 'react';
import {
  View,
  Text,
  StyleSheet,
  TouchableOpacity,
  SafeAreaView,
  ScrollView,
  ActivityIndicator,
} from 'react-native';
import { LinearGradient } from 'expo-linear-gradient';
import { supabase } from '../config/supabase';

export default function SubjectsScreen({ navigation, route }) {
  const { grade } = route.params || {};
  const [subjects, setSubjects] = useState([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    loadSubjects();
  }, []);

  const loadSubjects = async () => {
    try {
      const { data, error } = await supabase
        .from('subjects')
        .select('*')
        .order('order_index');

      if (error) throw error;
      setSubjects(data || []);
    } catch (error) {
      console.error('Erreur chargement matières:', error);
    } finally {
      setLoading(false);
    }
  };

  const handleSubjectPress = (subject) => {
    navigation.navigate('Chapters', { subject, grade });
  };

  if (loading) {
    return (
      <View style={styles.loadingContainer}>
        <ActivityIndicator size="large" color="#667eea" />
      </View>
    );
  }

  return (
    <SafeAreaView style={styles.container}>
      <ScrollView contentContainerStyle={styles.scrollContent}>
        <View style={styles.header}>
          <Text style={styles.headerText}>Choisis une matière</Text>
          {grade && (
            <Text style={styles.gradeText}>Classe de {grade.name}</Text>
          )}
        </View>

        {subjects.map((subject) => (
          <TouchableOpacity
            key={subject.id}
            style={styles.subjectCard}
            onPress={() => handleSubjectPress(subject)}
            activeOpacity={0.8}
          >
            <LinearGradient
              colors={[subject.color, subject.color + '99']}
              style={styles.gradient}
              start={{ x: 0, y: 0 }}
              end={{ x: 1, y: 0 }}
            >
              <View style={styles.cardContent}>
                <Text style={styles.emoji}>{subject.icon}</Text>
                <View style={styles.textContent}>
                  <Text style={styles.subjectName}>{subject.name}</Text>
                  {subject.description && (
                    <Text style={styles.description}>{subject.description}</Text>
                  )}
                </View>
              </View>
              <Text style={styles.arrow}>→</Text>
            </LinearGradient>
          </TouchableOpacity>
        ))}

        <View style={styles.tipContainer}>
          <Text style={styles.tipEmoji}>💡</Text>
          <Text style={styles.tipText}>
            Gagne des étoiles en terminant les cours et en réussissant les quiz !
          </Text>
        </View>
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
  },
  scrollContent: {
    padding: 20,
  },
  header: {
    marginBottom: 20,
  },
  headerText: {
    fontSize: 24,
    fontWeight: 'bold',
    color: '#2C3E50',
    textAlign: 'center',
  },
  gradeText: {
    fontSize: 16,
    color: '#667eea',
    textAlign: 'center',
    marginTop: 5,
    fontWeight: '600',
  },
  subjectCard: {
    borderRadius: 15,
    marginBottom: 15,
    overflow: 'hidden',
    elevation: 4,
    shadowColor: '#000',
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.15,
    shadowRadius: 4,
  },
  gradient: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    padding: 20,
  },
  cardContent: {
    flexDirection: 'row',
    alignItems: 'center',
    flex: 1,
  },
  emoji: {
    fontSize: 48,
    marginRight: 15,
  },
  textContent: {
    flex: 1,
  },
  subjectName: {
    fontSize: 20,
    fontWeight: 'bold',
    color: '#fff',
    marginBottom: 5,
  },
  description: {
    fontSize: 13,
    color: '#fff',
    opacity: 0.9,
  },
  arrow: {
    fontSize: 28,
    color: '#fff',
    opacity: 0.7,
  },
  tipContainer: {
    backgroundColor: '#FFF3CD',
    borderRadius: 12,
    padding: 15,
    marginTop: 20,
    flexDirection: 'row',
    alignItems: 'center',
    borderLeftWidth: 4,
    borderLeftColor: '#FFC107',
  },
  tipEmoji: {
    fontSize: 24,
    marginRight: 10,
  },
  tipText: {
    fontSize: 14,
    color: '#856404',
    flex: 1,
    lineHeight: 20,
  },
});
