import 'package:flutter/material.dart';

class TravelAlbumScreen extends StatelessWidget {
  const TravelAlbumScreen({super.key});

  final List<String> images = const [
    "https://picsum.photos/id/1011/300/300",
    "https://picsum.photos/id/1015/300/300",
    "https://picsum.photos/id/1016/300/300",
    "https://picsum.photos/id/1018/300/300",
    "https://picsum.photos/id/1019/300/300",
    "https://picsum.photos/id/1020/300/300",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Travel Album")),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: GridView.builder(
          itemCount: images.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // Chia làm 2 cột
            crossAxisSpacing: 10, // Khe hở dọc
            mainAxisSpacing: 10, // Khe hở ngang
            childAspectRatio: 1, // Tỷ lệ 1:1 (Hình vuông)
          ),
          itemBuilder: (context, index) {
            return _buildItem(index);
          },
        ),
      ),
    );
  }

  Widget _buildItem(int index) {
    return ClipRRect( // ClipRRect giúp cắt bo tròn các góc của ảnh
      borderRadius: BorderRadius.circular(15),
      child: Stack( // <-- Stack xếp chồng các lớp
        fit: StackFit.expand, // Bắt con cái bung lụa hết cỡ
        children: [
          // Lớp 1: Ảnh nền (Dưới cùng)
          Image.network(
            images[index],
            fit: BoxFit.cover, // Cắt ảnh để lấp đầy khung
          ),

          // Lớp 2: Gradient mờ (Để chữ dễ đọc hơn)
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 60, // Chỉ cao 60px ở đáy
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.black.withOpacity(0.7), Colors.transparent],
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                ),
              ),
            ),
          ),

          // Lớp 3: Chữ tên địa điểm (Đè lên Gradient)
          Positioned(
            bottom: 10,
            left: 10,
            right: 10,
            child: Text(
              "Địa điểm ${index + 1}",
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
              textAlign: TextAlign.center,
            ),
          ),

          // Lớp 4: Icon trái tim (Góc trên phải)
          Positioned(
            top: 5,
            right: 5,
             child: Container( // Bọc icon trong Container để làm nền mờ
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(color: Colors.black26, shape: BoxShape.circle),
              child: const Icon(Icons.favorite_border, color: Colors.white, size: 20),
            ),
          ),
        ],
      ),
    );
  }
}