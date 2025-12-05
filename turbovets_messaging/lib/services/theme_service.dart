import 'package:flutter/material.dart';

class ThemeService {
  static ThemeMode _currentMode = ThemeMode.system;

  static ThemeMode getThemeMode() {
    return _currentMode;
  }

  static void setThemeMode(ThemeMode mode) {
    _currentMode = mode;
  }

  static bool isDarkMode(BuildContext context) {
    if (_currentMode == ThemeMode.system) {
      return MediaQuery.of(context).platformBrightness == Brightness.dark;
    }
    return _currentMode == ThemeMode.dark;
  }

  static void toggleTheme(BuildContext context) {
    final isDark = isDarkMode(context);
    _currentMode = isDark ? ThemeMode.light : ThemeMode.dark;
  }
}
