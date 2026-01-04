import 'package:sqflite/sqflite.dart';
import 'package:expense_tracking/data/data/local/database_helper.dart';
import 'package:expense_tracking/data/repository/saving_repository.dart';
import 'package:expense_tracking/data/dto/saving_dto.dart';
import 'package:expense_tracking/models/saving.dart';

class LocalSavingRepository implements SavingRepository {
  final dbHelper = DatabaseHelper();
  final tableName = 'savings';

  @override
  Future<void> addSaving(Saving saving) async {
    final db = await dbHelper.database;
    await db.insert(
      tableName,
      SavingDto.toJson(saving),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  @override
  Future<void> deleteSaving(int id) async {
    final db = await dbHelper.database;
    await db.delete(
      tableName,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  @override
  Future<List<Saving>> getSavings() async {
    final db = await dbHelper.database;
    final maps = await db.query(
      tableName,
      orderBy: 'createdAt DESC',
    );

    return maps.map((map) => SavingDto.fromJson(map)).toList();
  }

  @override
  Future<void> updateSaving(Saving saving) async {
    final db = await dbHelper.database;
    await db.update(
      tableName,
      SavingDto.toJson(saving),
      where: 'id = ?',
      whereArgs: [saving.id],
    );
  }

  @override
  Future<Saving?> getSavingById(int id) async {
    final db = await dbHelper.database;
    final maps = await db.query(
      tableName,
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );

    if (maps.isEmpty) return null;
    return SavingDto.fromJson(maps.first);
  }

  @override
  Future<List<Saving>> getActiveSavings() async {
    final db = await dbHelper.database;
    final maps = await db.query(
      tableName,
      where: 'savedAmount < targetAmount',
      orderBy: 'createdAt DESC',
    );

    return maps.map((data) => SavingDto.fromJson(data)).toList();
  }

  @override
  Future<double> getTotalSaved() async {
    final db = await dbHelper.database;
    final result = await db.rawQuery(
      'SELECT SUM(savedAmount) as total FROM $tableName',
    );

    final total = result.first['total'];
    return (total is num) ? total.toDouble() : 0.0;
  }

  @override
  Future<double> getTotalTargetAmount() async {
    final db = await dbHelper.database;
    final result = await db.rawQuery(
      'SELECT SUM(targetAmount) as total FROM $tableName',
    );

    final total = result.first['total'];
    return (total is num) ? total.toDouble() : 0.0;
  }
}
