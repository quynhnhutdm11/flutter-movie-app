import 'package:flutter/material.dart';

class VideoPlayerScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Nhận dữ liệu phim để hiện tên và ảnh nền cho chuyên nghiệp
    final data = ModalRoute.of(context)!.settings.arguments as Map;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // 1. Ảnh nền phim làm mờ (Nhìn cực kỳ điện ảnh)
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(data['image']),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  Colors.black.withOpacity(0.8),
                  BlendMode.darken,
                ),
              ),
            ),
          ),

          // 2. Nội dung chính: Vòng xoay load vô tận
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Vòng xoay đỏ Neon cho ngầu
                const SizedBox(
                  width: 70,
                  height: 70,
                  child: CircularProgressIndicator(
                    color: Colors.redAccent,
                    strokeWidth: 5,
                  ),
                ),
                const SizedBox(height: 40),

                // Dòng chữ thông báo giả lập
                Text(
                  "ĐANG TẢI NGUỒN PHIM...",
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 3,
                  ),
                ),
                const SizedBox(height: 15),

                // Tên phim đang load
                Text(
                  data['title'].toString().toUpperCase(),
                  style: const TextStyle(
                    color: Colors.white54,
                    fontSize: 14,
                    letterSpacing: 1.5,
                  ),
                ),

                const SizedBox(height: 60),

                // Thông báo nhỏ phía dưới cho "thật"
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white24),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    "Đang kết nối với Server VIP 1...",
                    style: TextStyle(color: Colors.white38, fontSize: 12),
                  ),
                ),
              ],
            ),
          ),

          // 3. Nút quay lại (nếu bạn muốn thoát demo)
          Positioned(
            top: 40,
            left: 20,
            child: IconButton(
              icon: const Icon(Icons.close, color: Colors.white54, size: 30),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ],
      ),
    );
  }
}
