import 'package:shared_preferences/shared_preferences.dart';

class ProgressRepository {
  static const _completedKey = 'completed_activity_ids_v1';
  static const _starsKey = 'earned_stars_v1';

  Future<Set<String>> completedActivityIds() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(_completedKey) ?? <String>[]).toSet();
  }

  Future<int> totalStars() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_starsKey) ?? 0;
  }

  Future<void> saveResult({required String activityId, required int stars}) async {
    final prefs = await SharedPreferences.getInstance();
    final completed = (prefs.getStringList(_completedKey) ?? <String>[]).toSet();
    final isNewCompletion = completed.add(activityId);
    await prefs.setStringList(_completedKey, completed.toList()..sort());
    if (isNewCompletion && stars > 0) {
      await prefs.setInt(_starsKey, (prefs.getInt(_starsKey) ?? 0) + stars);
    }
  }
}
