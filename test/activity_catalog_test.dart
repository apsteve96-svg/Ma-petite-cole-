import 'package:flutter_test/flutter_test.dart';
import 'package:ma_petite_ecole/domain/catalog/activity_catalog.dart';
import 'package:ma_petite_ecole/presentation/learning_illustration.dart';

void main() {
  group('ActivityCatalog', () {
    test('catalog contains the expanded learning programme', () {\n      expect(ActivityCatalog.activities.length, greaterThanOrEqualTo(21));\n      expect(ActivityCatalog.activities.fold<int>(0, (sum, activity) => sum + activity.questions.length), greaterThanOrEqualTo(63));\n      expect(ActivityCatalog.byId('story-garden-01')?.questions.every((question) => question.story != null), isTrue);\n    });\n    test('activity identifiers are unique', () {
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
    test('all visual answer choices have a bundled illustration', () {
      for (final activity in ActivityCatalog.activities) {
        for (final question in activity.questions) {
          final visuals = question.choiceIllustrations;
          if (visuals == null) continue;
          expect(visuals.length, question.choices.length, reason: question.prompt);
          for (final visual in visuals) {
            expect(LearningIllustration.hasIllustration(visual), isTrue, reason: 'Missing illustration: $visual');
          }
        }
      }
    });
    test('finds activities by stable identifier', () {
      expect(ActivityCatalog.byId('colors-01')?.title, 'Les couleurs autour de moi');
    });
  });
}
