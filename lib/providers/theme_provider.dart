import 'package:flutter/material.dart';

/// Провайдер для управления темами приложения
/// Обеспечивает переключение между светлой и темной темой
class ThemeProvider extends ChangeNotifier {
  bool _isDarkMode = false;

  bool get isDarkMode => _isDarkMode;

  ThemeMode get themeMode => _isDarkMode ? ThemeMode.dark : ThemeMode.light;

  /// Переключение темы
  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  /// Установка конкретной темы
  void setTheme(bool isDark) {
    _isDarkMode = isDark;
    notifyListeners();
  }
}
