import 'package:flutter/material.dart';

class ThemeWaveTransition extends StatefulWidget {
  // Widget con (nội dung chính của màn hình)
  final Widget child;
  // Màu nền của theme cũ
  final Color oldThemeColor;
  // Màu nền của theme mới
  final Color newThemeColor;
  // Hàm callback để thực sự thay đổi theme sau khi hiệu ứng kết thúc
  final VoidCallback onTransitionComplete;

  const ThemeWaveTransition({
    super.key,
    required this.child,
    required this.oldThemeColor,
    required this.newThemeColor,
    required this.onTransitionComplete,
  });

  @override
  State<ThemeWaveTransition> createState() => _ThemeWaveTransitionState();
}

class _ThemeWaveTransitionState extends State<ThemeWaveTransition>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 800), // Tốc độ của "cơn sóng"
      vsync: this,
    );

    // Animation chạy từ -1.0 đến 2.0 để sóng đi hết màn hình
    _animation = Tween<double>(begin: -1.0, end: 2.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    // Lắng nghe khi animation hoàn thành
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        widget.onTransitionComplete(); // Gọi hàm để đổi theme thật
      }
    });

    _controller.forward(); // Bắt đầu chạy hiệu ứng
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // 1. Lớp nền luôn là theme cũ
        Container(color: widget.oldThemeColor),
        // 2. Nội dung chính của bạn (với theme cũ)
        widget.child,
        // 3. Lớp hiệu ứng "cơn sóng"
        AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            return ShaderMask(
              shaderCallback: (bounds) {
                return LinearGradient(
                  // Trục chéo từ trên trái xuống dưới phải
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  // Dải màu sẽ di chuyển dựa trên giá trị animation
                  stops: [
                    _animation.value - 0.2, // Đuôi của sóng
                    _animation.value,       // Tâm của sóng
                    _animation.value + 0.2, // Đầu của sóng
                  ],
                  colors: [
                    widget.newThemeColor, // Vùng đã quét qua
                    Colors.white.withOpacity(0.5),
                    widget.newThemeColor, // Vùng chưa quét tới
                  ],
                ).createShader(bounds);
              },
              // Lớp này sẽ che phủ toàn bộ màn hình
              // và tô màu của theme mới vào những vùng bị che bởi ShaderMask
              child: Container(
                color: Colors.transparent, // Nền của lớp che phủ phải trong suốt
              ),
            );
          },
        ),
      ],
    );
  }
}
