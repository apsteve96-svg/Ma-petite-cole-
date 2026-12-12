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
    'Le zigzag': 'zigzag',
    'Le rond': 'circle',
    'Les ponts': 'arches',
    'La boucle': 'loop',
    'La spirale': 'spiral',
    'Le carré': 'rectangle',
    'La croix': 'cross',
    'La lettre A': 'letterA',
    'La lettre B': 'letterB',
    'La lettre C': 'letterC',
    'Le chiffre 1': 'number1',
    'Le chiffre 2': 'number2',
    'Le chiffre 3': 'number3',
  };
  String _selected = 'vertical';
  final _speech = SpeechService();
  String? _feedback;
  int _attempt = 0;
  @override void initState() { super.initState(); WidgetsBinding.instance.addPostFrameCallback((_) => _sayInstruction()); }
  @override void dispose() { _speech.dispose(); super.dispose(); }
  String get _label => _patterns.entries.firstWhere((e) => e.value == _selected).key;
  Future<void> _sayInstruction() async { await _speech.speak('Lucia, trace avec ton doigt : ' + _label + '. Commence au point vert et suis le chemin.'); }
  void _onResult(double ratio) {
    final good = ratio >= 0.48;
    setState(() => _feedback = good ? 'Bravo Lucia ! Tu as bien suivi le chemin ! 🌟' : 'Très bien, recommence doucement. Tu peux suivre les pointillés !');
    _speech.speak(good ? 'Bravo Lucia ! Tu as bien suivi le chemin !' : 'C’est bien d’essayer. Recommence doucement, tu vas y arriver !');
  }
  @override Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mon atelier de graphisme')),
      body: SafeArea(child: ListView(padding: const EdgeInsets.all(18), children: [
        const Text('Je prépare ma main à écrire', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
        const SizedBox(height: 8),
        const Text('Choisis un tracé, puis suis les pointillés avec ton doigt. Tu peux recommencer autant de fois que tu veux.'),
        const SizedBox(height: 18),
        DropdownButtonFormField<String>(
          value: _selected,
          decoration: const InputDecoration(labelText: 'Mon tracé', border: OutlineInputBorder()),
          items: _patterns.entries.map((e) => DropdownMenuItem(value: e.value, child: Text(e.key))).toList(),
          onChanged: (value) { if (value == null) return; setState(() { _selected = value; _feedback = null; }); _sayInstruction(); },
        ),
        const SizedBox(height: 14),
        Row(children: const [Icon(Icons.circle, color: Colors.green, size: 13), SizedBox(width: 5), Text('Départ'), SizedBox(width: 18), Icon(Icons.flag_rounded, color: Colors.red, size: 16), SizedBox(width: 5), Text('Arrivée')]),
        const SizedBox(height: 10),
        _TraceCanvas(key: ValueKey('$_selected-$_attempt'), pattern: _selected, onResult: _onResult),
        if (_feedback != null) Padding(padding: const EdgeInsets.only(top: 14), child: Text(_feedback!, textAlign: TextAlign.center, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800))),
        const SizedBox(height: 14),
        OutlinedButton.icon(onPressed: () => setState(() { _feedback = null; _attempt++; }), icon: const Icon(Icons.refresh_rounded), label: const Text('Recommencer')),
        const SizedBox(height: 8),
        const Text('Ces exercices numériques sont des créations originales inspirées des compétences de pré-écriture : traits, courbes, vagues, zigzags et premiers tracés de lettres et de chiffres.', style: TextStyle(color: Color(0xFF68736E), fontSize: 12, height: 1.5)),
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
  final List<Offset> _points = [];
  bool _finished = false;
  void _start(DragStartDetails d, Size size) { setState(() { _points.clear(); _finished = false; _points.add(d.localPosition); }); }
  void _update(DragUpdateDetails d, Size size) { setState(() => _points.add(d.localPosition)); }
  void _end(DragEndDetails d, Size size) {
    if (_points.length < 5) return;
    final guide = _guidePath(size, widget.pattern);
    final samples = <Offset>[];
    for (final metric in guide.computeMetrics()) {
      for (var i = 0; i <= 160; i++) {
        final tangent = metric.getTangentForOffset(metric.length * i / 160);
        if (tangent != null) samples.add(tangent.position);
      }
    }
    var near = 0;
    for (final point in _points) {
      final distance = samples.map((p) => (p - point).distance).reduce((a, b) => a < b ? a : b);
      if (distance <= math.max(24, size.shortestSide * 0.09)) near++;
    }
    _finished = true;
    widget.onResult(near / _points.length);
  }
  @override Widget build(BuildContext context) {
    return Container(decoration: BoxDecoration(color: const Color(0xFFFFFCF2), border: Border.all(color: const Color(0xFFE9E1C9)), borderRadius: BorderRadius.circular(22)),
      child: SizedBox(height: 270, width: double.infinity, child: LayoutBuilder(builder: (context, constraints) {
        final size = Size(constraints.maxWidth, 270);
        return GestureDetector(behavior: HitTestBehavior.opaque,
          onPanStart: (d) => _start(d, size), onPanUpdate: (d) => _update(d, size), onPanEnd: (d) => _end(d, size),
          child: CustomPaint(size: size, painter: _TracePainter(pattern: widget.pattern, points: List<Offset>.of(_points), finished: _finished)),
        );
      })),
    );
  }
}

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
    case 'letterA': p.moveTo(w * .28, h * .8); p.lineTo(w * .5, h * .2); p.lineTo(w * .72, h * .8); p.moveTo(w * .37, h * .56); p.lineTo(w * .63, h * .56); break;
    case 'letterB': p.moveTo(w * .35, h * .2); p.lineTo(w * .35, h * .8); p.lineTo(w * .58, h * .8); p.quadraticBezierTo(w * .86, h * .8, w * .72, h * .62); p.quadraticBezierTo(w * .68, h * .53, w * .35, h * .52); p.moveTo(w * .35, h * .52); p.lineTo(w * .58, h * .52); p.quadraticBezierTo(w * .84, h * .52, w * .72, h * .34); p.quadraticBezierTo(w * .68, h * .2, w * .35, h * .2); break;
    case 'letterC': p.moveTo(w * .75, h * .28); p.cubicTo(w * .25, h * .02, w * .12, h * .82, w * .75, h * .72); break;
    case 'number1': p.moveTo(w * .38, h * .35); p.lineTo(w * .52, h * .2); p.lineTo(w * .52, h * .8); break;
    case 'number2': p.moveTo(w * .25, h * .35); p.quadraticBezierTo(w * .5, h * .05, w * .75, h * .35); p.quadraticBezierTo(w * .8, h * .48, w * .25, h * .8); p.lineTo(w * .78, h * .8); break;
    case 'number3': p.moveTo(w * .28, h * .28); p.quadraticBezierTo(w * .82, h * .08, w * .68, h * .42); p.quadraticBezierTo(w * .62, h * .5, w * .43, h * .5); p.quadraticBezierTo(w * .88, h * .48, w * .72, h * .75); p.quadraticBezierTo(w * .58, h * .92, w * .25, h * .75); break;
  }
  return p;
}

class _TracePainter extends CustomPainter {
  _TracePainter({required this.pattern, required this.points, required this.finished});
  final String pattern; final List<Offset> points; final bool finished;
  @override void paint(Canvas canvas, Size size) {
    final guide = _guidePath(size, pattern);
    final background = Paint()..color = const Color(0xFFFFFCF2);
    canvas.drawRRect(RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(22)), background);
    final dashPaint = Paint()..color = const Color(0xFF9AA7A0)..style = PaintingStyle.stroke..strokeWidth = 5..strokeCap = StrokeCap.round;
    for (final metric in guide.computeMetrics()) {
      var distance = 0.0;
      while (distance < metric.length) {
        final end = math.min(distance + 12, metric.length);
        canvas.drawPath(metric.extractPath(distance, end), dashPaint);
        distance += 23;
      }
    }
    final first = guide.computeMetrics().first.getTangentForOffset(0)?.position;
    final lastMetric = guide.computeMetrics().last;
    final last = lastMetric.getTangentForOffset(lastMetric.length)?.position;
    if (first != null) canvas.drawCircle(first, 10, Paint()..color = Colors.green);
    if (last != null) canvas.drawCircle(last, 10, Paint()..color = Colors.red);
    if (points.length > 1) {
      final path = Path()..moveTo(points.first.dx, points.first.dy);
      for (final point in points.skip(1)) { path.lineTo(point.dx, point.dy); }
      canvas.drawPath(path, Paint()..color = const Color(0xFF287C72)..style = PaintingStyle.stroke..strokeWidth = 8..strokeCap = StrokeCap.round..strokeJoin = StrokeJoin.round);
    }
  }
  @override bool shouldRepaint(covariant _TracePainter old) => old.points != points || old.pattern != pattern || old.finished != finished;
}