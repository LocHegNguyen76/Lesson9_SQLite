import 'package:flutter/material.dart';
import '../models/sinhvien.dart';
import '../controllers/sinhvien_controller.dart';

class SinhVienDetailScreen extends StatefulWidget {
  final SinhVien sv;
  const SinhVienDetailScreen({Key? key, required this.sv}) : super(key: key);

  @override
  _SinhVienDetailScreenState createState() => _SinhVienDetailScreenState();
}

class _SinhVienDetailScreenState extends State<SinhVienDetailScreen> {
  late TextEditingController nameController;
  late TextEditingController emailController;
  final SinhVienController _controller = SinhVienController();

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.sv.name);
    emailController = TextEditingController(text: widget.sv.email);
  }

  void _updateStudent() async {
    widget.sv.name = nameController.text;
    widget.sv.email = emailController.text;
    await _controller.updateSinhVien(widget.sv);
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Thông tin chi tiết của sinh viên')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: nameController, decoration: InputDecoration(labelText: 'Tên Sinh Viên')),
            TextField(controller: emailController, decoration: InputDecoration(labelText: 'Email')),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextButton(onPressed: () => Navigator.pop(context), child: Text('Hủy')),
                ElevatedButton(onPressed: _updateStudent, child: Text('Cập nhật')),
              ],
            )
          ],
        ),
      ),
    );
  }
}