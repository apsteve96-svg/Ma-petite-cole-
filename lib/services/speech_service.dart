import 'package:flutter_tts/flutter_tts.dart';

class SpeechService {
  SpeechService() {
    _tts.setLanguage('fr-FR');
    _tts.setSpeechRate(0.42);
    _tts.setPitch(1.05);
    _tts.setVolume(1.0);
  }

  final FlutterTts _tts = FlutterTts();

  Future<void> speak(String text) async {
    await _tts.stop();
    await _tts.speak(text);
  }

  Future<void> stop() => _tts.stop();

  Future<void> dispose() => _tts.stop();
}
