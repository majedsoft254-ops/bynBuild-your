import 'package:flutter/material.dart';
import 'package:quran_audio/quran_audio.dart';

class AudioProvider extends ChangeNotifier {
  bool _isPlaying = false;
  int? _currentSurah;
  int? _currentAyah;
  String? _currentReciter;

  bool get isPlaying => _isPlaying;
  int? get currentSurah => _currentSurah;
  int? get currentAyah => _currentAyah;
  String? get currentReciter => _currentReciter;

  Future<void> playAyah({
    required int surah,
    required int ayah,
    required String reciterId,
    bool singleAyah = true,
  }) async {
    _currentSurah = surah;
    _currentAyah = ayah;
    _currentReciter = reciterId;
    _isPlaying = true;
    notifyListeners();
    try {
      await QuranAudio.playAyah(
        surah: surah,
        ayah: ayah,
        reciterId: reciterId,
        singleAyah: singleAyah,
      );
    } catch (e) {
      _isPlaying = false;
      notifyListeners();
      rethrow;
    }
  }

  Future<void> stop() async {
    await QuranAudio.stop();
    _isPlaying = false;
    _currentSurah = null;
    _currentAyah = null;
    notifyListeners();
  }
}
