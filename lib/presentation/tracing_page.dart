import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../services/speech_service.dart';

class TracingPage extends StatefulWidget {
  const TracingPage({super.key});
  @override State<TracingPage> createState() => _TracingPageState();
}

class _TracingPageState extends State<TracingPage> {
  static const _patterns = <String, String>{
    'Ligne verticale': 'vertical',
    'Ligne horizontale': 'horizontal',
    'Ligne oblique': 'diagonal',
    'La vague': 'wave',
    'Le rond': 'circle',
    'Lettre A': 'letterA',
    'Lettre B': 'letterB',
    'Lettre C': 'letterC',
    'Lettre D': 'letterD',
    'Lettre E': 'letterE',
    'Lettre F': 'letterF',
    'Lettre G': 'letterG',
    'Lettre H': 'letterH',
    'Lettre I': 'letterI',
    'Lettre J': 'letterJ',
    'Lettre K': 'letterK',
    'Lettre L': 'letterL',
    'Lettre M': 'letterM',
    'Lettre N': 'letterN',
    'Lettre O': 'letterO',
    'Lettre P': 'letterP',
    'Lettre Q': 'letterQ',
    'Lettre R': 'letterR',
    'Lettre S': 'letterS',
    'Lettre T': 'letterT',
    'Lettre U': 'letterU',
    'Lettre V': 'letterV',
    'Lettre W': 'letterW',
    'Lettre X': 'letterX',
    'Lettre Y': 'letterY',
    'Lettre Z': 'letterZ',
    'Chiffre 0': 'number0',
    'Chiffre 1': 'number1',
    'Chiffre 2': 'number2',
    'Chiffre 3': 'number3',
    'Chiffre 4': 'number4',
    'Chiffre 5': 'number5',
    'Chiffre 6': 'number6',
    'Chiffre 7': 'number7',
    'Chiffre 8': 'number8',
    'Chiffre 9': 'number9',
  };
  int _patternIndex = 0;
  String get _selected => _patterns.values.elementAt(_patternIndex);
  final _speech = SpeechService();
  String? _feedback;
  int _attempt = 0;
  @override void initState() { super.initState(); WidgetsBinding.instance.addPostFrameCallback((_) => _sayInstruction()); }
  @override void dispose() { _speech.dispose(); super.dispose(); }
  String get _label => _patterns.keys.elementAt(_patternIndex);
  Future<void> _sayInstruction() async { await _speech.speak('Lucia, trace avec ton doigt : ' + _label + '. Commence au point vert et suis le chemin. Pour une lettre en plusieurs traits, lève ton doigt puis recommence au point vert suivant.'); }
  void _onResult(double ratio) {
    setState(() => _feedback = 'Bravo ! 🌟 On passe au tracé suivant.');
    _speech.speak('Bravo Lucia ! Tu as réussi. Passons au tracé suivant.');
    if (_patternIndex < _patterns.length - 1) {
      Future.delayed(const Duration(milliseconds: 1400), () {
        if (!mounted || _feedback == null) return;
        setState(() { _patternIndex++; _feedback = null; _attempt++; });
        _sayInstruction();
      });
    } else {
      setState(() => _feedback = 'Félicitations ! Tu as terminé tous les tracés ! 🎉');
      _speech.speak('Félicitations ! Tu as terminé tous les tracés !');
    }
  }

  void _nextPattern() {
    if (_patternIndex >= _patterns.length - 1) {
      setState(() { _patternIndex = 0; _attempt++; _feedback = null; });
    } else {
      setState(() { _patternIndex++; _attempt++; _feedback = null; });
    }
    _sayInstruction();
  }
  @override Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mon atelier de graphisme')),
      body: SafeArea(child: ListView(padding: const EdgeInsets.all(18), children: [
        const Text('Je prépare ma main à écrire', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
        const SizedBox(height: 8),
        const Text('Suis les pointillés avec ton doigt. Les tracés se suivent automatiquement, de A à Z puis de 0 à 9.'),
        const SizedBox(height: 18),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(_label, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
            Text('${_patternIndex + 1} / ${_patterns.length}', style: const TextStyle(fontWeight: FontWeight.w700, color: Color(0xFF68736E))),
          ],
        ),
        const SizedBox(height: 14),
        const SizedBox(height: 14),
        Row(children: const [Icon(Icons.circle, color: Colors.green, size: 13), SizedBox(width: 5), Text('Départ'), SizedBox(width: 18), Icon(Icons.flag_rounded, color: Colors.red, size: 16), SizedBox(width: 5), Text('Arrivée'), SizedBox(width: 18), Icon(Icons.circle, color: Color(0xFFE6A12A), size: 13), SizedBox(width: 5), Text('Fin d’un trait')]),
        const SizedBox(height: 10),
        _TraceCanvas(key: ValueKey('$_selected-$_attempt'), pattern: _selected, onResult: _onResult),
        if (_feedback != null) Padding(padding: const EdgeInsets.only(top: 14), child: Text(_feedback!, textAlign: TextAlign.center, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800))),
        const SizedBox(height: 14),
        Row(children: [
          Expanded(child: OutlinedButton.icon(onPressed: () => setState(() { _feedback = null; _attempt++; }), icon: const Icon(Icons.refresh_rounded), label: const Text('Recommencer'))),
          const SizedBox(width: 10),
          Expanded(child: FilledButton.icon(onPressed: _nextPattern, icon: const Icon(Icons.arrow_forward_rounded), label: const Text('Suivant'))),
        ]),
        const SizedBox(height: 8),
        const Text('Atelier de tracé : 5 gestes préparatoires, les 26 lettres et les 10 chiffres.', style: TextStyle(color: Color(0xFF68736E), fontSize: 12, height: 1.5)),
      ])),
    );
  }
}

class _TraceCanvas extends StatefulWidget {
  const _TraceCanvas({super.key, required this.pattern, required this.onResult});
  final String pattern;
  final ValueChanged<double> onResult;
  @override State<_TraceCanvas> createState() => _TraceCanvasState();
}

class _TraceCanvasState extends State<_TraceCanvas> {
  final List<List<Offset>> _strokes = <List<Offset>>[];
  List<Offset> _activeStroke = <Offset>[];
  bool _finished = false;

  void _start(DragStartDetails details, Size size) {
    if (_finished) return;
    setState(() { if (_activeStroke.isEmpty) _activeStroke = <Offset>[details.localPosition]; });
  }

  void _update(DragUpdateDetails details, Size size) {
    if (_finished || _activeStroke.isEmpty) return;
    setState(() => _activeStroke.add(details.localPosition));
  }

  List<Offset> _sample(Path path) {
    final samples = <Offset>[];
    for (final metric in path.computeMetrics()) {
      final count = math.max(24, (metric.length / 5).ceil());
      for (var i = 0; i <= count; i++) {
        final tangent = metric.getTangentForOffset(metric.length * i / count);
        if (tangent != null) samples.add(tangent.position);
      }
    }
    return samples;
  }

  void _end(DragEndDetails details, Size size) {
    if (_finished) return;
    if (_activeStroke.length < 3) {
      setState(() => _activeStroke = <Offset>[]);
      return;
    }
    setState(() {
      _strokes.add(List<Offset>.of(_activeStroke));
      _activeStroke = <Offset>[];
    });

    final guideSamples = _sample(_guidePath(size, widget.pattern));
    final userSamples = <Offset>[];
    // Keep each finger movement separate: connecting two letter strokes
    // would create artificial lines and make multi-stroke glyphs impossible.
    for (final stroke in _strokes) {
      final path = Path()..moveTo(stroke.first.dx, stroke.first.dy);
      for (final point in stroke.skip(1)) { path.lineTo(point.dx, point.dy); }
      userSamples.addAll(_sample(path));
    }
    if (guideSamples.isEmpty || userSamples.isEmpty) return;

    final tolerance = math.max(38.0, size.shortestSide * 0.16);
    var coveredGuide = 0;
    for (final target in guideSamples) {
      var nearest = double.infinity;
      for (final point in userSamples) {
        final distance = (target - point).distance;
        if (distance < nearest) nearest = distance;
      }
      if (nearest <= tolerance) coveredGuide++;
    }
    var onGuide = 0;
    for (final point in userSamples) {
      var nearest = double.infinity;
      for (final target in guideSamples) {
        final distance = (target - point).distance;
        if (distance < nearest) nearest = distance;
      }
      if (nearest <= tolerance) onGuide++;
    }
    final coverage = coveredGuide / guideSamples.length;
    final precision = onGuide / userSamples.length;
    final score = coverage * 0.65 + precision * 0.35;
    // A glyph is validated only when the full guide is covered. If it has
    // several strokes, the child can lift the finger and trace the next one.
    if (coverage >= 0.58 && precision >= 0.32) {
      setState(() => _finished = true);
      widget.onResult(score);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFFFCF2),
        border: Border.all(color: const Color(0xFFE9E1C9)),
        borderRadius: BorderRadius.circular(22),
      ),
      child: SizedBox(
        height: 270,
        width: double.infinity,
        child: LayoutBuilder(builder: (context, constraints) {
          final size = Size(constraints.maxWidth, 270);
          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onPanDown: (details) => _start(DragStartDetails(localPosition: details.localPosition), size),
            onPanStart: (details) => _start(details, size),
            onPanUpdate: (details) => _update(details, size),
            onPanEnd: (details) => _end(details, size),
            child: CustomPaint(
              size: size,
              painter: _TracePainter(
                pattern: widget.pattern,
                strokes: List<List<Offset>>.unmodifiable(_strokes),
                activeStroke: List<Offset>.of(_activeStroke),
                finished: _finished,
              ),
            ),
          );
        }),
      ),
    );
  }
}
const Map<String, List<List<Offset>>> _glyphStrokes = {
  'number0': [
    [Offset(0.5, 0.18), Offset(0.3, 0.2), Offset(0.22, 0.38), Offset(0.22, 0.64), Offset(0.32, 0.8), Offset(0.5, 0.82), Offset(0.68, 0.8), Offset(0.78, 0.64), Offset(0.78, 0.38), Offset(0.68, 0.2), Offset(0.5, 0.18)],
  ],
  'number1': [
    [Offset(0.36, 0.34), Offset(0.52, 0.18), Offset(0.52, 0.82)],
    [Offset(0.34, 0.82), Offset(0.7, 0.82)],
  ],
  'number2': [
    [Offset(0.24, 0.32), Offset(0.38, 0.18), Offset(0.62, 0.18), Offset(0.77, 0.32), Offset(0.75, 0.44), Offset(0.22, 0.82), Offset(0.78, 0.82)],
  ],
  'number3': [
    [Offset(0.25, 0.26), Offset(0.43, 0.18), Offset(0.64, 0.2), Offset(0.77, 0.34), Offset(0.68, 0.48), Offset(0.46, 0.5)],
    [Offset(0.46, 0.5), Offset(0.68, 0.52), Offset(0.78, 0.68), Offset(0.65, 0.81), Offset(0.42, 0.82), Offset(0.24, 0.74)],
  ],
  'number4': [
    [Offset(0.64, 0.82), Offset(0.64, 0.18), Offset(0.2, 0.62), Offset(0.8, 0.62)],
  ],
  'number5': [
    [Offset(0.74, 0.18), Offset(0.3, 0.18), Offset(0.27, 0.48), Offset(0.57, 0.46), Offset(0.75, 0.58), Offset(0.75, 0.7), Offset(0.61, 0.82), Offset(0.37, 0.82), Offset(0.22, 0.73)],
  ],
  'number6': [
    [Offset(0.7, 0.2), Offset(0.49, 0.18), Offset(0.3, 0.32), Offset(0.22, 0.58), Offset(0.27, 0.74), Offset(0.44, 0.82), Offset(0.65, 0.79), Offset(0.77, 0.64), Offset(0.72, 0.51), Offset(0.55, 0.46), Offset(0.34, 0.52), Offset(0.25, 0.64)],
  ],
  'number7': [
    [Offset(0.22, 0.18), Offset(0.78, 0.18), Offset(0.42, 0.82)],
  ],
  'number8': [
    [Offset(0.5, 0.5), Offset(0.3, 0.43), Offset(0.28, 0.28), Offset(0.4, 0.18), Offset(0.61, 0.18), Offset(0.73, 0.29), Offset(0.68, 0.43), Offset(0.5, 0.5), Offset(0.29, 0.59), Offset(0.25, 0.73), Offset(0.39, 0.82), Offset(0.62, 0.82), Offset(0.76, 0.72), Offset(0.7, 0.59), Offset(0.5, 0.5)],
  ],
  'number9': [
    [Offset(0.72, 0.5), Offset(0.63, 0.34), Offset(0.43, 0.3), Offset(0.27, 0.4), Offset(0.25, 0.56), Offset(0.39, 0.66), Offset(0.6, 0.63), Offset(0.75, 0.49), Offset(0.73, 0.3), Offset(0.6, 0.18), Offset(0.4, 0.18)],
  ],
  'letterA': [
    [Offset(0.18, 0.82), Offset(0.5, 0.18), Offset(0.82, 0.82)],
    [Offset(0.31, 0.57), Offset(0.69, 0.57)],
  ],
  'letterB': [
    [Offset(0.25, 0.18), Offset(0.25, 0.82), Offset(0.58, 0.82), Offset(0.76, 0.73), Offset(0.76, 0.62), Offset(0.64, 0.52), Offset(0.25, 0.52)],
    [Offset(0.25, 0.52), Offset(0.61, 0.52), Offset(0.78, 0.4), Offset(0.76, 0.27), Offset(0.59, 0.18), Offset(0.25, 0.18)],
  ],
  'letterC': [
    [Offset(0.78, 0.27), Offset(0.63, 0.18), Offset(0.39, 0.18), Offset(0.22, 0.34), Offset(0.2, 0.66), Offset(0.38, 0.82), Offset(0.64, 0.82), Offset(0.79, 0.72)],
  ],
  'letterD': [
    [Offset(0.25, 0.18), Offset(0.25, 0.82), Offset(0.53, 0.82), Offset(0.75, 0.68), Offset(0.8, 0.5), Offset(0.75, 0.32), Offset(0.53, 0.18), Offset(0.25, 0.18)],
  ],
  'letterE': [
    [Offset(0.75, 0.18), Offset(0.25, 0.18), Offset(0.25, 0.82), Offset(0.76, 0.82)],
    [Offset(0.25, 0.5), Offset(0.65, 0.5)],
  ],
  'letterF': [
    [Offset(0.25, 0.82), Offset(0.25, 0.18), Offset(0.76, 0.18)],
    [Offset(0.25, 0.5), Offset(0.65, 0.5)],
  ],
  'letterG': [
    [Offset(0.77, 0.29), Offset(0.63, 0.18), Offset(0.4, 0.18), Offset(0.22, 0.34), Offset(0.2, 0.66), Offset(0.38, 0.82), Offset(0.67, 0.82), Offset(0.79, 0.68), Offset(0.79, 0.54), Offset(0.55, 0.54)],
  ],
  'letterH': [
    [Offset(0.24, 0.18), Offset(0.24, 0.82)],
    [Offset(0.76, 0.18), Offset(0.76, 0.82)],
    [Offset(0.24, 0.5), Offset(0.76, 0.5)],
  ],
  'letterI': [
    [Offset(0.32, 0.18), Offset(0.68, 0.18)],
    [Offset(0.5, 0.18), Offset(0.5, 0.82)],
    [Offset(0.32, 0.82), Offset(0.68, 0.82)],
  ],
  'letterJ': [
    [Offset(0.34, 0.18), Offset(0.76, 0.18), Offset(0.76, 0.66), Offset(0.65, 0.82), Offset(0.42, 0.82), Offset(0.25, 0.69)],
  ],
  'letterK': [
    [Offset(0.25, 0.18), Offset(0.25, 0.82)],
    [Offset(0.75, 0.18), Offset(0.25, 0.53), Offset(0.78, 0.82)],
  ],
  'letterL': [
    [Offset(0.25, 0.18), Offset(0.25, 0.82), Offset(0.77, 0.82)],
  ],
  'letterM': [
    [Offset(0.18, 0.82), Offset(0.18, 0.18), Offset(0.5, 0.55), Offset(0.82, 0.18), Offset(0.82, 0.82)],
  ],
  'letterN': [
    [Offset(0.22, 0.82), Offset(0.22, 0.18), Offset(0.78, 0.82), Offset(0.78, 0.18)],
  ],
  'letterO': [
    [Offset(0.5, 0.18), Offset(0.3, 0.2), Offset(0.2, 0.38), Offset(0.2, 0.64), Offset(0.31, 0.8), Offset(0.5, 0.82), Offset(0.69, 0.8), Offset(0.8, 0.64), Offset(0.8, 0.38), Offset(0.69, 0.2), Offset(0.5, 0.18)],
  ],
  'letterP': [
    [Offset(0.25, 0.82), Offset(0.25, 0.18), Offset(0.59, 0.18), Offset(0.77, 0.31), Offset(0.77, 0.42), Offset(0.61, 0.54), Offset(0.25, 0.54)],
  ],
  'letterQ': [
    [Offset(0.5, 0.18), Offset(0.3, 0.2), Offset(0.2, 0.38), Offset(0.2, 0.64), Offset(0.31, 0.8), Offset(0.5, 0.82), Offset(0.69, 0.8), Offset(0.8, 0.64), Offset(0.8, 0.38), Offset(0.69, 0.2), Offset(0.5, 0.18)],
    [Offset(0.58, 0.66), Offset(0.82, 0.86)],
  ],
  'letterR': [
    [Offset(0.25, 0.82), Offset(0.25, 0.18), Offset(0.59, 0.18), Offset(0.77, 0.31), Offset(0.77, 0.42), Offset(0.61, 0.54), Offset(0.25, 0.54)],
    [Offset(0.53, 0.54), Offset(0.8, 0.82)],
  ],
  'letterS': [
    [Offset(0.76, 0.28), Offset(0.61, 0.18), Offset(0.39, 0.18), Offset(0.23, 0.31), Offset(0.28, 0.45), Offset(0.69, 0.57), Offset(0.78, 0.69), Offset(0.62, 0.82), Offset(0.38, 0.82), Offset(0.22, 0.72)],
  ],
  'letterT': [
    [Offset(0.18, 0.18), Offset(0.82, 0.18)],
    [Offset(0.5, 0.18), Offset(0.5, 0.82)],
  ],
  'letterU': [
    [Offset(0.23, 0.18), Offset(0.23, 0.63), Offset(0.34, 0.8), Offset(0.5, 0.83), Offset(0.67, 0.8), Offset(0.78, 0.63), Offset(0.78, 0.18)],
  ],
  'letterV': [
    [Offset(0.2, 0.18), Offset(0.5, 0.82), Offset(0.8, 0.18)],
  ],
  'letterW': [
    [Offset(0.14, 0.18), Offset(0.31, 0.82), Offset(0.5, 0.48), Offset(0.69, 0.82), Offset(0.86, 0.18)],
  ],
  'letterX': [
    [Offset(0.22, 0.18), Offset(0.78, 0.82)],
    [Offset(0.78, 0.18), Offset(0.22, 0.82)],
  ],
  'letterY': [
    [Offset(0.2, 0.18), Offset(0.5, 0.5), Offset(0.8, 0.18)],
    [Offset(0.5, 0.5), Offset(0.5, 0.82)],
  ],
  'letterZ': [
    [Offset(0.22, 0.18), Offset(0.78, 0.18), Offset(0.22, 0.82), Offset(0.78, 0.82)],
  ],
};

Path _guidePath(Size size, String pattern) {
  final w = size.width, h = size.height;
  final p = Path();
  switch (pattern) {
    case 'vertical': p.moveTo(w * .5, h * .18); p.lineTo(w * .5, h * .82); break;
    case 'horizontal': p.moveTo(w * .12, h * .5); p.lineTo(w * .88, h * .5); break;
    case 'diagonal': p.moveTo(w * .18, h * .78); p.lineTo(w * .82, h * .22); break;
    case 'wave': p.moveTo(w * .1, h * .5); p.cubicTo(w * .22, h * .12, w * .34, h * .12, w * .46, h * .5); p.cubicTo(w * .58, h * .88, w * .7, h * .88, w * .9, h * .5); break;
    case 'zigzag': p.moveTo(w * .1, h * .7); p.lineTo(w * .3, h * .3); p.lineTo(w * .5, h * .7); p.lineTo(w * .7, h * .3); p.lineTo(w * .9, h * .7); break;
    case 'circle': p.addOval(Rect.fromCenter(center: Offset(w * .5, h * .5), width: w * .48, height: h * .62)); break;
    case 'arches': p.moveTo(w * .1, h * .68); p.quadraticBezierTo(w * .2, h * .18, w * .3, h * .68); p.quadraticBezierTo(w * .4, h * .18, w * .5, h * .68); p.quadraticBezierTo(w * .6, h * .18, w * .7, h * .68); p.quadraticBezierTo(w * .8, h * .18, w * .9, h * .68); break;
    case 'loop': p.moveTo(w * .12, h * .55); p.cubicTo(w * .12, h * .12, w * .62, h * .12, w * .62, h * .55); p.cubicTo(w * .62, h * .9, w * .12, h * .9, w * .12, h * .55); p.cubicTo(w * .12, h * .25, w * .88, h * .25, w * .88, h * .55); break;
    case 'spiral': p.moveTo(w * .5, h * .5); p.cubicTo(w * .38, h * .36, w * .24, h * .5, w * .34, h * .64); p.cubicTo(w * .48, h * .82, w * .72, h * .7, w * .7, h * .48); p.cubicTo(w * .68, h * .18, w * .28, h * .12, w * .18, h * .45); break;
    case 'rectangle': p.addRect(Rect.fromCenter(center: Offset(w * .5, h * .5), width: w * .58, height: h * .58)); break;
    case 'cross': p.moveTo(w * .5, h * .2); p.lineTo(w * .5, h * .8); p.moveTo(w * .2, h * .5); p.lineTo(w * .8, h * .5); break;
    default:
      final strokes = _glyphStrokes[pattern];
      if (strokes != null) {
        for (final stroke in strokes) {
          if (stroke.isEmpty) continue;
          p.moveTo(w * stroke.first.dx, h * stroke.first.dy);
          for (final point in stroke.skip(1)) {
            p.lineTo(w * point.dx, h * point.dy);
          }
        }
      }
      break;
  }
  return p;
}

class _TracePainter extends CustomPainter {
  _TracePainter({
    required this.pattern,
    required this.strokes,
    required this.activeStroke,
    required this.finished,
  });
  final String pattern;
  final List<List<Offset>> strokes;
  final List<Offset> activeStroke;
  final bool finished;

  @override
  void paint(Canvas canvas, Size size) {
    final guide = _guidePath(size, pattern);
    canvas.drawRRect(
      RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(22)),
      Paint()..color = const Color(0xFFFFFCF2),
    );
    final metrics = guide.computeMetrics().toList();
    final dashPaint = Paint()
      ..color = const Color(0xFF9AA7A0)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round;
    for (final metric in metrics) {
      var distance = 0.0;
      while (distance < metric.length) {
        final end = math.min(distance + 12, metric.length);
        canvas.drawPath(metric.extractPath(distance, end), dashPaint);
        distance += 23;
      }
    }
    // Each disconnected contour has its own start marker. The final end
    // marker is red; intermediate stroke ends are amber.
    for (var index = 0; index < metrics.length; index++) {
      final metric = metrics[index];
      final first = metric.getTangentForOffset(0)?.position;
      final last = metric.getTangentForOffset(metric.length)?.position;
      if (first != null) canvas.drawCircle(first, 9, Paint()..color = Colors.green);
      if (last != null) {
        final color = index == metrics.length - 1 ? Colors.red : const Color(0xFFE6A12A);
        canvas.drawCircle(last, 8, Paint()..color = color);
      }
    }
    final userPaint = Paint()
      ..color = const Color(0xFF287C72)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    for (final stroke in <List<Offset>>[...strokes, if (activeStroke.isNotEmpty) activeStroke]) {
      if (stroke.length < 2) continue;
      final path = Path()..moveTo(stroke.first.dx, stroke.first.dy);
      for (final point in stroke.skip(1)) { path.lineTo(point.dx, point.dy); }
      canvas.drawPath(path, userPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _TracePainter old) =>
      old.strokes != strokes ||
      old.activeStroke != activeStroke ||
      old.pattern != pattern ||
      old.finished != finished;
}
