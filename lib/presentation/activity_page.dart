import 'package:flutter/material.dart';
import '../data/progress_repository.dart';
import '../domain/models/learning_activity.dart';
import '../services/speech_service.dart';

class ActivityPage extends StatefulWidget {
  const ActivityPage({required this.activity, required this.progressRepository, super.key});
  final LearningActivity activity;
  final ProgressRepository progressRepository;
  @override
  State<ActivityPage> createState() => _ActivityPageState();
}

class _ActivityPageState extends State<ActivityPage> {
  int _questionIndex = 0;
  int? _selectedIndex;
  bool _answered = false;
  bool _saving = false;
  int _correctAnswers = 0;
  final _speech = SpeechService();

  @override
  void dispose() {
    _speech.dispose();
    super.dispose();
  }

  Future<void> _speakQuestion() async {
    final spoken = await _speech.speak(_question.prompt);
    if (!spoken && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'La voix française n’est pas disponible sur cet appareil. '
            'Tu peux continuer avec les consignes affichées.',
          ),
        ),
      );
    }
  }
  ActivityQuestion get _question => widget.activity.questions[_questionIndex];
  bool get _isLast => _questionIndex == widget.activity.questions.length - 1;

  void _answer(int index) {
    if (_answered) return;
    setState(() { _selectedIndex = index; _answered = true; if (index == _question.correctIndex) _correctAnswers++; });
  }

  Future<void> _next() async {
    if (!_answered || _saving) return;
    if (!_isLast) {
      setState(() { _questionIndex++; _selectedIndex = null; _answered = false; });
      return;
    }
    setState(() => _saving = true);
    final ratio = _correctAnswers / widget.activity.questions.length;
    final stars = ratio >= 0.8 ? 3 : ratio >= 0.5 ? 2 : 1;
    await widget.progressRepository.saveResult(activityId: widget.activity.id, stars: stars);
    if (!mounted) return;
    setState(() => _saving = false);
    await showDialog<void>(context: context, barrierDismissible: false, builder: (dialogContext) => AlertDialog(
      title: const Text('Bravo, petit explorateur ! 🎉'),
      content: Column(mainAxisSize: MainAxisSize.min, children: [
        Text('Tu as obtenu $_correctAnswers bonne(s) réponse(s) sur ${widget.activity.questions.length}.'),
        const SizedBox(height: 12),
        Text('⭐' * stars, style: const TextStyle(fontSize: 30)),
        const SizedBox(height: 8),
        const Text('Continue à apprendre et à t’amuser !'),
      ]),
      actions: [FilledButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('Terminer'))],
    ));
    if (mounted) Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final progress = (_questionIndex + 1) / widget.activity.questions.length;
    return Scaffold(
      appBar: AppBar(title: Text(widget.activity.title), actions: [IconButton(tooltip: 'Écouter la consigne', onPressed: _speakQuestion, icon: const Icon(Icons.volume_up_rounded))]),
      body: SafeArea(child: Padding(padding: const EdgeInsets.all(20), child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ClipRRect(borderRadius: BorderRadius.circular(20), child: LinearProgressIndicator(value: progress, minHeight: 10)),
          const SizedBox(height: 12),
          Text('Question ${_questionIndex + 1} sur ${widget.activity.questions.length}', textAlign: TextAlign.center),
          const Spacer(),
          Text(_question.prompt, textAlign: TextAlign.center, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 28),
          ...List.generate(_question.choices.length, (index) {
            final isSelected = _selectedIndex == index;
            final isCorrect = _question.correctIndex == index;
            Color? background;
            if (_answered && isCorrect) background = const Color(0xFFDDF3E4);
            if (_answered && isSelected && !isCorrect) background = const Color(0xFFFFE4E4);
            return Padding(padding: const EdgeInsets.only(bottom: 12), child: SizedBox(height: 62, child: OutlinedButton(
              style: OutlinedButton.styleFrom(backgroundColor: background, side: BorderSide(color: isSelected ? Theme.of(context).colorScheme.primary : const Color(0xFFE0E7E2), width: isSelected ? 2 : 1), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18))),
              onPressed: _answered ? null : () => _answer(index),
              child: Text(_question.choices[index], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
            )));
          }),
          if (_answered) Padding(padding: const EdgeInsets.symmetric(vertical: 8), child: Text(
            _selectedIndex == _question.correctIndex ? 'Excellent ! C’est la bonne réponse. 🌟' : 'On apprend en essayant ! La bonne réponse est : ${_question.choices[_question.correctIndex]}.',
            textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w700))),
          const Spacer(),
          FilledButton(onPressed: !_answered || _saving ? null : _next, child: Padding(padding: const EdgeInsets.all(14), child: Text(_saving ? 'Enregistrement…' : _isLast ? 'Voir mon résultat' : 'Continuer'))),
        ],
      ))),
    );
  }
}
