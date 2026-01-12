import 'package:flutter/material.dart';

// File là detail.dart, vậy tên class nên là DetailScreen
class DetailScreen extends StatelessWidget {
  // 1. Khai báo một biến final để nhận dữ liệu từ màn hình trước
  final String productName;

  // 2. Tạo constructor để nhận giá trị cho biến productName
  const DetailScreen({
    super.key,
    required this.productName, // required để bắt buộc phải truyền dữ liệu này vào
  });

  @override
  Widget build(BuildContext context) {
    // 3. Dùng Scaffold để có cấu trúc màn hình chuẩn
    return Scaffold(
      appBar: AppBar(
        title: const Text("Trang Chi Tiết"),
        // Scaffold sẽ tự động thêm nút quay lại ở đây khi được push tới
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Đây là chi tiết của sản phẩm:"),
            const SizedBox(height: 10),
            // 4. Hiển thị dữ liệu đã được truyền qua
            Text(
              productName,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            // 5. Sửa lại cú pháp ElevatedButton cho đúng
            ElevatedButton(
              onPressed: () {
                // Dùng Navigator.pop để quay lại màn hình trước đó
                Navigator.pop(context);
              },
              child: const Text("Quay về Trang chủ"),
            ),
          ],
        ),
      ),
    );
  }
}
