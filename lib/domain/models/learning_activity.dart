class ActivityQuestion {
  const ActivityQuestion({required this.prompt, required this.choices, required this.correctIndex, this.explanation, this.illustration});
  final String prompt;
  final List<String> choices;
  final int correctIndex;
  final String? explanation;
  final String? illustration;
}

class LearningActivity {
  const LearningActivity({required this.id, required this.title, required this.subtitle, required this.domain, required this.emoji, required this.colorValue, required this.questions});
  final String id;
  final String title;
  final String subtitle;
  final String domain;
  final String emoji;
  final int colorValue;
  final List<ActivityQuestion> questions;
}
