import 'package:sqflite/sqflite.dart';
import 'package:expense_tracking/data/data/local/database_helper.dart';
import 'package:expense_tracking/data/repository/budget_repository.dart';
import 'package:expense_tracking/data/dto/budget_dto.dart';
import 'package:expense_tracking/models/budget.dart';

class LocalBudgetRepository implements BudgetRepository {
  final dbHelper = DatabaseHelper();
  final tableName = 'budgets';

  @override
  Future<void> addBudget(Budget budget) async {
    final db = await dbHelper.database;
    await db.insert(
      tableName,
      BudgetDto.toJson(budget),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  @override
  Future<void> deleteBudget(int id) async {
    final db = await dbHelper.database;
    await db.delete(
      tableName,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  @override
  Future<List<Budget>> getBudgets() async {
    final db = await dbHelper.database;
    final maps = await db.query(
      tableName,
      orderBy: 'createdAt DESC',
    );

    return maps.map((map) => BudgetDto.fromJson(map)).toList();
  }

  @override
  Future<void> updateBudget(Budget budget) async {
    final db = await dbHelper.database;
    await db.update(
      tableName,
      BudgetDto.toJson(budget),
      where: 'id = ?',
      whereArgs: [budget.id],
    );
  }

  @override
  Future<List<Budget>> getBudgetsByCategory(int categoryId) async {
    final db = await dbHelper.database;
    final maps = await db.query(
      tableName,
      where: 'category_id = ?',
      whereArgs: [categoryId],
      orderBy: 'createdAt DESC',
    );

    return maps.map((data) => BudgetDto.fromJson(data)).toList();
  }

  @override
  Future<Budget?> getActiveBudgetForCategory(int categoryId) async {
    final db = await dbHelper.database;
    final now = DateTime.now().toIso8601String();

    final maps = await db.query(
      tableName,
      where: 'category_id = ? AND fromDate <= ? AND toDate >= ?',
      whereArgs: [categoryId, now, now],
      orderBy: 'createdAt DESC',
      limit: 1,
    );

    if (maps.isEmpty) return null;
    return BudgetDto.fromJson(maps.first);
  }

  @override
  Future<List<Budget>> getActiveBudgets() async {
    final db = await dbHelper.database;
    final now = DateTime.now().toIso8601String();

    final maps = await db.query(
      tableName,
      where: 'fromDate <= ? AND toDate >= ?',
      whereArgs: [now, now],
      orderBy: 'createdAt DESC',
    );

    return maps.map((data) => BudgetDto.fromJson(data)).toList();
  }
}
