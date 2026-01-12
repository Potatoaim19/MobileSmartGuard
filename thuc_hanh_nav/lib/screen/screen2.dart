import 'package:flutter/material.dart';

class Screen2 extends StatelessWidget {
  const Screen2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Màn hình 2"),
        backgroundColor: Colors.orange, // Đổi màu AppBar để dễ nhận biết
      ),
      backgroundColor: Colors.orange[50],
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Đây là màn hình 2", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, foregroundColor: Colors.white),
              child: const Text("👈 Quay lại (Pop)"),
              onPressed: () {
                // Lệnh quay về: POP
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}