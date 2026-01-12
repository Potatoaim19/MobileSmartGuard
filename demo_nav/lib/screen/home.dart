import 'package:flutter/material.dart';
import 'detail.dart'; // Import màn hình chi tiết

class HomeScreen extends StatelessWidget {
  // 1. Sửa lại tên constructor cho đúng với tên class
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home Screen"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Đây là màn hình chính"),
            const SizedBox(height: 20),
            // 2. Sửa lại hoàn toàn cú pháp của ElevatedButton
            ElevatedButton(
              onPressed: () async {
                // Đợi kết quả trả về từ màn hình chi tiết (nếu có)
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    // 3. Sử dụng đúng tên class là DetailScreen
                    builder: (context) => const DetailScreen(
                      productName: "MacBook Air",
                    ),
                  ),
                );

                // 4. Sửa lại cú pháp print cho đúng
                // Dùng $result để in giá trị của biến
                print("Dữ liệu trả về từ DetailScreen: $result");
              },
              // 5. Sửa lại văn bản trên nút cho hợp lý
              child: const Text("Đi đến màn hình chi tiết"),
            ),
          ],
        ),
      ),
    );
  }
}
