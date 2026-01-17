import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseService {
  static final DatabaseService instance = DatabaseService._init();
  static Database? _database;

  DatabaseService._init();

  // ambil database (singleton)
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('dompetku.db');
    return _database!;
  }

  // init database
  Future<Database> _initDB(String fileName) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, fileName);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  // buat tabel
  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE kategori (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama TEXT NOT NULL,
        icon TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE transaksi (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        jumlah REAL NOT NULL,
        jenis TEXT NOT NULL,
        kategori_id INTEGER NOT NULL,
        tanggal TEXT NOT NULL,
        deskripsi TEXT,
        FOREIGN KEY (kategori_id) REFERENCES kategori (id)
      )
    ''');
  }

  // ===================== KATEGORI =====================

  Future<int> insertKategori(Map<String, dynamic> data) async {
    final db = await instance.database;
    return await db.insert('kategori', data);
  }

  Future<List<Map<String, dynamic>>> getAllKategori() async {
    final db = await instance.database;
    return await db.query('kategori');
  }

  // ===================== TRANSAKSI =====================

  Future<int> insertTransaksi(Map<String, dynamic> data) async {
    final db = await instance.database;
    return await db.insert('transaksi', data);
  }

  Future<int> updateTransaksi(Map<String, dynamic> data) async {
  final db = await instance.database;
  return await db.update(
    'transaksi',
    data,
    where: 'id = ?',
    whereArgs: [data['id']],);
  }

  Future<List<Map<String, dynamic>>> getAllTransaksi() async {
    final db = await instance.database;
    return await db.query(
      'transaksi',
      orderBy: 'tanggal DESC',
    );
  }

  Future<List<Map<String, dynamic>>> getLatestTransaksi(int limit) async {
    final db = await instance.database;
    return await db.query(
      'transaksi',
      orderBy: 'tanggal DESC',
      limit: limit,
    );
  }

  // ===================== DELETE =====================

  Future<int> deleteTransaksi(int id) async {
    final db = await instance.database;
    return await db.delete(
      'transaksi',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> deleteKategori(int id) async {
    final db = await instance.database;
    return await db.delete(
      'kategori',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // ===================== CLOSE =====================

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}
