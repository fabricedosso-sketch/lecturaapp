import 'package:lectura/features/auth/domain/entities/user.dart';
import 'package:lectura/features/auth/domain/repositories/auth_repository.dart';

class CheckAuthStatus {
  final AuthRepository repository;

  CheckAuthStatus(this.repository);

  // Appelé au démarrage de l'app (SplashScreen)
  // Retourne l'User si une session existe, null sinon
  Future<User?> call(int? savedUserId) async {
    if (savedUserId == null) return null;
    return await repository.getUserById(savedUserId);
  }
}