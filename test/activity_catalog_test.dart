import 'package:flutter_test/flutter_test.dart';
import 'package:ma_petite_ecole/domain/catalog/activity_catalog.dart';

void main() {
  group('ActivityCatalog', () {
    test('activity identifiers are unique', () {
      final ids = ActivityCatalog.activities.map((activity) => activity.id).toList();
      expect(ids.toSet().length, ids.length);
      expect(ids, isNotEmpty);
    });
    test('all questions have valid answer indexes', () {
      for (final activity in ActivityCatalog.activities) {
        expect(activity.questions, isNotEmpty);
        for (final question in activity.questions) {
          expect(question.choices, isNotEmpty);
          expect(question.correctIndex, inInclusiveRange(0, question.choices.length - 1));
        }
      }
    });
    test('finds activities by stable identifier', () {
      expect(ActivityCatalog.byId('colors-01')?.title, 'Les couleurs autour de moi');
    });
  });
}
