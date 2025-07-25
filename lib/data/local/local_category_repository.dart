import 'package:expense_tracking/data/data/local/database_helper.dart';
import 'package:expense_tracking/data/dto/category_dto.dart';
import 'package:expense_tracking/data/repository/category_repository.dart';
import 'package:expense_tracking/models/category.dart';
import 'package:sqflite/sqflite.dart';

class LocalCategoryRepository implements CategoryRepository {
  final dbHelper = DatabaseHelper();
  final tableName = 'categories';

  @override
  Future<void> addCategory(Category category) async {
    final db = await dbHelper.database;
    final data = CategoryDto.toJson(category);
    await db.insert(
      tableName,
      data,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  @override
  Future<void> deleteCategory(int id) async {
    final db = await dbHelper.database;
    await db.delete(
      tableName,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  @override
  Future<List<Category>> getCategories() async {
    final db = await dbHelper.database;
    final maps = await db.query(
      tableName,
      orderBy: 'date DESC',
    );

    return maps.map((map) => CategoryDto.fromJson(map)).toList();
  }

  @override
  Future<void> updateCategory(Category category) async {
    final db = await dbHelper.database;
    await db.update(
      tableName,
      CategoryDto.toJson(category),
      where: 'id = ?',
      whereArgs: [category.id],
    );
  }

  @override
  Future<Category> getCategoryById(int id) async {
    final db = await dbHelper.database;
    final data = await db.query(
      tableName,
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );

    if (data.isNotEmpty) {
      return CategoryDto.fromJson(data.first);
    } else {
      throw Exception("Category with $id is not found!");
    }
  }
}
