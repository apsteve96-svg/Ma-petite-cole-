import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';

class SpeechService {
  late final FlutterTts _tts = FlutterTts();
  late final Future<void> _configuration = _configure();

  Future<void> _configure() async {
    await _tts.setLanguage('fr-FR');
    await _tts.awaitSpeakCompletion(true);
    await _tts.setSpeechRate(0.42);
    await _tts.setPitch(1.05);
    await _tts.setVolume(1.0);
  }

  Future<bool> speak(String text) async {
    try {
      await _configuration;
      await _tts.stop();
      await _tts.speak(text);
      return true;
    } on PlatformException {
      return false;
    } catch (_) {
      return false;
    }
  }

  Future<void> stop() async {
    try {
      await _configuration;
      await _tts.stop();
    } catch (_) {
      // Speech is an optional enhancement; learning remains usable without it.
    }
  }

  Future<void> dispose() async {
    try {
      await _tts.stop();
    } catch (_) {
      // The platform speech engine may be unavailable or already disposed.
    }
  }
}
