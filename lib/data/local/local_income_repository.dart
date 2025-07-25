import 'package:expense_tracking/data/data/local/database_helper.dart';
import 'package:expense_tracking/data/dto/income_dto.dart';
import 'package:expense_tracking/data/repository/income_repository.dart';
import 'package:expense_tracking/models/income.dart';
import 'package:sqflite/sqflite.dart';

class LocalIncomeRepository implements IncomeRepository {
  final DatabaseHelper dbHelper = DatabaseHelper();
  final tableName = 'incomes';

  @override
  Future<void> addIncome(Income income) async {
    final db = await dbHelper.database;
    await db.insert(
      tableName,
      IncomeDto.toJson(income),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  @override
  Future<void> deleteIncome(int id) async {
    final db = await dbHelper.database;
    await db.delete(
      tableName,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  @override
  Future<List<Income>> getIncomes() async {
    final db = await dbHelper.database;
    final maps = await db.query(
      tableName,
      orderBy: 'date DESC',
    );

    return maps.map((map) => IncomeDto.fromJson(map)).toList();
  }

  @override
  Future<void> updateIncome(Income income) async {
    final db = await dbHelper.database;
    await db.update(
      tableName,
      IncomeDto.toJson(income),
      where: 'id = ?',
      whereArgs: [income.id],
    );
  }
}
