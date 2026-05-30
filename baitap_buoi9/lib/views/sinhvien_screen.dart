import 'package:flutter/material.dart';
import '../controllers/sinhvien_controller.dart';
import '../models/sinhvien.dart';
import 'sinhvien_detail.dart';

class SinhVienScreen extends StatefulWidget {
  @override
  _SinhVienScreenState createState() => _SinhVienScreenState();
}

class _SinhVienScreenState extends State<SinhVienScreen> {
  List<SinhVien> _students = [];
  final SinhVienController _controller = SinhVienController();

  @override
  void initState() {
    super.initState();
    _fetchStudents();
  }

  void _fetchStudents() async {
    final students = await _controller.fetchSinhVien();
    setState(() {
      _students = students;
    });
  }

  void _showAddStudentDialog() {
    final nameController = TextEditingController();
    final emailController = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Thêm Sinh Viên'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nameController, decoration: InputDecoration(labelText: 'Tên Sinh Viên')),
            TextField(controller: emailController, decoration: InputDecoration(labelText: 'Email')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text('Hủy')),
          ElevatedButton(
            onPressed: () async {
              SinhVien sv = SinhVien(name: nameController.text, email: emailController.text);
              await _controller.insertSinhVien(sv);
              Navigator.pop(context);
              _fetchStudents();
            },
            child: Text('Lưu'),
          ),
        ],
      ),
    );
  }

  void _openDetail(SinhVien sv) async {
    bool? updated = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => SinhVienDetailScreen(sv: sv)),
    );
    if (updated == true) _fetchStudents();
  }

  void _deleteStudent(SinhVien sv) async {
    await _controller.deleteSinhVien(sv.id!);
    _fetchStudents();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Quản lý Sinh Viên')),
      body: ListView.builder(
        itemCount: _students.length,
        itemBuilder: (context, index) {
          final sv = _students[index];
          return Card(
            margin: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
            child: ListTile(
              title: Text(sv.name),
              subtitle: Text(sv.email),
              trailing: IconButton(
                icon: Icon(Icons.delete, color: Colors.red),
                onPressed: () => _deleteStudent(sv), // nút xóa riêng
              ),
              onTap: () => _openDetail(sv), // mở chi tiết
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddStudentDialog,
        child: Icon(Icons.add),
      ),
    );
  }
}