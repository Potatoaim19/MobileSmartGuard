import 'package:flutter/material.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  // 1. Biến trạng thái (State)
  int count = 0;

  // 2. Các hàm xử lý logic
  void tang() {
    setState(() { // <--- Quan trọng: Báo cho Flutter biết dữ liệu đã đổi, hãy vẽ lại UI!
      count++;
    });
  }

  void giam() {
    setState(() {
      count--;
    });
  }

  void reset() {
    setState(() {
      count = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Counter App")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
             const Text("Giá trị hiện tại:", style: TextStyle(fontSize: 18)),
             const SizedBox(height: 10),

             // 3. UI thay đổi dựa theo biến count
             Text(
               "$count",
               style: TextStyle(
                 fontSize: 80,
                 fontWeight: FontWeight.bold,
                 // Logic: Nếu >= 0 màu xanh, ngược lại màu đỏ
                 color: count >= 0 ? Colors.green : Colors.red,
               ),
             ),

             // 4. Hiển thị thông báo khi đạt mốc
             if (count >= 10) // Dùng if ngay trong array của Column
                const Padding(
                  padding: EdgeInsets.only(bottom: 20),
                  child: Text("🏆 Đạt chỉ tiêu!", style: TextStyle(color: Colors.orange, fontSize: 20)),
                ),

             const SizedBox(height: 30),

             // 5. Hàng nút bấm
             Row(
               mainAxisAlignment: MainAxisAlignment.center,
               children: [
                 _buildButton(icon: Icons.remove, color: Colors.red, func: giam),
                 const SizedBox(width: 20),
                 _buildButton(icon: Icons.refresh, color: Colors.grey, func: reset),
                 const SizedBox(width: 20),
                 _buildButton(icon: Icons.add, color: Colors.green, func: tang),
               ],
             )
          ],
        ),
      ),
    );
  }

  // 6. Hàm tiện ích để tạo nút cho nhanh (Tránh lặp code)
  Widget _buildButton({required IconData icon, required Color color, required VoidCallback func}) {
    return ElevatedButton(
      onPressed: func,
      style: ElevatedButton.styleFrom(
        shape: const CircleBorder(), // Nút hình tròn
        padding: const EdgeInsets.all(20),
        backgroundColor: color,
        foregroundColor: Colors.white,
      ),
      child: Icon(icon),
    );
  }
}