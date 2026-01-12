import 'package:flutter/material.dart';

class ProductDetailScreen extends StatelessWidget {
  // 1. Khai báo các biến sẽ nhận
  final String tenSanPham;
  final int gia;
  final String moTa;

  // 2. Constructor buộc phải có tham số (required)
  const ProductDetailScreen({
    super.key, 
    required this.tenSanPham, 
    required this.gia,
    this.moTa = "Sản phẩm chính hãng chất lượng cao.", // Giá trị mặc định
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(tenSanPham)),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container( // Giả lập ảnh sản phẩm
              height: 200, width: double.infinity,
              color: Colors.grey[300],
              child: const Icon(Icons.shopping_bag, size: 80, color: Colors.grey),
            ),
            const SizedBox(height: 20),
            
            Text(tenSanPham, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            Text("$gia VND", style: const TextStyle(fontSize: 24, color: Colors.green, fontWeight: FontWeight.w600)),
            const Divider(height: 30),
            Text("Mô tả: $moTa", style: const TextStyle(fontSize: 16)),
            
            const Spacer(), // Đẩy nút xuống đáy
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(padding: const EdgeInsets.all(15), backgroundColor: Colors.blue),
                child: const Text("Quay lại", style: TextStyle(color: Colors.white)),
              ),
            )
          ],
        ),
      ),
    );
  }
}
