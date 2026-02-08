import 'package:flutter/material.dart';

class BaiTap05 extends StatelessWidget {
  const BaiTap05({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Bài 05: Giới thiệu Ngành học"), backgroundColor: Colors.indigo),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset('assets/images/logo_huit_01.png', height: 150, fit: BoxFit.contain, errorBuilder: (_,__,___) => const Icon(Icons.school, size: 100, color: Colors.indigo)),
            const SizedBox(height: 10),
            const Text("KHOA CÔNG NGHỆ THÔNG TIN", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.indigo)),
            const Text("Trường ĐH Công Thương TP.HCM", style: TextStyle(fontSize: 16, color: Colors.grey)),
            const Divider(thickness: 2),

            // Ngành CNTT
            _buildMajorSection(
              "Công nghệ Thông tin (CNTT)",
              "Đào tạo kỹ sư phần mềm, phát triển ứng dụng di động, web và hệ thống thông tin. Sinh viên được trang bị kiến thức vững chắc về lập trình và quy trình phát triển phần mềm.",
              Icons.computer,
              Colors.blue,
            ),

            // Ngành ATTT
            _buildMajorSection(
              "An toàn Thông tin (ATTT)",
              "Đào tạo chuyên gia bảo mật, an ninh mạng, phòng chống tấn công và bảo vệ dữ liệu. Cơ hội nghề nghiệp trong lĩnh vực quản trị mạng và bảo mật hệ thống.",
              Icons.security,
              Colors.green,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMajorSection(String title, String desc, IconData icon, Color color) {
    return Container(
      margin: const EdgeInsets.all(10),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: color, width: 2),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(icon, size: 40, color: color),
              const SizedBox(width: 10),
              Expanded(child: Text(title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: color))),
            ],
          ),
          const SizedBox(height: 10),
          Text(desc, style: const TextStyle(fontSize: 16), textAlign: TextAlign.justify),
        ],
      ),
    );
  }
}