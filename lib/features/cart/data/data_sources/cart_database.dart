import 'package:sanly_kitap/features/cart/data/models/cart_item_model.dart';
import 'package:sanly_kitap/features/cart/domain/entities/cart_item.dart';
import 'package:sqflite/sqflite.dart';
// ignore: depend_on_referenced_packages
import 'package:path/path.dart';

// Sqflite
class CartDatabase {
  static final CartDatabase instance = CartDatabase._init();
  static Database? _database;

  CartDatabase._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB("cart.db");
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE cart (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        bookId INTEGER NOT NULL,
        title TEXT NOT NULL,
        author TEXT NOT NULL,
        price REAL NOT NULL,
        imageUrl TEXT NOT NULL,
        quantity INTEGER NOT NULL,
        description TEXT,
        discountPrice INTEGER
      )
    ''');
  }

  // Insert
  Future<int> insertCartItem(CartItemModel item) async {
    final db = await instance.database;
    return await db.insert(
      'cart',
      item.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Get all items
  Future<List<CartItem>> getCartItems() async {
    final db = await instance.database;
    final result = await db.query('cart');
    return result.map((map) => CartItemModel.fromMap(map)).toList();
  }

  // Update quantity
  Future<int> updateCartItem(CartItemModel item) async {
    final db = await instance.database;
    return await db.update(
      'cart',
      item.toMap(),
      where: 'id = ?',
      whereArgs: [item.id],
    );
  }

  // Delete one item
  Future<int> deleteCartItem(int id) async {
    final db = await instance.database;
    return await db.delete('cart', where: 'id = ?', whereArgs: [id]);
  }

  // Clear cart
  Future<int> clearCart() async {
    final db = await instance.database;
    return await db.delete('cart');
  }

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}
