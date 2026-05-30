import 'package:baitap_buoi9/views/login_screen.dart';
import 'package:flutter/material.dart';
import '../views/task_screen.dart';
import '../views/sinhvien_screen.dart';
import 'views/chi_tieu_screen.dart';
void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter SQLite Demo',
      debugShowCheckedModeBanner: false,

      // bai 1 : TaskScreen
      // bai 2 : SinhVienScreen
      // baitap 3: ChiTieuScreen
      // baitap4 :LoginScreen

      home: LoginScreen(),
    );
  }
}