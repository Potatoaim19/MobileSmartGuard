import 'package:flutter/material.dart';
import 'screen/home.dart'; // 1. Import màn hình home

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      // 2. Đặt HomeScreen làm màn hình chính của ứng dụng
      home: HomeScreen(),
    );
  }
}
