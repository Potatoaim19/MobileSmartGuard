import 'package:flutter/material.dart';
import 'bai4_drawer.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Trang Chủ")),
      drawer: const MyDrawer(), // Gắn Drawer vào nút Menu góc trái
      body: const Center(child: Text("🏠 HOME SCREEN", style: TextStyle(fontSize: 24))),
    );
  }
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Cài Đặt")),
      body: const Center(child: Text("⚙️ SETTINGS SCREEN", style: TextStyle(fontSize: 24))),
    );
  }
}