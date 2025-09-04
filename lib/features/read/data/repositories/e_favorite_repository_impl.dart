import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';


class EFavoriteRepositoryImpl implements EFavoriteRepository {
  static final EFavoriteRepositoryImpl instance = EFavoriteRepositoryImpl._init();
  static Database? _database;

  EFavoriteRepositoryImpl._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'favorite_ebooks.db');
    _database = await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
    return _database!;
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE favorite_ebooks(
        id TEXT PRIMARY KEY,
        title TEXT NOT NULL,
        author TEXT,
        image TEXT,
        lastReadPage INTEGER
      )
    ''');
  }

  @override
  Future<void> addEBookToFavorites(String bookId) async {
    final db = await database;
    // burada kitap verisini modelden çekip insert etmelisin
    // örnek: kitap zaten local modelde var varsayalım
    final ebook = await getEBookById(bookId); // senin veri kaynağından
    await db.insert(
      'favorite_ebooks',
      ebook.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  @override
  Future<void> removeEBookFromFavorites(String bookId) async {
    final db = await database;
    await db.delete(
      'favorite_ebooks',
      where: 'id = ?',
      whereArgs: [bookId],
    );
  }

  @override
  Future<List<EBook>> getFavoriteEBooks() async {
    final db = await database;
    final maps = await db.query('favorite_ebooks');
    return maps.map((e) => EBookModel.fromMap(e).toEntity()).toList();
  }

  Future<EBookModel> getEBookById(String id) async {
    // Burada network veya cache’den kitabı alıp model oluşturmalısın
    throw UnimplementedError();
  }
}
