import 'package:flutter/material.dart';
import 'bai2_store.dart'; // <--- THÊM DÒNG NÀY

class StoreScreen extends StatelessWidget {
  const StoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Data giả
    final products = ["iPhone 15", "Samsung S24", "Xiaomi 14"];
    final prices = [20000000, 18000000, 12000000];

    return Scaffold(
      appBar: AppBar(title: const Text("Cửa hàng điện thoại")),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.phone_android)),
              title: Text(products[index], style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text("${prices[index]} VND"),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                // --- CHUYỂN MÀN HÌNH KÈM DỮ LIỆU ---
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    // Gọi Constructor và truyền tham số vào
                    builder: (context) => ProductDetailScreen(
                      tenSanPham: products[index],
                      gia: prices[index],
                      // moTa: có thể bỏ qua vì đã có mặc định
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
