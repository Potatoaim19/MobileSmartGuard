import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// 1. TẠO LẠI CLASS COUNTERPROVIDER BỊ THIẾU
class CounterProvider extends ChangeNotifier {
  int _count = 0;
  final int _age = 21; // Giả sử tuổi là một giá trị cố định

  int get count => _count;
  int get age => _age;

  void increase() {
    _count++;
    notifyListeners(); // Thông báo cho các widget đang lắng nghe để build lại
  }
}

void main() {
  // 2. SỬA LẠI CÁCH KHAI BÁO PROVIDER
  runApp(
    // Bọc ứng dụng bằng MultiProvider để cung cấp nhiều provider
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CounterProvider()),
        // có thể thêm các provider khác ở đây
      ],
      child: const MyApp(), // MyApp là con của MultiProvider
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Lấy giá trị từ provider
    final count = context.watch<CounterProvider>().count;
    final age = context.watch<CounterProvider>().age;

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("Demo Provider")),
        body: Center(
          // 3. SỬA LẠI CÚ PHÁP CỦA COLUMN
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              const Text("Bạn đã nhấn nút:"),
              Text(
                '$count',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 20),
              Text("Tuổi của sinh viên: $age"),
              const SizedBox(height: 20),
              TextButton(
                onPressed: () {
                  // Gọi hàm từ provider để thay đổi trạng thái
                  context.read<CounterProvider>().increase();
                },
                child: const Text("Click Me"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
