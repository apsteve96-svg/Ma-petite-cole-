import 'package:supabase_flutter/supabase_flutter.dart';

import '../core/backend/supabase_bootstrap.dart';

class ParentAuthRepository {
  SupabaseClient get _client => SupabaseBootstrap.client;

  User? get currentUser => _client.auth.currentUser;

  Stream<AuthState> get authChanges => _client.auth.onAuthStateChange;

  Future<void> signUp({
    required String email,
    required String password,
    required String fullName,
  }) async {
    final response = await _client.auth.signUp(
      email: email.trim(),
      password: password,
      data: {'full_name': fullName.trim()},
    );

    // Email confirmation may be required. In that case the profile is
    // created after the first successful sign-in, when an authenticated JWT exists.
    if (response.session != null && response.user != null) {
      await _ensureParentProfile(response.user!, fullName.trim());
    }
  }

  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    final response = await _client.auth.signInWithPassword(
      email: email.trim(),
      password: password,
    );
    final user = response.user;
    if (user != null) {
      final metadataName = user.userMetadata?['full_name'];
      await _ensureParentProfile(
        user,
        metadataName is String ? metadataName : '',
      );
    }
  }

  Future<void> signOut() => _client.auth.signOut();

  Future<void> _ensureParentProfile(User user, String fullName) async {
    final existing = await _client
        .from('profiles')
        .select('id')
        .eq('id', user.id)
        .maybeSingle();

    if (existing == null) {
      await _client.from('profiles').insert({
        'id': user.id,
        'full_name': fullName,
        'role': 'parent',
      });
    }
  }
}
