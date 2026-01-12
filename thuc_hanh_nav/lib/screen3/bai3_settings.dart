import 'package:flutter/material.dart';
import 'UserProfileScreen.dart';

class InputNameScreen extends StatefulWidget {
  final String currentName;
  const InputNameScreen({super.key, required this.currentName});

  @override
  State<InputNameScreen> createState() => _InputNameScreenState();
}

class _InputNameScreenState extends State<InputNameScreen> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    // Khởi tạo controller với giá trị cũ nhận được
    _controller = TextEditingController(text: widget.currentName);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Nhập tên mới")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: "Tên hiển thị",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
              autofocus: true, // Tự động bật bàn phím
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              icon: const Icon(Icons.save),
              label: const Text("Lưu thay đổi"),
              onPressed: () {
                // --- TRẢ DỮ LIỆU VỀ ---
                // Navigator.pop(context, [KẾT QUẢ])
                Navigator.pop(context, _controller.text);
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
