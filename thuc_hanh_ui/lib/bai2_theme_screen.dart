import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/theme_provider.dart';
import 'theme_wave_transition.dart'; // Import widget hiệu ứng

class ThemeScreen extends StatelessWidget {
  const ThemeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final currentTheme = Theme.of(context);

    // Widget nội dung chính, không thay đổi
    Widget content = Scaffold(
      appBar: AppBar(title: const Text("Chế độ Sáng/Tối")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Hello World!",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Switch(
              value: themeProvider.isDarkMode,
              onChanged: (value) {
                // Chỉ gọi hàm toggle, không cần làm gì khác
                themeProvider.toggleTheme();
              },
            ),
            const Text("Bật chế độ tối"),
          ],
        ),
      ),
    );

    // Nếu đang trong quá trình chuyển đổi, bọc nội dung bằng widget hiệu ứng
    if (themeProvider.isTransitioning) {
      // Xác định màu của theme mới
      final newTheme = themeProvider.currentTheme.brightness == Brightness.dark
          ? ThemeData.light()
          : ThemeData.dark();

      return ThemeWaveTransition(
        oldThemeColor: currentTheme.scaffoldBackgroundColor,
        newThemeColor: newTheme.scaffoldBackgroundColor,
        onTransitionComplete: () {
          // Khi hiệu ứng xong, gọi hàm để hoàn tất việc đổi theme
          context.read<ThemeProvider>().finalizeThemeChange();
        },
        child: content,
      );
    } else {
      // Nếu không, chỉ hiển thị nội dung bình thường
      return content;
    }
  }
}
