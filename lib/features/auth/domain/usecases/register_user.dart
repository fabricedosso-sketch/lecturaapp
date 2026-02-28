import 'package:lectura/features/auth/domain/entities/user.dart';
import 'package:lectura/features/auth/domain/repositories/auth_repository.dart';

class RegisterUser {
  final AuthRepository repository;

  RegisterUser(this.repository);

  Future<int> call(User user) async {
    // Règle métier : vérifier que l'email n'est pas déjà pris
    final exists = await repository.emailAlreadyExists(user.email);
    if (exists) {
      throw Exception('Cet email est déjà utilisé');
    }

    // Règle métier : le mot de passe doit être hashé avant insertion
    // (dans un vrai projet, utiliser bcrypt ou crypto)
    if (user.passwordHash.isEmpty) {
      throw Exception('Le mot de passe ne peut pas être vide');
    }

    return await repository.registerUser(user);
  }
}