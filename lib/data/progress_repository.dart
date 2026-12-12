import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class ProgressRepository {
  static const _completedKey = 'completed_activity_ids_v1';
  static const _starsByActivityKey = 'stars_by_activity_v1';
  static const _backupVersion = 1;
  static const _maxActivitiesInBackup = 500;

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
    if (activityId.trim().isEmpty) {
      throw ArgumentError.value(activityId, 'activityId', 'Must not be empty.');
    }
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

  /// Creates a portable JSON backup without sending progress off the device.
  Future<String> exportBackup() async {
    final prefs = await SharedPreferences.getInstance();
    final completed = (prefs.getStringList(_completedKey) ?? <String>[])
      ..sort();
    final encoded = prefs.getString(_starsByActivityKey);
    final raw = encoded == null ? <String, dynamic>{} : jsonDecode(encoded);
    final stars = raw is Map<String, dynamic>
        ? Map<String, dynamic>.from(raw)
        : <String, dynamic>{};

    return const JsonEncoder.withIndent('  ').convert({
      'format': 'ma-petite-ecole-progress',
      'version': _backupVersion,
      'exportedAt': DateTime.now().toUtc().toIso8601String(),
      'completedActivityIds': completed,
      'starsByActivity': stars,
    });
  }

  /// Validates the entire backup before replacing the local progress.
  Future<void> importBackup(String source) async {
    final dynamic decoded;
    try {
      decoded = jsonDecode(source);
    } on FormatException {
      throw const FormatException('Le fichier de sauvegarde n’est pas un JSON valide.');
    }

    if (decoded is! Map<String, dynamic> ||
        decoded['format'] != 'ma-petite-ecole-progress' ||
        decoded['version'] != _backupVersion) {
      throw const FormatException('Format ou version de sauvegarde non reconnu.');
    }

    final rawCompleted = decoded['completedActivityIds'];
    final rawStars = decoded['starsByActivity'];
    if (rawCompleted is! List || rawStars is! Map) {
      throw const FormatException('La sauvegarde ne contient pas les progrès attendus.');
    }
    if (rawCompleted.length > _maxActivitiesInBackup ||
        rawStars.length > _maxActivitiesInBackup) {
      throw const FormatException('La sauvegarde contient trop d’activités.');
    }

    final completed = <String>{};
    for (final value in rawCompleted) {
      if (value is! String || value.trim().isEmpty || value.length > 100) {
        throw const FormatException('Identifiant d’activité invalide dans la sauvegarde.');
      }
      completed.add(value);
    }

    final stars = <String, int>{};
    for (final entry in rawStars.entries) {
      final id = entry.key;
      final value = entry.value;
      if (id is! String ||
          id.trim().isEmpty ||
          id.length > 100 ||
          value is! int ||
          value < 0 ||
          value > 3 ||
          !completed.contains(id)) {
        throw const FormatException('Résultat invalide dans la sauvegarde.');
      }
      stars[id] = value;
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_completedKey, completed.toList()..sort());
    await prefs.setString(_starsByActivityKey, jsonEncode(stars));
  }
}
