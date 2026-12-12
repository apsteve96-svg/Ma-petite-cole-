import 'package:flutter/material.dart';
import '../data/progress_repository.dart';
import '../domain/models/learning_activity.dart';
import '../services/speech_service.dart';
import 'learning_illustration.dart';

class ActivityPage extends StatefulWidget {
  const ActivityPage({required this.activity, required this.progressRepository, super.key});
  final LearningActivity activity;
  final ProgressRepository progressRepository;
  @override State<ActivityPage> createState() => _ActivityPageState();
}

class _ActivityPageState extends State<ActivityPage> {
  int _questionIndex = 0;
  int? _selectedIndex;
  bool _answered = false, _saving = false, _voiceWarningShown = false;
  int _correctAnswers = 0;
  final _speech = SpeechService();
  ActivityQuestion get _question => widget.activity.questions[_questionIndex];
  bool get _isLast => _questionIndex == widget.activity.questions.length - 1;

  @override void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _speakQuestion());
  }
  @override void dispose() { _speech.dispose(); super.dispose(); }

  Future<void> _speakText(String value) async {
    final ok = await _speech.speak(value);
    if (!ok && mounted && !_voiceWarningShown) {
      _voiceWarningShown = true;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('La voix française n’est pas disponible. Active une voix française dans les paramètres de synthèse vocale Android.')));
    }
  }
  Future<void> _speakQuestion() {
    final choices = _question.choices.asMap().entries.map((entry) => 'Choix ${entry.key + 1} : ${entry.value}.').join(' ');
    final story = _questionIndex == 0 ? '${_question.story ?? ''} ' : '';
    return _speakText('$story${_question.prompt} $choices');
  }

  Future<void> _answer(int index) async {
    if (_answered) return;
    final correct = index == _question.correctIndex;
    setState(() { _selectedIndex = index; _answered = true; if (correct) _correctAnswers++; });
    if (correct) {
      await _speakText(_question.explanation ?? 'Bravo Lucia ! Très bonne réponse. Tu as bien observé !');
    } else {
      await _speakText('Ce n’est pas grave, Lucia. On apprend en essayant. La bonne réponse est ' + _question.choices[_question.correctIndex] + '. ' + (_question.explanation ?? 'Regarde bien la bonne réponse. Tu vas y arriver !'));
    }
  }

  Future<void> _next() async {
    if (!_answered || _saving) return;
    if (!_isLast) {
      setState(() { _questionIndex++; _selectedIndex = null; _answered = false; });
      await _speakQuestion();
      return;
    }
    setState(() => _saving = true);
    final ratio = _correctAnswers / widget.activity.questions.length;
    final stars = ratio >= 0.8 ? 3 : ratio >= 0.5 ? 2 : 1;
    await widget.progressRepository.saveResult(activityId: widget.activity.id, stars: stars);
    if (!mounted) return;
    setState(() => _saving = false);
    await _speakText('Félicitations Lucia ! Tu as terminé cette activité. Tu peux être fière de toi !');
    if (!mounted) return;
    await showDialog<void>(context: context, barrierDismissible: false, builder: (dialogContext) => AlertDialog(
      title: const Text('Bravo, petit explorateur ! 🎉'),
      content: Column(mainAxisSize: MainAxisSize.min, children: [
        Text('Tu as obtenu ' + _correctAnswers.toString() + ' bonne(s) réponse(s) sur ' + widget.activity.questions.length.toString() + '.'),
        const SizedBox(height: 12), Text('⭐' * stars, style: const TextStyle(fontSize: 30)),
        const SizedBox(height: 8), const Text('Continue à apprendre et à t’amuser !'),
      ]),
      actions: [FilledButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('Terminer'))],
    ));
    if (mounted) Navigator.pop(context, true);
  }

  @override Widget build(BuildContext context) {
    final progress = (_questionIndex + 1) / widget.activity.questions.length;
    return Scaffold(
      appBar: AppBar(title: Text(widget.activity.title), actions: [IconButton(tooltip: 'Écouter la consigne', onPressed: _speakQuestion, icon: const Icon(Icons.volume_up_rounded))]),
      body: SafeArea(child: Padding(padding: const EdgeInsets.fromLTRB(18, 12, 18, 16), child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        ClipRRect(borderRadius: BorderRadius.circular(20), child: LinearProgressIndicator(value: progress, minHeight: 10)),
        const SizedBox(height: 8), Text('Question ' + (_questionIndex + 1).toString() + ' sur ' + widget.activity.questions.length.toString(), textAlign: TextAlign.center),
        const SizedBox(height: 8),
        Expanded(child: SingleChildScrollView(child: Column(children: [
          if (_question.story != null) ...[\n            Container(margin: const EdgeInsets.only(bottom: 12), padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: const Color(0xFFEAF5E9), borderRadius: BorderRadius.circular(20)), child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [const Icon(Icons.auto_stories_rounded, color: Color(0xFF287C72), size: 26), const SizedBox(width: 10), Expanded(child: Text(_question.story!, style: const TextStyle(fontSize: 15, height: 1.5, fontWeight: FontWeight.w600)))])),\n          ],\n          LearningIllustration(name: _question.illustration),
          const SizedBox(height: 12),
          Text(_question.prompt, textAlign: TextAlign.center, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 18),
          if (_question.choiceIllustrations != null && _question.choiceIllustrations!.length == _question.choices.length) ...[
            GridView.count(
              crossAxisCount: 3, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 10, mainAxisSpacing: 10, childAspectRatio: 0.72,
              children: List.generate(_question.choices.length, (index) {
                final selected = _selectedIndex == index;
                final correct = _question.correctIndex == index;
                final reveal = _answered && correct;
                final wrong = _answered && selected && !correct;
                final color = reveal ? const Color(0xFFDDF3E4) : wrong ? const Color(0xFFFFE4E4) : Colors.white;
                return AnimatedContainer(duration: const Duration(milliseconds: 250), decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(20), border: Border.all(color: reveal ? const Color(0xFF239653) : wrong ? Colors.red : const Color(0xFFDCE5DF), width: reveal || wrong ? 3 : 1)),
                  child: InkWell(borderRadius: BorderRadius.circular(20), onTap: _answered ? null : () => _answer(index), child: Padding(padding: const EdgeInsets.all(7), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Expanded(child: LearningIllustration(name: _question.choiceIllustrations![index], height: 112)),
                    const SizedBox(height: 4),
                    Text(_question.choices[index], textAlign: TextAlign.center, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w900)),
                    if (reveal) const Icon(Icons.check_circle, color: Color(0xFF239653), size: 25),
                    if (wrong) const Icon(Icons.refresh_rounded, color: Colors.red, size: 25),
                  ]))));
              }),
            ),
          ] else ...[
          ...List.generate(_question.choices.length, (index) {
            final selected = _selectedIndex == index, correct = _question.correctIndex == index;
            Color? background;
            if (_answered && correct) background = const Color(0xFFDDF3E4);
            if (_answered && selected && !correct) background = const Color(0xFFFFE4E4);
            return Padding(padding: const EdgeInsets.only(bottom: 10), child: SizedBox(height: 58, child: OutlinedButton(
              style: OutlinedButton.styleFrom(backgroundColor: background, side: BorderSide(color: selected ? Theme.of(context).colorScheme.primary : const Color(0xFFE0E7E2), width: selected ? 2 : 1), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18))),
              onPressed: _answered ? null : () => _answer(index),
              child: Text(_question.choices[index], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
            )));
          }),
          ],
          if (_answered) Padding(padding: const EdgeInsets.symmetric(vertical: 8), child: Text(
            _selectedIndex == _question.correctIndex ? 'Excellent Lucia ! C’est la bonne réponse. 🌟' : 'On apprend en essayant ! La bonne réponse est : ' + _question.choices[_question.correctIndex] + '.',
            textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w700))),
        ]))),
        const SizedBox(height: 8),
        FilledButton(onPressed: !_answered || _saving ? null : _next, child: Padding(padding: const EdgeInsets.all(14), child: Text(_saving ? 'Enregistrement…' : _isLast ? 'Voir mon résultat' : 'Continuer'))),
      ]))),
    );
  }
}