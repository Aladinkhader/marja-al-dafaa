
import 'package:supabase_flutter/supabase_flutter.dart';

import '../config/app_config.dart';

class SupabaseService {
  SupabaseService._();

  static Future<void> initialize() async {
    if (!AppConfig.isSupabaseConfigured) {
      return;
    }

    await Supabase.initialize(
      url: AppConfig.supabaseUrl,
      anonKey: AppConfig.supabaseAnonKey,
    );
  }

  static SupabaseClient get client {
    if (!AppConfig.isSupabaseConfigured) {
      throw StateError(
        'Supabase is not configured. '
        'Provide SUPABASE_URL and SUPABASE_ANON_KEY.',
      );
    }

    return Supabase.instance.client;
  }

  static bool get isSignedIn {
    if (!AppConfig.isSupabaseConfigured) {
      return false;
    }

    return Supabase.instance.client.auth.currentUser != null;
  }

  static User? get currentUser {
    if (!AppConfig.isSupabaseConfigured) {
      return null;
    }

    return Supabase.instance.client.auth.currentUser;
  }
}
