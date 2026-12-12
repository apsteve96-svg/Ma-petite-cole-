import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class ProgressRepository {
  static const _completedKey = 'completed_activity_ids_v1';
  static const _starsByActivityKey = 'stars_by_activity_v1';

  Future<Set<String>> completedActivityIds() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(_completedKey) ?? <String>[]).toSet();
  }

  Future<int> totalStars() async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = prefs.getString(_starsByActivityKey);
    if (encoded == null) return 0;
    final decoded = jsonDecode(encoded);
    if (decoded is! Map<String, dynamic>) return 0;
    return decoded.values.fold<int>(0, (total, value) {
      return total + (value is int ? value : 0);
    });
  }

  Future<void> saveResult({required String activityId, required int stars}) async {
    if (stars < 0 || stars > 3) {
      throw ArgumentError.value(stars, 'stars', 'Must be between 0 and 3.');
    }
    final prefs = await SharedPreferences.getInstance();
    final completed = (prefs.getStringList(_completedKey) ?? <String>[]).toSet();
    completed.add(activityId);
    await prefs.setStringList(_completedKey, completed.toList()..sort());

    final encoded = prefs.getString(_starsByActivityKey);
    final raw = encoded == null ? <String, dynamic>{} : jsonDecode(encoded);
    final bestScores = raw is Map<String, dynamic>
        ? raw
        : <String, dynamic>{};
    final previous = bestScores[activityId];
    final previousStars = previous is int ? previous : 0;
    if (stars > previousStars) {
      bestScores[activityId] = stars;
      await prefs.setString(_starsByActivityKey, jsonEncode(bestScores));
    }
  }
}
