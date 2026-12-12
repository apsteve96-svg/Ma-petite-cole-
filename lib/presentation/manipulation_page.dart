import 'package:flutter/material.dart';
import 'learning_illustration.dart';
import '../services/speech_service.dart';
class ManipulationPage extends StatefulWidget {
  const ManipulationPage({super.key});
  @override State<ManipulationPage> createState() => _ManipulationPageState();
}
class _SortItem {
  const _SortItem(this.id, this.label, this.art, this.group);
  final String id, label, art, group;
}
class _SortRound {
  const _SortRound(this.title, this.instruction, this.left, this.right, this.items);
  final String title, instruction, left, right;
  final List<_SortItem> items;
}
class _ManipulationPageState extends State<ManipulationPage> {
  static const _rounds = <_SortRound>[
    _SortRound('Les fruits et les animaux', 'Fais glisser chaque image dans la bonne famille.', 'Les fruits', 'Les animaux', [
      _SortItem('mango','Mangue','mango','A'), _SortItem('banana','Banane','banana','A'), _SortItem('apple','Pomme','apple','A'),
      _SortItem('cat','Chat','cat','B'), _SortItem('cow','Vache','cow','B'), _SortItem('fish','Poisson','fish','B'),
    ]),
    _SortRound('Les transports', 'Range les moyens de transport selon leur milieu.', 'Sur la route', 'Air ou eau', [
      _SortItem('bus','Bus','vehicle-bus','A'), _SortItem('car','Voiture','vehicle-car','A'), _SortItem('bike','Vélo','vehicle-bike','A'),
      _SortItem('plane','Avion','airplane','B'), _SortItem('boat','Bateau','boat','B'), _SortItem('cloud','Nuage','weather-cloud','B'),
    ]),
    _SortRound('École ou maison ?', 'Place chaque image dans le lieu où on la trouve.', 'À l’école', 'À la maison', [
      _SortItem('book','Livre','book','A'), _SortItem('school','École','school','A'), _SortItem('letters','Lettres','letter-a','A'),
      _SortItem('brush','Brosse à dents','toothbrush','B'), _SortItem('plate','Assiette','plate','B'), _SortItem('bath','Bain','bath','B'),
    ]),
  ];
  final _speech = SpeechService();
  final Set<String> _sorted = <String>{};
  int _roundIndex = 0;
  String? _feedback;
  bool _finished = false;
  _SortRound get _round => _rounds[_roundIndex];
  @override void initState() { super.initState(); WidgetsBinding.instance.addPostFrameCallback((_) => _say(_round.instruction)); }
  @override void dispose() { _speech.dispose(); super.dispose(); }
  Future<void> _say(String text) async { await _speech.speak(text); }
  void _drop(String id, String group) {
    if (_sorted.contains(id) || _finished) return;
    final item = _round.items.firstWhere((element) => element.id == id);
    if (item.group != group) {
      setState(() => _feedback = 'Essaie encore. Observe bien l’image !');
      _say('Ce n’est pas grave. Regarde encore et essaie une autre famille.');
      return;
    }
    setState(() { _sorted.add(id); _feedback = 'Bravo ! ${item.label} est bien rangé.'; });
    _say('Bravo ! ${item.label} est bien rangé. Tu observes très bien !');
    if (_sorted.length == _round.items.length) _say('Magnifique ! Toutes les images sont bien rangées. Tu peux passer à la suite.');
  }
  void _next() {
    if (_roundIndex == _rounds.length - 1) {
      setState(() { _finished = true; _feedback = 'Tu as terminé les trois ateliers !'; });
      _say('Félicitations Lucia ! Tu as terminé les trois ateliers. Bravo pour ton travail !');
      return;
    }
    setState(() { _roundIndex++; _sorted.clear(); _feedback = null; });
    _say(_round.instruction);
  }
  Widget _zone(String group, String label, Color color) {
    return Expanded(child: DragTarget<String>(
      onWillAcceptWithDetails: (details) => !_sorted.contains(details.data),
      onAcceptWithDetails: (details) => _drop(details.data, group),
      builder: (context, candidates, rejected) => AnimatedContainer(
        duration: const Duration(milliseconds: 180), height: 112, padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(color: color.withValues(alpha: candidates.isNotEmpty ? .3 : .12), border: Border.all(color: color, width: candidates.isNotEmpty ? 3 : 1.5), borderRadius: BorderRadius.circular(18)),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(group == 'A' ? Icons.category_rounded : Icons.inventory_2_rounded, color: color, size: 25),
          const SizedBox(height: 5),
          Text(label, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 13)),
          const Text('Dépose ici', style: TextStyle(fontSize: 10, color: Color(0xFF68736E))),
        ]),
      ),
    ));
  }
  Widget _card(_SortItem item, {bool dragging = false}) => Container(
    width: 100, height: 112, padding: const EdgeInsets.all(7),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(17), border: Border.all(color: const Color(0xFFDCE5DF), width: 1.5), boxShadow: dragging ? const [BoxShadow(color: Color(0x33000000), blurRadius: 10)] : null),
    child: Column(children: [Expanded(child: LearningIllustration(name: item.art, height: 72)), Text(item.label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800))]),
  );
  @override Widget build(BuildContext context) {
    final progress = _sorted.length / _round.items.length;
    return Scaffold(
      appBar: AppBar(title: const Text('Atelier de manipulation'), actions: [IconButton(tooltip: 'Réécouter la consigne', onPressed: () => _say(_round.instruction), icon: const Icon(Icons.volume_up_rounded))]),
      body: SafeArea(child: ListView(padding: const EdgeInsets.all(18), children: [
        Text('Atelier ${_roundIndex + 1} sur ${_rounds.length}', style: const TextStyle(color: Color(0xFF287C72), fontWeight: FontWeight.w900)),
        const SizedBox(height: 8),
        ClipRRect(borderRadius: BorderRadius.circular(20), child: LinearProgressIndicator(value: _finished ? 1 : progress, minHeight: 10)),
        const SizedBox(height: 16),
        Text(_finished ? 'Mission réussie !' : _round.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
        const SizedBox(height: 8),
        Text(_finished ? 'Tu as terminé tous les tris. Bravo !' : _round.instruction, style: const TextStyle(fontSize: 15, height: 1.4)),
        if (!_finished) ...[
          const SizedBox(height: 18),
          Row(children: [_zone('A', _round.left, const Color(0xFF287C72)), const SizedBox(width: 10), _zone('B', _round.right, const Color(0xFFB97826))]),
          const SizedBox(height: 20),
          const Text('PRENDS UNE IMAGE ET DÉPLACE-LA', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w900, letterSpacing: .7)),
          const SizedBox(height: 10),
          Wrap(spacing: 10, runSpacing: 10, children: _round.items.where((item) => !_sorted.contains(item.id)).map((item) => Draggable<String>(
            data: item.id, feedback: Material(color: Colors.transparent, child: _card(item, dragging: true)),
            childWhenDragging: Opacity(opacity: .25, child: _card(item)), child: _card(item),
          )).toList()),
          const SizedBox(height: 14),
          Text('${_sorted.length} image(s) rangée(s) sur ${_round.items.length}', textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w800)),
          if (_feedback != null) Padding(padding: const EdgeInsets.only(top: 12), child: Text(_feedback!, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w800, color: Color(0xFF287C72)))),
          if (_sorted.length == _round.items.length) Padding(padding: const EdgeInsets.only(top: 16), child: FilledButton.icon(onPressed: _next, icon: const Icon(Icons.arrow_forward_rounded), label: Text(_roundIndex == _rounds.length - 1 ? 'Terminer les ateliers' : 'Atelier suivant'))),
        ] else ...[
          const SizedBox(height: 24), const Icon(Icons.emoji_events_rounded, size: 92, color: Color(0xFFE5A52B)), const SizedBox(height: 16),
          FilledButton(onPressed: () => Navigator.pop(context), child: const Text('Retour aux activités')),
        ],
      ])),
    );
  }
}
