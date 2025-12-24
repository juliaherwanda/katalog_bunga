import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/flower.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('flowers.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const textType = 'TEXT NOT NULL';
    const intType = 'INTEGER NOT NULL';

    await db.execute('''
      CREATE TABLE favorites (
        id $idType,
        name $textType,
        scientific_name $textType,
        description $textType,
        image_url $textType,
        category $textType,
        origin $textType,
        care_level $textType,
        is_favorite $intType
      )
    ''');

    await db.execute('''
      CREATE TABLE my_flowers (
        id $idType,
        name $textType,
        scientific_name $textType,
        description $textType,
        image_url $textType,
        category $textType,
        origin $textType,
        care_level $textType,
        is_favorite $intType
      )
    ''');
  }

  // CRUD Operations for Favorites
  Future<int> addFavorite(Flower flower) async {
    final db = await database;
    return await db.insert('favorites', flower.toDatabase());
  }

  Future<List<Flower>> getFavorites() async {
    final db = await database;
    final result = await db.query('favorites', orderBy: 'name ASC');
    return result.map((json) => Flower.fromDatabase(json)).toList();
  }

  Future<int> removeFavorite(int id) async {
    final db = await database;
    return await db.delete('favorites', where: 'id = ?', whereArgs: [id]);
  }

  Future<bool> isFavorite(int id) async {
    final db = await database;
    final result = await db.query(
      'favorites',
      where: 'id = ?',
      whereArgs: [id],
    );
    return result.isNotEmpty;
  }

  // CRUD Operations for My Flowers
  Future<int> addMyFlower(Flower flower) async {
    final db = await database;
    return await db.insert('my_flowers', flower.toDatabase());
  }

  Future<List<Flower>> getMyFlowers() async {
    final db = await database;
    final result = await db.query('my_flowers', orderBy: 'name ASC');
    return result.map((json) => Flower.fromDatabase(json)).toList();
  }

  Future<int> updateMyFlower(Flower flower) async {
    final db = await database;
    return await db.update(
      'my_flowers',
      flower.toDatabase(),
      where: 'id = ?',
      whereArgs: [flower.id],
    );
  }

  Future<int> deleteMyFlower(int id) async {
    final db = await database;
    return await db.delete('my_flowers', where: 'id = ?', whereArgs: [id]);
  }

  Future close() async {
    final db = await database;
    db.close();
  }
}