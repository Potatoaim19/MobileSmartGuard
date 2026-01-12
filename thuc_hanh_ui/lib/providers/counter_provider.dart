import 'package:flutter/material.dart';

// 1. Class này kế thừa ChangeNotifier để có khả năng "báo tin"
class CounterProvider extends ChangeNotifier {
  int _count = 0; // State (dữ liệu)

  // Getter để bên ngoài đọc được dữ liệu (nhưng không sửa trực tiếp được)
  int get count => _count;

  void increment() {
    _count++;
    // 2. Quan trọng: Báo cho các Widget đang lắng nghe biết là "Dữ liệu đổi rồi nè!"
    notifyListeners();
  }

  void decrement() {
    _count--;
    notifyListeners();
  }
}