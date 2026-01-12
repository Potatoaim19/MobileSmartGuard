import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200], // 1. Màu nền tổng thể xám nhẹ
      appBar: AppBar(
        title: const Text("My Profile"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: Center( // 2. Center để thẻ card luôn ở giữa màn hình
        child: Container(
          width: 300, // Chiều rộng cố định của thẻ
          height: 450, // Tăng chiều cao lên chút để thoải mái
          decoration: BoxDecoration( // 3. Trang trí cho cái hộp (Thẻ)
            color: Colors.white, // Nền trắng nổi bật trên nền xám
            borderRadius: BorderRadius.circular(20), // Bo tròn mềm mại
            boxShadow: const [ // Đổ bóng nhẹ tạo hiệu ứng nổi 3D
              BoxShadow(
                color: Colors.green,
                blurRadius: 100,
                offset: Offset(0, 5),
              ),
            ],
          ),
          child: Column( // 4. Dùng Column vì các thông tin xếp dọc từ trên xuống
            mainAxisAlignment: MainAxisAlignment.center, // Căn giữa tất cả theo chiều dọc
            children: [
              // --- AVATAR ---
              const CircleAvatar(
                radius: 60, // Kích thước avatar
                backgroundImage: NetworkImage("https://picsum.photos/200"),
              ),
              const SizedBox(height: 20), // Khoảng cách giữa các phần tử

              // --- TÊN ---
              const Text(
                "Nguyễn Văn A",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold, // Chữ đậm
                  color: Colors.blueAccent,
                ),
              ),
              const SizedBox(height: 8),

              // --- NGHỀ NGHIỆP ---
              const Text(
                "Flutter Developer",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                  fontStyle: FontStyle.italic, // Chữ nghiêng nghệ thuật
                ),
              ),
              const SizedBox(height: 30),

              // --- THÔNG TIN LIÊN HỆ ---
              // Dùng Row để xếp Icon và Text nằm ngang nhau
              Row(
                mainAxisAlignment: MainAxisAlignment.center, // Căn giữa dòng
                children: const [
                   Icon(Icons.email, color: Colors.blue),
                   SizedBox(width: 8), // Khoảng hở giữa icon và chữ
                   Text("email@example.com"),
                ],
              ),
              const SizedBox(height: 10),
               Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                   Icon(Icons.phone, color: Colors.green), // Icon màu xanh lá
                   SizedBox(width: 8),
                   Text("0999.888.777"),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}