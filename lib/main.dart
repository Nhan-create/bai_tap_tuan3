import 'package:flutter/material.dart';
import 'bai_tap_01.dart';
import 'bai_tap_02.dart';
import 'bai_tap_03.dart';
import 'bai_tap_04.dart';
import 'bai_tap_05.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: HomeScreen(),
  ));
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("TỔNG HỢP BÀI TẬP"), backgroundColor: Colors.blueAccent),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch, // Kéo dãn nút cho đẹp
            children: [
              const Text("Bài tập Tại lớp", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.grey)),
              const SizedBox(height: 10),
              _buildMenuButton(context, "Bài 01: Thông tin Sinh viên", const BaiTap01(), Colors.blue),
              _buildMenuButton(context, "Bài 02: Thông tin Đồ án", const BaiTap02(), Colors.teal),
              _buildMenuButton(context, "Bài 03: Thông tin Sản phẩm", const BaiTap03(), Colors.orange),

              const SizedBox(height: 30),
              const Text("Bài tập Về nhà", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.grey)),
              const SizedBox(height: 10),
              _buildMenuButton(context, "Bài 04: Thông tin Nhóm", const BaiTap04(), Colors.purple),
              _buildMenuButton(context, "Bài 05: Giới thiệu Ngành", const BaiTap05(), Colors.indigo),
            ],
          ),
        ),
      ),
    );
  }

  // Hàm tạo nút bấm cho gọn code
  Widget _buildMenuButton(BuildContext context, String label, Widget screen, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: ElevatedButton(
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => screen)),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 15),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        child: Text(label),
      ),
    );
  }
}