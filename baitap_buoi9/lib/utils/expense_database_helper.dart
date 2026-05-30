import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class ExpenseDatabaseHelper {
  static final ExpenseDatabaseHelper _instance =
      ExpenseDatabaseHelper._internal();

  static Database? _database;

  ExpenseDatabaseHelper._internal();

  factory ExpenseDatabaseHelper() => _instance;

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'chi_tieu.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE chi_tieu (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            noiDung TEXT,
            soTien REAL,
            ghiChu TEXT
          )
        ''');
      },
    );
  }
}