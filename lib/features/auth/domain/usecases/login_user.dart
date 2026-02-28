import 'package:lectura/features/auth/domain/entities/user.dart';
import 'package:lectura/features/auth/domain/repositories/auth_repository.dart';

class LoginUser {
  final AuthRepository repository;

  LoginUser(this.repository);

  Future<User> call({
    required String email,
    required String password,
  }) async {
    if (email.isEmpty || password.isEmpty) {
      throw Exception('Email et mot de passe requis');
    }

    final user = await repository.loginUser(
      email: email,
      password: password,
    );

    if (user == null) {
      throw Exception('Email ou mot de passe incorrect');
    }

    return user;
  }
}