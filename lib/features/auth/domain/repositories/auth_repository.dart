import 'package:lectura/features/auth/domain/entities/user.dart';

abstract class AuthRepository {
  // Inscrire un nouvel utilisateur → retourne l'id généré
  Future<int> registerUser(User user);

  // Connecter un utilisateur existant → retourne l'User ou null si introuvable
  Future<User?> loginUser({required String email, required String password});

  // Récupérer un utilisateur par son id → utilisé pour recharger la session
  Future<User?> getUserById(int id);

  // Vérifier si un email est déjà utilisé → utile avant d'enregistrer
  Future<bool> emailAlreadyExists(String email);

  // Mettre à jour le mot de passe
  Future<void> updatePassword({
    required String email,
    required String newPasswordHash,
  });
}
