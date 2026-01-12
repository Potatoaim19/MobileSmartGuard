import 'package:flutter/material.dart';
import 'homescreen.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero, // Xóa padding mặc định để ảnh cover đẹp hơn
        children: [
          const UserAccountsDrawerHeader(
            accountName: Text("Sinh Viên FITA"),
            accountEmail: Text("sv@vnua.edu.vn"),
            currentAccountPicture: CircleAvatar(
              backgroundColor: Colors.white,
              child: Text("SV"),
            ),
            decoration: BoxDecoration(color: Colors.blue),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text("Trang chủ"),
            onTap: () {
              // pushReplacementNamed: Đóng màn hình hiện tại và mở Home
              // Giúp tránh việc Stack bị chồng chất quà nhiều màn hình Home cũ
              Navigator.pushReplacementNamed(context, '/');
            },
          ),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text("Cài đặt"),
            onTap: () {
              // Chỉ push (đặt lên trên), để người dùng có thể bấm Back quay lại Home
              // Nhưng nhớ phải pop cái Drawer trước nếu không nó sẽ che mất
              Navigator.pop(context); // Đóng drawer
              Navigator.pushNamed(context, '/settings');
            },
          ),
        ],
      ),
    );
  }
}
