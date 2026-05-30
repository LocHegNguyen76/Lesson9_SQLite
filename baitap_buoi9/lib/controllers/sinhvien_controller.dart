import '../models/sinhvien.dart';
import '../utils/database_helper2.dart';

class SinhVienController {
  final DatabaseHelper _dbHelper = DatabaseHelper();

  Future<void> insertSinhVien(SinhVien sv) async {
    final db = await _dbHelper.database;
    await db.insert('sinhvien', sv.toMap());
  }

  Future<void> updateSinhVien(SinhVien sv) async {
    final db = await _dbHelper.database;
    await db.update('sinhvien', sv.toMap(), where: 'id = ?', whereArgs: [sv.id]);
  }

  Future<void> deleteSinhVien(int id) async {
    final db = await _dbHelper.database;
    await db.delete('sinhvien', where: 'id = ?', whereArgs: [id]);
  }

  Future<List<SinhVien>> fetchSinhVien() async {
    final db = await _dbHelper.database;
    final List<Map<String, dynamic>> maps = await db.query('sinhvien');
    return maps.map((map) => SinhVien.fromMap(map)).toList();
  }
}