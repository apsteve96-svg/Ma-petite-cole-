import 'package:supabase_flutter/supabase_flutter.dart';

import '../core/backend/supabase_bootstrap.dart';

/// Cloud progress is scoped to a child. RLS verifies that the signed-in
/// parent owns that child before any read or write is accepted.
class CloudProgressRepository {
  SupabaseClient get _client => SupabaseBootstrap.client;

  Future<void> saveBestResult({
    required String childId,
    required String activityId,
    required int score,
    required int stars,
  }) async {
    if (score < 0 || score > 100) {
      throw ArgumentError.value(score, 'score', 'Must be between 0 and 100.');
    }
    if (stars < 0 || stars > 3) {
      throw ArgumentError.value(stars, 'stars', 'Must be between 0 and 3.');
    }

    final existing = await _client
        .from('learning_progress')
        .select('best_score, stars')
        .eq('child_id', childId)
        .eq('activity_id', activityId)
        .maybeSingle();

    final previousScore = existing?['best_score'] as int? ?? 0;
    final previousStars = existing?['stars'] as int? ?? 0;

    await _client.from('learning_progress').upsert(
      {
        'child_id': childId,
        'activity_id': activityId,
        'best_score': score > previousScore ? score : previousScore,
        'stars': stars > previousStars ? stars : previousStars,
        'completed_at': DateTime.now().toUtc().toIso8601String(),
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      },
      onConflict: 'child_id,activity_id',
    );
  }

  Future<List<Map<String, dynamic>>> listForChild(String childId) async {
    final rows = await _client
        .from('learning_progress')
        .select('activity_id, best_score, stars, completed_at, updated_at')
        .eq('child_id', childId)
        .order('updated_at', ascending: false);
    return rows;
  }
}
