import 'package:flutter/material.dart';

class BaiTap03 extends StatelessWidget {
  const BaiTap03({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Bài 03: Chi tiết Sản phẩm"), backgroundColor: Colors.orange),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Phần hiển thị 3 hình ảnh (Lướt ngang)
            Container(
              margin: const EdgeInsets.symmetric(vertical: 10),
              height: 200, // Chiều cao cố định cho khung ảnh
              child: ListView(
                scrollDirection: Axis.horizontal, // Lướt ngang
                children: [
                  _buildProductImage('assets/images/sp1.jpg', Colors.red[100]!),
                  _buildProductImage('assets/images/sp2.jpg', Colors.blue[100]!),
                  _buildProductImage('assets/images/sp3.jpg', Colors.green[100]!),
                ],
              ),
            ),

            // 2. Thông tin chi tiết
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Laptop Gaming Dell Alienware", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.blueAccent)),
                  const SizedBox(height: 10),
                  const Text("Giá: 25.000.000 đ", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.red)),
                  const SizedBox(height: 10),
                  _buildInfoRow("Mã sản phẩm:", "DELL_G15"),
                  _buildInfoRow("Nhà sản xuất:", "Dell Inc."),
                  const Divider(height: 30),
                  const Text("Mô tả sản phẩm:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  const Text(
                    "Dòng laptop gaming hiệu năng cao với chip Intel Core i7 thế hệ mới nhất, card đồ họa NVIDIA RTX 3060 mang lại trải nghiệm chiến game mượt mà. Màn hình 144Hz sắc nét.",
                    style: TextStyle(fontSize: 16, height: 1.5),
                    textAlign: TextAlign.justify,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget con để hiển thị từng ảnh (có màu nền tạm nếu chưa có ảnh thật)
  Widget _buildProductImage(String path, Color placeholderColor) {
    return Container(
      width: 300,
      margin: const EdgeInsets.only(right: 10, left: 10),
      decoration: BoxDecoration(
        color: placeholderColor,
        borderRadius: BorderRadius.circular(10),
        image: DecorationImage(image: AssetImage(path), fit: BoxFit.cover),
      ),
      child: const Center(child: Icon(Icons.image, size: 50, color: Colors.white54)), // Icon hiện khi chưa có ảnh
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(width: 10),
          Text(value, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}