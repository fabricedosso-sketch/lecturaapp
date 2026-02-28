import 'package:lectura/core/constants/app_constants.dart';
import 'package:sqflite/sqflite.dart';
import '../../../../shared/database/database_helper.dart';
import '../models/user_model.dart';

abstract class AuthLocalDatasource {
  Future insertUser(UserModel user);
  Future getUserByEmail(String email);
  Future getUserById(int id);
  Future emailExists(String email);
  Future<void> updatePassword({
    required String email,
    required String newPasswordHash,
  });
}

class AuthLocalDatasourceImpl implements AuthLocalDatasource {
  final DatabaseHelper _dbHelper;

  AuthLocalDatasourceImpl(this._dbHelper);

  @override
  Future insertUser(UserModel user) async {
    final db = await _dbHelper.database;
    return await db.insert(
      AppConstants.tableUsers,
      user.toMap(),
      conflictAlgorithm: ConflictAlgorithm.abort, // Erreur si email dupliqué
    );
  }

  @override
  Future getUserByEmail(String email) async {
    final db = await _dbHelper.database;
    final maps = await db.query(
      AppConstants.tableUsers,
      where: 'email = ?',
      whereArgs: [email],
      limit: 1,
    );
    if (maps.isEmpty) return null;
    return UserModel.fromMap(maps.first);
  }

  @override
  Future getUserById(int id) async {
    final db = await _dbHelper.database;
    final maps = await db.query(
      AppConstants.tableUsers,
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );
    if (maps.isEmpty) return null;
    return UserModel.fromMap(maps.first);
  }

  @override
  Future emailExists(String email) async {
    final db = await _dbHelper.database;
    final result = await db.query(
      AppConstants.tableUsers,
      columns: ['id'],
      where: 'email = ?',
      whereArgs: [email],
      limit: 1,
    );
    return result.isNotEmpty;
  }

  @override
  Future<void> updatePassword({
    required String email,
    required String newPasswordHash,
  }) async {
    final db = await _dbHelper.database;
    await db.update(
      'users',
      {'password_hash': newPasswordHash},
      where: 'email = ?',
      whereArgs: [email],
    );
  }
}
