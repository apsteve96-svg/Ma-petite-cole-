import 'package:supabase_flutter/supabase_flutter.dart';

/// Reads only the public project URL and publishable key at build time.
/// Never put a Supabase secret/service-role key in the Android application.
class SupabaseBootstrap {
  SupabaseBootstrap._();

  static const projectUrl = String.fromEnvironment('SUPABASE_URL');
  static const publishableKey = String.fromEnvironment('SUPABASE_PUBLISHABLE_KEY');

  static bool get isConfigured =>
      projectUrl.startsWith('https://') &&
      projectUrl.endsWith('.supabase.co') &&
      (publishableKey.startsWith('sb_publishable_') ||
          publishableKey.startsWith('eyJ'));

  static Future<void> initialize() async {
    if (!isConfigured) {
      throw StateError(
        'Supabase is not configured. Provide SUPABASE_URL and '
        'SUPABASE_PUBLISHABLE_KEY at build time.',
      );
    }

    await Supabase.initialize(
      url: projectUrl,
      publishableKey: publishableKey,
      debug: false,
    );
  }

  static SupabaseClient get client {
    if (!isConfigured) {
      throw StateError('Supabase backend is not configured.');
    }
    return Supabase.instance.client;
  }
}
