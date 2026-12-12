import 'package:flutter_tts/flutter_tts.dart';

class SpeechService {
  SpeechService() : _configuration = _configure();

  final FlutterTts _tts = FlutterTts();
  final Future<void> _configuration;

  Future<void> _configure() async {
    await _tts.setLanguage('fr-FR');
    await _tts.setSpeechRate(0.42);
    await _tts.setPitch(1.05);
    await _tts.setVolume(1.0);
  }

  Future<void> speak(String text) async {
    await _configuration;
    await _tts.stop();
    await _tts.speak(text);
  }

  Future<void> stop() async {
    await _configuration;
    await _tts.stop();
  }

  Future<void> dispose() async {
    await _tts.stop();
  }
}
