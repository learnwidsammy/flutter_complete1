import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier {
  // 💡 Initial theme is set to system for better user experience.
  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;

  // A helper getter to determine if the dark theme is currently selected
  bool get isDarkMode => _themeMode == ThemeMode.dark;

  void toggleTheme() {
    _themeMode = isDarkMode ? ThemeMode.light : ThemeMode.dark;
    // This is crucial: it tells all listeners (the MaterialApp) to rebuild.
    notifyListeners();
  }
}
