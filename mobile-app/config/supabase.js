import 'react-native-url-polyfill/auto';
import { createClient } from '@supabase/supabase-js';
import AsyncStorage from '@react-native-async-storage/async-storage';

// TODO: Remplacer ces valeurs par vos vraies clés Supabase
// Vous les obtiendrez après avoir créé votre projet sur https://supabase.com
const supabaseUrl = 'https://dierdcenwjctnisasrsh.supabase.co';
const supabaseAnonKey = 'sb_publishable_9KGCRwIZyNjaSzb3_-p0PQ_Q5VvNH7Q';

export const supabase = createClient(supabaseUrl, supabaseAnonKey, {
  auth: {
    storage: AsyncStorage,
    autoRefreshToken: true,
    persistSession: true,
    detectSessionInUrl: true, // Important pour OAuth sur web
  },
});
