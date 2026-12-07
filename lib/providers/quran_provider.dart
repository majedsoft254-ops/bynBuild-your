import 'package:flutter/material.dart';
import 'package:quran_with_tafsir/quran_with_tafsir.dart';

class QuranProvider extends ChangeNotifier {
  final QuranService _service = QuranService.instance;
  List<SurahMetadata> get surahs => _service.getAllSurahs();
  int _lastReadSurah = 1;
  int _lastReadAyah = 1;

  int get lastReadSurah => _lastReadSurah;
  int get lastReadAyah => _lastReadAyah;

  void setLastRead(int surah, int ayah) {
    _lastReadSurah = surah;
    _lastReadAyah = ayah;
    notifyListeners();
  }

  Surah getSurah(int number) => _service.getSurah(number);
}
