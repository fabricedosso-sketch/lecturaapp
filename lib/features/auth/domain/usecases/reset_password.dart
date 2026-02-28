import '../repositories/auth_repository.dart';

class ResetPassword {
  final AuthRepository repository;

  ResetPassword(this.repository);

  Future<void> call({
    required String email,
    required String newPasswordHash,
  }) async {
    // Vérifier que l'email existe bien en base
    final exists = await repository.emailAlreadyExists(email);
    if (!exists) {
      throw Exception('Aucun compte trouvé avec cet email');
    }

    await repository.updatePassword(
      email: email,
      newPasswordHash: newPasswordHash,
    );
  }
}