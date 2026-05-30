import '../models/chi_tieu.dart';
import '../utils/expense_database_helper.dart';

class ChiTieuController {
  final ExpenseDatabaseHelper _dbHelper = ExpenseDatabaseHelper();

  Future<void> insertChiTieu(ChiTieu chiTieu) async {
    final db = await _dbHelper.database;
    await db.insert('chi_tieu', chiTieu.toMap());
  }

  Future<void> updateChiTieu(ChiTieu chiTieu) async {
    final db = await _dbHelper.database;

    await db.update(
      'chi_tieu',
      chiTieu.toMap(),
      where: 'id = ?',
      whereArgs: [chiTieu.id],
    );
  }

  Future<void> deleteChiTieu(int id) async {
    final db = await _dbHelper.database;

    await db.delete(
      'chi_tieu',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<List<ChiTieu>> fetchChiTieu() async {
    final db = await _dbHelper.database;

    final List<Map<String, dynamic>> maps = await db.query(
      'chi_tieu',
      orderBy: 'id DESC',
    );

    return maps.map((map) => ChiTieu.fromMap(map)).toList();
  }
}