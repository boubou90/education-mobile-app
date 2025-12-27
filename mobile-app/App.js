import React from 'react';
import { NavigationContainer } from '@react-navigation/native';
import { createNativeStackNavigator } from '@react-navigation/native-stack';
import { AuthProvider, useAuth } from './contexts/AuthContext';
import { View, ActivityIndicator, StyleSheet } from 'react-native';

import LoginScreen from './screens/LoginScreen';
import SignupScreen from './screens/SignupScreen';
import CompleteProfileScreen from './screens/CompleteProfileScreen';
import EditProfileScreen from './screens/EditProfileScreen';
import HomeScreen from './screens/HomeScreen';
import SelectGradeScreen from './screens/SelectGradeScreen';
import SubjectsScreen from './screens/SubjectsScreen';
import ChaptersScreen from './screens/ChaptersScreen';
import QuizScreen from './screens/QuizScreen';
import ResultsScreen from './screens/ResultsScreen';
import CourseScreen from './screens/CourseScreen';
import ProfileScreen from './screens/ProfileScreen';

const Stack = createNativeStackNavigator();

function Navigation() {
  const { user, userProfile, loading } = useAuth();

  if (loading) {
    return (
      <View style={styles.loadingContainer}>
        <ActivityIndicator size="large" color="#667eea" />
      </View>
    );
  }

  // Vérifier si le profil est incomplet (pas de classe)
  const isProfileIncomplete = user && userProfile && !userProfile.classe;

  return (
    <NavigationContainer>
      <Stack.Navigator
        screenOptions={{
          headerStyle: {
            backgroundColor: '#667eea',
          },
          headerTintColor: '#fff',
          headerTitleStyle: {
            fontWeight: 'bold',
          },
        }}
      >
        {!user ? (
          <>
            <Stack.Screen
              name="Login"
              component={LoginScreen}
              options={{ headerShown: false }}
            />
            <Stack.Screen
              name="Signup"
              component={SignupScreen}
              options={{ headerShown: false }}
            />
          </>
        ) : (
          <>
            {isProfileIncomplete && (
              <Stack.Screen
                name="CompleteProfile"
                component={CompleteProfileScreen}
                options={{ headerShown: false }}
              />
            )}
            <Stack.Screen
              name="Home"
              component={HomeScreen}
              options={{
                title: 'Collège Révisions',
                headerRight: () => null,
              }}
            />
            <Stack.Screen
              name="SelectGrade"
              component={SelectGradeScreen}
              options={{ title: 'Choisis ton niveau' }}
            />
            <Stack.Screen
              name="Subjects"
              component={SubjectsScreen}
              options={{ title: 'Choisir une matière' }}
            />
            <Stack.Screen
              name="Chapters"
              component={ChaptersScreen}
              options={{ title: 'Chapitres' }}
            />
            <Stack.Screen
              name="Course"
              component={CourseScreen}
              options={{ title: 'Cours' }}
            />
            <Stack.Screen
              name="Quiz"
              component={QuizScreen}
              options={{ title: 'Quiz' }}
            />
            <Stack.Screen
              name="Results"
              component={ResultsScreen}
              options={{ title: 'Résultats' }}
            />
            <Stack.Screen
              name="Profile"
              component={ProfileScreen}
              options={{ title: 'Mon Profil' }}
            />
            <Stack.Screen
              name="EditProfile"
              component={EditProfileScreen}
              options={{ title: 'Modifier mon profil' }}
            />
          </>
        )}
      </Stack.Navigator>
    </NavigationContainer>
  );
}

export default function App() {
  return (
    <AuthProvider>
      <Navigation />
    </AuthProvider>
  );
}

const styles = StyleSheet.create({
  loadingContainer: {
    flex: 1,
    justifyContent: 'center',
    alignItems: 'center',
    backgroundColor: '#fff',
  },
});
