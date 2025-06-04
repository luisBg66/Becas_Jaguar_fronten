import 'package:flutter/material.dart';

class SettingsProvider extends ChangeNotifier {
  double _fontSize = 16.0;
  String _fontFamily = 'Roboto';
  bool _darkMode = false;

  double get fontSize => _fontSize;
  String get fontFamily => _fontFamily;
  bool get darkMode => _darkMode;

  void setFontSize(double size) {
    _fontSize = size;
    notifyListeners();
  }

  void setFontFamily(String family) {
    _fontFamily = family;
    notifyListeners();
  }

  void toggleDarkMode() {
    _darkMode = !_darkMode;
    notifyListeners();
  }
}