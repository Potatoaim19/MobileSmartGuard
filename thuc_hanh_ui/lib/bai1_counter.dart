import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/counter_provider.dart'; // Import Provider vừa tạo

class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    print("UI Rebuild toàn bộ"); // Log để kiểm tra

    // 1. UI lắng nghe State (Dùng context.watch)
    // Mỗi khi notifyListeners() được gọi, biến 'count' sẽ có giá trị mới
    // và widget này sẽ tự động build lại.
    final count = context.watch<CounterProvider>().count;

    return Scaffold(
      appBar: AppBar(title: const Text("Counter với Provider")),
      body: Center(
        child: Text(
          "$count",
          style: const TextStyle(fontSize: 80, fontWeight: FontWeight.bold),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // 2. Gọi hàm logic (Dùng context.read)
          // read dùng để thực thi hành động, không lắng nghe thay đổi
          context.read<CounterProvider>().increment();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}