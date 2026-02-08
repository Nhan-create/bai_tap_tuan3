// File: lib/bai_tap_01.dart
import 'package:flutter/material.dart';

class BaiTap01 extends StatelessWidget {
  const BaiTap01({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bài 01: Thông tin sinh viên'),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              const Center(
                child: CircleAvatar(
                  radius: 75,
                  backgroundImage: AssetImage('assets/images/avatar.jpg'), // Đảm bảo đã có ảnh
                ),
              ),
              const SizedBox(height: 20),
              _buildLine('Họ và tên:', 'Nguyễn Văn A', Colors.blue),
              _buildLine('MSSV:', '2001221234', Colors.red),
              _buildLine('Lớp:', '13DHTH02', Colors.red),
              _buildLine('Khoa:', 'Công nghệ thông tin', Colors.red),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLine(String label, String value, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 100, child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16))),
          Expanded(child: Text(value, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 16))),
        ],
      ),
    );
  }
}