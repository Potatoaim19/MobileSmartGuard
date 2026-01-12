import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/theme_provider.dart';
import 'bai2_theme_screen.dart';

void main() {
  runApp(
    // Cung cấp ThemeProvider cho toàn bộ ứng dụng
    ChangeNotifierProvider(
      create: (_) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Lắng nghe ThemeProvider để rebuild khi theme thay đổi
    final themeProvider = context.watch<ThemeProvider>();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // Sử dụng theme từ provider
      theme: themeProvider.currentTheme,
      // Màn hình chính là ThemeScreen
      home: const ThemeScreen(),
    );
  }
}
