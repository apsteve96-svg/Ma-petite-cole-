import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ma_petite_ecole/data/progress_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('ProgressRepository', () {
    test('starts with no completed activities or stars', () async {
      final repository = ProgressRepository();
      expect(await repository.completedActivityIds(), isEmpty);
      expect(await repository.totalStars(), 0);
    });

    test('stores completion and best score without duplicating stars', () async {
      final repository = ProgressRepository();
      await repository.saveResult(activityId: 'colors-01', stars: 1);
      await repository.saveResult(activityId: 'colors-01', stars: 3);
      await repository.saveResult(activityId: 'counting-01', stars: 2);

      expect(await repository.completedActivityIds(), {'colors-01', 'counting-01'});
      expect(await repository.totalStars(), 5);
    });

    test('rejects a score outside the star range', () async {
      final repository = ProgressRepository();
      expect(
        () async => repository.saveResult(activityId: 'colors-01', stars: 4),
        throwsArgumentError,
      );
    });

    test('exports and restores progress without losing best stars', () async {
      final repository = ProgressRepository();
      await repository.saveResult(activityId: 'colors-01', stars: 3);
      await repository.saveResult(activityId: 'counting-01', stars: 2);
      final backup = await repository.exportBackup();

      SharedPreferences.setMockInitialValues({});
      final restored = ProgressRepository();
      await restored.importBackup(backup);

      expect(
        await restored.completedActivityIds(),
        {'colors-01', 'counting-01'},
      );
      expect(await restored.totalStars(), 5);
    });

    test('rejects an invalid backup without changing existing progress', () async {
      final repository = ProgressRepository();
      await repository.saveResult(activityId: 'colors-01', stars: 2);

      expect(
        () => repository.importBackup('{"format":"wrong","version":1}'),
        throwsFormatException,
      );

      expect(await repository.completedActivityIds(), {'colors-01'});
      expect(await repository.totalStars(), 2);
    });

    test('rejects star values outside the supported range', () async {
      final repository = ProgressRepository();
      const invalidBackup = '''
        {
          "format": "ma-petite-ecole-progress",
          "version": 1,
          "completedActivityIds": ["colors-01"],
          "starsByActivity": {"colors-01": 9}
        }
      ''';

      expect(
        () => repository.importBackup(invalidBackup),
        throwsFormatException,
      );
      expect(await repository.completedActivityIds(), isEmpty);
    });
  });
}
