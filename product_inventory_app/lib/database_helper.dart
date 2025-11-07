// lib/database_helper.dart

import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'grocery_item.dart';

class DatabaseHelper {
  // Singleton pattern
  DatabaseHelper._privateConstructor();
  static final DatabaseHelper instance = DatabaseHelper._privateConstructor();

  static Database? _database;
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  // --- Step 5: Create database ---
  Future<Database> _initDatabase() async {
    // Get the directory path for both Android and iOS to store database.
    Directory documentsDirectory = await getApplicationDocumentsDirectory();
    String path = join(documentsDirectory.path, "grocery.db"); // Your DB name
    
    // Open the database and create it if it doesn't exist
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  // --- Step 6 (Part 1): Create Table ---
  // SQL code to create the grocery_items table
  Future _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE grocery_items (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        quantity INTEGER NOT NULL,
        isChecked INTEGER NOT NULL DEFAULT 0
      )
    ''');
  }

  // --- Step 6 (Part 2): CRUD Operations ---

  // CREATE (Insert)
  Future<int> insert(GroceryItem item) async {
    Database db = await instance.database;
    // insert returns the id of the newly inserted row
    return await db.insert('grocery_items', item.toMap());
  }

  // READ (Query all items)
  Future<List<GroceryItem>> getAllItems() async {
    Database db = await instance.database;
    final List<Map<String, dynamic>> maps = await db.query('grocery_items');

    // Convert the List<Map<String, dynamic>> into a List<GroceryItem>.
    return List.generate(maps.length, (i) {
      return GroceryItem.fromMap(maps[i]);
    });
  }

  // UPDATE
  Future<int> update(GroceryItem item) async {
    Database db = await instance.database;
    // update returns the number of rows affected
    return await db.update(
      'grocery_items',
      item.toMap(),
      where: 'id = ?', // Use '?' to prevent SQL injection
      whereArgs: [item.id],
    );
  }

  // DELETE
  Future<int> delete(int id) async {
    Database db = await instance.database;
    // delete returns the number of rows affected
    return await db.delete(
      'grocery_items',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}