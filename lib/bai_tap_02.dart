// File: lib/bai_tap_02.dart
import 'package:flutter/material.dart';

class BaiTap02 extends StatelessWidget {
  const BaiTap02({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Bài 02: Thông tin Đồ án"),
        backgroundColor: Colors.teal,
      ),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            Icon(Icons.book, size: 80, color: Colors.teal),
            SizedBox(height: 10),
            Text("QUẢN LÝ CỬA HÀNG BÁNH NGỌT", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.teal)),
            SizedBox(height: 20),
            Card(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Row(children: [Text("Mã đề tài: ", style: TextStyle(fontWeight: FontWeight.bold)), Text("DA_2024")]),
                    Divider(),
                    Row(children: [Text("GVHD: ", style: TextStyle(fontWeight: FontWeight.bold)), Text("ThS. Nguyễn Văn A")]),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}