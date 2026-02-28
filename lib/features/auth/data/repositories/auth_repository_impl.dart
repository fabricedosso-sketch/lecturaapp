import 'package:crypto/crypto.dart'; // Pour hasher le mot de passe
import 'package:lectura/features/auth/data/datasources/auth_local_datasource.dart';
import 'package:lectura/features/auth/data/models/user_model.dart';
import 'package:lectura/features/auth/domain/entities/user.dart';
import 'package:lectura/features/auth/domain/repositories/auth_repository.dart';
import 'dart:convert';

class AuthRepositoryImpl implements AuthRepository {
  final AuthLocalDatasource _datasource;

  AuthRepositoryImpl(this._datasource);

  @override
  Future<int> registerUser(User user) async {
    // Convertir l'entité en modèle avant de l'envoyer au datasource
    final model = UserModel.fromEntity(user);
    return await _datasource.insertUser(model);
  }

  @override
  Future<User?> loginUser({
    required String email,
    required String password,
  }) async {
    // Récupérer l'utilisateur par email
    final model = await _datasource.getUserByEmail(email);
    if (model == null) return null;

    // Vérifier le mot de passe hashé
    final passwordHash = _hashPassword(password);
    if (model.passwordHash != passwordHash) return null;

    return model; // UserModel extends User, compatible directement
  }

  @override
  Future<User?> getUserById(int id) async {
    return await _datasource.getUserById(id);
  }

  @override
  Future<bool> emailAlreadyExists(String email) async {
    return await _datasource.emailExists(email);
  }

  // Méthode privée : hasher le mot de passe avec SHA-256
  // Dans un vrai projet, utiliser bcrypt (package: bcrypt)
  String _hashPassword(String password) {
    final bytes = utf8.encode(password);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  // Dans auth_repository_impl.dart — implémenter la méthode
  @override
  Future<void> updatePassword({
    required String email,
    required String newPasswordHash,
  }) async {
    await _datasource.updatePassword(
      email: email,
      newPasswordHash: newPasswordHash,
    );
  }
}
