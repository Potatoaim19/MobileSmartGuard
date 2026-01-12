import 'package:flutter/material.dart';
// import 'screen2/StoreScreen.dart'; // Import đúng file chứa StoreScreen
// import 'screen3/UserProfileScreen.dart';
// import 'screen3/bai3_settings.dart';
import 'screen4/bai4_drawer.dart';
import 'screen4/homescreen.dart';

/*void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      // Đặt StoreScreen làm màn hình chính
      // home: StoreScreen(),
      home: UserProfileScreen(),
    ),
  );
} */

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,

      // 1. Định nghĩa "Bản đồ" các đường dẫn
      initialRoute: '/', // Đường dẫn mặc định khi mở app
      routes: {
        '/': (context) => const HomeScreen(),
        '/settings': (context) => const SettingsScreen(),
      },
    ),
  );
}
