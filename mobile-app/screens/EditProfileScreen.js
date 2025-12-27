import React, { useState } from 'react';
import {
  View,
  Text,
  TextInput,
  TouchableOpacity,
  StyleSheet,
  ScrollView,
  KeyboardAvoidingView,
  Platform,
  Alert,
} from 'react-native';
import { LinearGradient } from 'expo-linear-gradient';
import { useAuth } from '../contexts/AuthContext';

export default function EditProfileScreen({ navigation }) {
  const { userProfile, updateProfile } = useAuth();

  const [prenom, setPrenom] = useState(userProfile?.prenom || '');
  const [nom, setNom] = useState(userProfile?.nom || '');
  const [classe, setClasse] = useState(userProfile?.classe || '');
  const [etablissement, setEtablissement] = useState(userProfile?.etablissement || '');
  const [dateNaissance, setDateNaissance] = useState(userProfile?.date_naissance || '');
  const [loading, setLoading] = useState(false);

  const handleSave = async () => {
    if (!prenom.trim() || !nom.trim()) {
      if (Platform.OS === 'web') {
        window.alert('Le prénom et le nom sont obligatoires');
      } else {
        Alert.alert('Erreur', 'Le prénom et le nom sont obligatoires');
      }
      return;
    }

    setLoading(true);

    const { error } = await updateProfile({
      prenom: prenom.trim(),
      nom: nom.trim(),
      classe: classe.trim(),
      etablissement: etablissement.trim(),
      date_naissance: dateNaissance.trim(),
    });

    setLoading(false);

    if (error) {
      if (Platform.OS === 'web') {
        window.alert('Erreur lors de la mise à jour : ' + error.message);
      } else {
        Alert.alert('Erreur', error.message);
      }
      return;
    }

    if (Platform.OS === 'web') {
      window.alert('Profil mis à jour avec succès !');
    } else {
      Alert.alert('Succès', 'Profil mis à jour avec succès !');
    }

    navigation.goBack();
  };

  return (
    <LinearGradient colors={['#667eea', '#764ba2']} style={styles.container}>
      <KeyboardAvoidingView
        behavior={Platform.OS === 'ios' ? 'padding' : 'height'}
        style={styles.container}
      >
        <ScrollView contentContainerStyle={styles.scrollContent}>
          <View style={styles.header}>
            <Text style={styles.emoji}>✏️</Text>
            <Text style={styles.title}>Modifier mon profil</Text>
          </View>

          <View style={styles.form}>
            <View style={styles.inputContainer}>
              <Text style={styles.label}>Prénom *</Text>
              <TextInput
                style={styles.input}
                placeholder="Ton prénom"
                value={prenom}
                onChangeText={setPrenom}
                autoCapitalize="words"
                placeholderTextColor="#999"
              />
            </View>

            <View style={styles.inputContainer}>
              <Text style={styles.label}>Nom *</Text>
              <TextInput
                style={styles.input}
                placeholder="Ton nom"
                value={nom}
                onChangeText={setNom}
                autoCapitalize="words"
                placeholderTextColor="#999"
              />
            </View>

            <View style={styles.inputContainer}>
              <Text style={styles.label}>Classe</Text>
              <TextInput
                style={styles.input}
                placeholder="Ex: 3ème, 4ème..."
                value={classe}
                onChangeText={setClasse}
                autoCapitalize="none"
                placeholderTextColor="#999"
              />
            </View>

            <View style={styles.inputContainer}>
              <Text style={styles.label}>Établissement</Text>
              <TextInput
                style={styles.input}
                placeholder="Nom de ton collège"
                value={etablissement}
                onChangeText={setEtablissement}
                autoCapitalize="words"
                placeholderTextColor="#999"
              />
            </View>

            <View style={styles.inputContainer}>
              <Text style={styles.label}>Date de naissance</Text>
              <TextInput
                style={styles.input}
                placeholder="JJ/MM/AAAA"
                value={dateNaissance}
                onChangeText={setDateNaissance}
                keyboardType="numeric"
                placeholderTextColor="#999"
              />
            </View>

            <TouchableOpacity
              style={[styles.button, loading && styles.buttonDisabled]}
              onPress={handleSave}
              disabled={loading}
            >
              <Text style={styles.buttonText}>
                {loading ? 'Enregistrement...' : '✓ Enregistrer'}
              </Text>
            </TouchableOpacity>

            <TouchableOpacity
              style={styles.cancelButton}
              onPress={() => navigation.goBack()}
              disabled={loading}
            >
              <Text style={styles.cancelButtonText}>Annuler</Text>
            </TouchableOpacity>
          </View>
        </ScrollView>
      </KeyboardAvoidingView>
    </LinearGradient>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
  },
  scrollContent: {
    flexGrow: 1,
    justifyContent: 'center',
    padding: 20,
  },
  header: {
    alignItems: 'center',
    marginBottom: 40,
  },
  emoji: {
    fontSize: 64,
    marginBottom: 20,
  },
  title: {
    fontSize: 32,
    fontWeight: 'bold',
    color: '#fff',
    marginBottom: 10,
    textAlign: 'center',
  },
  form: {
    width: '100%',
    maxWidth: 400,
    alignSelf: 'center',
  },
  inputContainer: {
    marginBottom: 20,
  },
  label: {
    fontSize: 16,
    fontWeight: '600',
    color: '#fff',
    marginBottom: 8,
  },
  input: {
    backgroundColor: 'rgba(255, 255, 255, 0.95)',
    borderRadius: 12,
    padding: 16,
    fontSize: 16,
    color: '#333',
  },
  button: {
    backgroundColor: '#fff',
    borderRadius: 12,
    padding: 18,
    alignItems: 'center',
    marginTop: 10,
    shadowColor: '#000',
    shadowOffset: { width: 0, height: 4 },
    shadowOpacity: 0.3,
    shadowRadius: 5,
    elevation: 8,
  },
  buttonDisabled: {
    opacity: 0.6,
  },
  buttonText: {
    fontSize: 18,
    fontWeight: 'bold',
    color: '#667eea',
  },
  cancelButton: {
    marginTop: 15,
    padding: 10,
    alignItems: 'center',
  },
  cancelButtonText: {
    fontSize: 16,
    color: '#fff',
    opacity: 0.8,
  },
});
