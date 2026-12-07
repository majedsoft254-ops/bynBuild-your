import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;
  double _fontSize = 1.0;
  double _brightnessLevel = 1.0;

  ThemeMode get themeMode => _themeMode;
  double get fontSize => _fontSize;
  double get brightnessLevel => _brightnessLevel;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    _themeMode = ThemeMode.values[prefs.getInt('themeMode') ?? 0];
    _fontSize = prefs.getDouble('fontSize') ?? 1.0;
    _brightnessLevel = prefs.getDouble('brightness') ?? 1.0;
    notifyListeners();
  }

  void setThemeMode(ThemeMode mode) {
    _themeMode = mode;
    _save();
    notifyListeners();
  }

  void setFontSize(double size) {
    _fontSize = size.clamp(0.8, 1.5);
    _save();
    notifyListeners();
  }

  void setBrightness(double value) {
    _brightnessLevel = value.clamp(0.3, 1.0);
    _save();
    notifyListeners();
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('themeMode', _themeMode.index);
    await prefs.setDouble('fontSize', _fontSize);
    await prefs.setDouble('brightness', _brightnessLevel);
  }
}
