import 'package:sqflite/sqflite.dart';
import 'package:expense_tracking/data/data/local/database_helper.dart';
import 'package:expense_tracking/data/repository/expense_repository.dart';
import 'package:expense_tracking/data/dto/expense_dto.dart';
import 'package:expense_tracking/models/expense.dart';

class LocalExpenseRepository implements ExpenseRepository {
  final dbHelper = DatabaseHelper();
  final tableName = 'expenses';

  @override
  Future<void> addExpense(Expense expense) async {
    final db = await dbHelper.database;
    await db.insert(
      tableName,
      ExpenseDto.toJson(expense),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  @override
  Future<void> deleteExpense(int id) async {
    final db = await dbHelper.database;
    await db.delete(
      tableName,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  @override
  Future<List<Expense>> getExpenses() async {
    final db = await dbHelper.database;
    final maps = await db.query(
      tableName,
      orderBy: 'date DESC',
    );

    return maps.map((map) => ExpenseDto.fromJson(map)).toList();
  }

  @override
  Future<void> updateExpense(Expense expense) async {
    final db = await dbHelper.database;
    await db.update(
      tableName,
      ExpenseDto.toJson(expense),
      where: 'id = ?',
      whereArgs: [expense.id],
    );
  }

  @override
  Future<List<Expense>> getExpenseByCategory(int id) async {
    final db = await dbHelper.database;
    final maps = await db.query(
      tableName,
      where: 'categoryId = ?',
      whereArgs: [id],
    );

    return maps.map((data) => ExpenseDto.fromJson(data)).toList();
  }

  @override
  Future<double> getTotalByCategory(int categoryId) async {
    final db = await dbHelper.database;
    final result = await db.rawQuery(
      'SELECT SUM(amount) as total FROM $tableName WHERE category_id = ?',
      [categoryId],
    );

    final total = result.first['total'];
    return (total is num) ? total.toDouble() : 0.0;
  }
}
