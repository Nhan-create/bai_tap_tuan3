import 'package:flutter/material.dart';

class BaiTap04 extends StatelessWidget {
  const BaiTap04({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Bài 04: Thông tin Nhóm"), backgroundColor: Colors.purple),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Thông tin chung của nhóm
            const Card(
              color: Colors.purple,
              child: ListTile(
                leading: Icon(Icons.groups, color: Colors.white, size: 40),
                title: Text("Nhóm: Siêu Chiến Binh", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)),
                subtitle: Text("Mã nhóm: N01 - Số lượng: 3 thành viên", style: TextStyle(color: Colors.white70)),
              ),
            ),
            const SizedBox(height: 20),
            const Align(alignment: Alignment.centerLeft, child: Text("Danh sách thành viên:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
            const SizedBox(height: 10),

            // Danh sách 3 thành viên
            _buildMemberCard("Nguyễn Văn A", "200121001", "Nhóm trưởng", "assets/images/avatar.jpg"),
            _buildMemberCard("Trần Thị B", "200121002", "Thành viên", "assets/images/avatar.jpg"),
            _buildMemberCard("Lê Văn C", "200121003", "Thành viên", "assets/images/avatar.jpg"),
          ],
        ),
      ),
    );
  }

  Widget _buildMemberCard(String name, String id, String role, String imgPath) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: CircleAvatar(backgroundImage: AssetImage(imgPath), radius: 25),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text("MSSV: $id"),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: role == "Nhóm trưởng" ? Colors.red : Colors.blue,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(role, style: const TextStyle(color: Colors.white, fontSize: 12)),
        ),
      ),
    );
  }
}