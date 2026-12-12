import 'package:flutter_test/flutter_test.dart';
import 'package:ma_petite_ecole/domain/catalog/activity_catalog.dart';
import 'package:ma_petite_ecole/presentation/learning_illustration.dart';

void main() {
  group('ActivityCatalog', () {
    test('catalog contains the expanded learning programme', () {
      expect(ActivityCatalog.activities.length, greaterThanOrEqualTo(24));
      expect(ActivityCatalog.activities.fold<int>(0, (sum, activity) => sum + activity.questions.length), greaterThanOrEqualTo(72));
      expect(ActivityCatalog.byId('story-garden-01')?.questions.every((question) => question.story != null), isTrue);
    });
    test('new alphabet and story lessons are present', () {
      expect(ActivityCatalog.byId('alphabet-03'), isNotNull);
      expect(ActivityCatalog.byId('story-market-01')?.questions.first.story, contains('marché'));
      expect(ActivityCatalog.byId('story-rain-01')?.questions.first.story, contains('Amina'));
    });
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
    test('every question has an illustration', () {
      for (final activity in ActivityCatalog.activities) {
        for (final question in activity.questions) {
          expect(question.illustration, isNotNull, reason: 'Missing main illustration: ${activity.id} — ${question.prompt}');
        }
      }
    });
    test('every question illustration is bundled', () {
      for (final activity in ActivityCatalog.activities) {
        for (final question in activity.questions) {
          final illustration = question.illustration;
          if (illustration != null) {
            expect(
              LearningIllustration.hasIllustration(illustration),
              isTrue,
              reason: 'Missing question illustration: ${activity.id} — ${question.prompt} ($illustration)',
            );
          }
        }
      }
    });
    test('every answer choice has its own bundled illustration', () {
      for (final activity in ActivityCatalog.activities) {
        for (final question in activity.questions) {
          expect(
            question.choiceIllustrations,
            isNotNull,
            reason: 'Answer choices need illustrations: ${activity.id} — ${question.prompt}',
          );
          expect(question.choiceIllustrations!.length, question.choices.length, reason: question.prompt);
        }
      }
    });
    test('finds activities by stable identifier', () {
      expect(ActivityCatalog.byId('colors-01')?.title, 'Les couleurs autour de moi');
    });
  });
}
