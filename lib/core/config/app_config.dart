
class AppConfig {
  AppConfig._();

  static const String appName = 'مرجع الدفعة';

  static const String appVersion = '1.0.0';

  static const String supabaseUrl = String.fromEnvironment(
    'SUPABASE_URL',
    defaultValue: '',
  );

  static const String supabaseAnonKey = String.fromEnvironment(
    'SUPABASE_ANON_KEY',
    defaultValue: '',
  );

  static const String storageBucket = 'marja-al-dafaa-files';

  static const int maxFileSizeInBytes = 50 * 1024 * 1024;

  static bool get isSupabaseConfigured {
    return supabaseUrl.isNotEmpty && supabaseAnonKey.isNotEmpty;
  }
}
