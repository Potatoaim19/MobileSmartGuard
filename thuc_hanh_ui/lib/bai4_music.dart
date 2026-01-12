import 'package:flutter/material.dart';

class MusicPlayerScreen extends StatelessWidget {
  const MusicPlayerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea( // Tránh bị tai thỏ che mất nội dung
        child: Column(
          children: [
            // ----------------------------------------
            // PHẦN 1: HEADER (Ảnh Album) - Chiều cao cố định
            // ----------------------------------------
            Container(
              height: 250,
              padding: const EdgeInsets.all(20),
              color: Colors.deepPurple[900],
              child: Center(
                child: Container(
                  width: 180, height: 180,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: const DecorationImage(
                      image: NetworkImage("https://picsum.photos/300"),
                      fit: BoxFit.cover,
                    ),
                    border: Border.all(color: Colors.white, width: 4),
                    boxShadow: const [BoxShadow(blurRadius: 20, color: Colors.black45)],
                  ),
                ),
              ),
            ),

            // ----------------------------------------
            // PHẦN 2: DANH SÁCH BÀI HÁT (List) - Chiếm hết phần còn lại
            // ----------------------------------------
            Expanded( // <--- KEYWORD: Nếu không có Expanded, ListView sẽ bị lỗi vì độ cao vô tận
              child: ListView.separated(
                padding: const EdgeInsets.all(0),
                itemCount: 20,
                separatorBuilder: (ctx, i) => const Divider(height: 1, indent: 70), // Đường kẻ mờ
                itemBuilder: (context, index) {
                  return ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                    leading: Text("${index + 1}",
                       style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.grey)),
                    title: Text("Song Title ${index + 1}",
                       style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: const Text("Artist Name"),
                    trailing: const Icon(Icons.more_horiz),
                  );
                },
              ),
            ),

            // ----------------------------------------
            // PHẦN 3: MINI PLAYER (Thanh điều khiển) - Chiều cao cố định ở đáy
            // ----------------------------------------
            Container(
              height: 90,
              decoration: BoxDecoration(
                color: Colors.grey[100],
                border: const Border(top: BorderSide(color: Colors.black12)),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  // Ảnh nhỏ
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network("https://picsum.photos/100", width: 60, height: 60, fit: BoxFit.cover),
                  ),
                  const SizedBox(width: 15),

                  // Thông tin bài hát (Dùng Expanded để text tự co giãn nếu tên bài quá dài)
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text("Current Song Playing", maxLines: 1, overflow: TextOverflow.ellipsis,
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        Text("Famous Artist", style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                  ),

                  // Nút Play
                  IconButton(onPressed: () {}, icon: const Icon(Icons.skip_previous, size: 30)),
                  Container(
                    decoration: const BoxDecoration(color: Colors.deepPurple, shape: BoxShape.circle),
                    child: IconButton(onPressed: () {}, icon: const Icon(Icons.pause, color: Colors.white)),
                  ),
                  IconButton(onPressed: () {}, icon: const Icon(Icons.skip_next, size: 30)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}