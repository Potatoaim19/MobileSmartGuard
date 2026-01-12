import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier {
  bool _isDarkMode = false;
  bool _isTransitioning = false;

  bool get isDarkMode => _isDarkMode;
  bool get isTransitioning => _isTransitioning;

  // Trả về ThemeData tương ứng để dùng trong MaterialApp
  ThemeData get currentTheme {
    final brightness = _isDarkMode ? Brightness.dark : Brightness.light;
    final colorScheme = ColorScheme.fromSeed(
      seedColor: Colors.green,
      brightness: brightness,
    );
    return ThemeData(
      colorScheme: colorScheme,
      useMaterial3: true,
    );
  }

  // Bắt đầu hiệu ứng chuyển đổi
  void toggleTheme() {
    _isTransitioning = true;
    notifyListeners();
  }

  // Hàm này sẽ được gọi khi hiệu ứng kết thúc
  void finalizeThemeChange() {
    _isDarkMode = !_isDarkMode;
    _isTransitioning = false;
    notifyListeners();
  }
}
