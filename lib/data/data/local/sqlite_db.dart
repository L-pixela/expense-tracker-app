import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

Future<Database> openMyDB() async {
  final dbPath = await getDatabasesPath();
  final path = join(dbPath, 'expense_tracker.db');
  final database = await openDatabase(
    path,
    version: 1,
    onCreate: (db, version) async {},
  );
  return database;
}
