import 'package:supabase_flutter/supabase_flutter.dart';

import '../core/backend/supabase_bootstrap.dart';

class ChildProfile {
  const ChildProfile({
    required this.id,
    required this.displayName,
    required this.level,
    required this.createdAt,
  });

  final String id;
  final String displayName;
  final String level;
  final DateTime createdAt;

  factory ChildProfile.fromMap(Map<String, dynamic> map) {
    return ChildProfile(
      id: map['id'] as String,
      displayName: map['display_name'] as String,
      level: map['level'] as String,
      createdAt: DateTime.parse(map['created_at'] as String),
    );
  }
}

class ChildrenRepository {
  SupabaseClient get _client => SupabaseBootstrap.client;

  Future<List<ChildProfile>> listMine() async {
    final rows = await _client
        .from('children')
        .select('id, display_name, level, created_at')
        .order('created_at', ascending: false);
    return rows
        .map((row) => ChildProfile.fromMap(row))
        .toList(growable: false);
  }

  Future<ChildProfile> create({
    required String displayName,
    required String level,
  }) async {
    final user = _client.auth.currentUser;
    if (user == null) {
      throw StateError('A parent must be signed in to create a child profile.');
    }

    final row = await _client
        .from('children')
        .insert({
          'parent_id': user.id,
          'display_name': displayName.trim(),
          'level': level,
        })
        .select('id, display_name, level, created_at')
        .single();

    return ChildProfile.fromMap(row);
  }
}
