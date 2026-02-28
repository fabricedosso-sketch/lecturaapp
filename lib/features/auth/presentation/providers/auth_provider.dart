import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lectura/features/auth/data/datasources/auth_local_datasource.dart';
import 'package:lectura/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:lectura/features/auth/domain/entities/user.dart';
import 'package:lectura/features/auth/domain/repositories/auth_repository.dart';
import 'package:lectura/features/auth/domain/usecases/check_auth_status.dart';
import 'package:lectura/features/auth/domain/usecases/login_user.dart';
import 'package:lectura/features/auth/domain/usecases/register_user.dart';
import 'package:lectura/features/auth/domain/usecases/reset_password.dart';
import 'package:lectura/shared/database/database_helper.dart';

// Providers d'infrastructure pour câbler les couches entre elles (DB → datasource → repo → usecase)
final databaseHelperProvider = Provider<DatabaseHelper>((ref) {
  return DatabaseHelper();
});

final authDatasourceProvider = Provider<AuthLocalDatasource>((ref) {
  return AuthLocalDatasourceImpl(ref.watch(databaseHelperProvider));
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl(ref.watch(authDatasourceProvider));
});

// UseCases
final registerUserUseCaseProvider = Provider<RegisterUser>((ref) {
  return RegisterUser(ref.watch(authRepositoryProvider));
});

final loginUserUseCaseProvider = Provider<LoginUser>((ref) {
  return LoginUser(ref.watch(authRepositoryProvider));
});

final checkAuthStatusUseCaseProvider = Provider<CheckAuthStatus>((ref) {
  return CheckAuthStatus(ref.watch(authRepositoryProvider));
});


class AuthState {
  final bool isAuthenticated;
  final User? currentUser;
  final int? userId;
  final bool isLoading;
  final String? errorMessage;

  const AuthState({
    this.isAuthenticated = false,
    this.currentUser,
    this.userId,
    this.isLoading = true, 
    this.errorMessage,
  });

  AuthState copyWith({
    bool? isAuthenticated,
    User? currentUser,
    bool? isLoading,
    String? errorMessage,
  }) {
    return AuthState(
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      currentUser: currentUser ?? this.currentUser,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }
}

class AuthNotifier extends Notifier<AuthState> {
  @override
  AuthState build() => const AuthState();

  // Appelé par SplashScreen au démarrage
  Future<void> checkAuthStatus(int? savedUserId) async {
    state = state.copyWith(isLoading: true);
    try {
      final useCase = ref.read(checkAuthStatusUseCaseProvider);
      final user = await useCase(savedUserId);

      state = state.copyWith(
        isLoading: false,
        isAuthenticated: user != null,
        currentUser: user,
      );
    } catch (_) {
      state = state.copyWith(isLoading: false, isAuthenticated: false);
    }
  }

  // Appelé après une inscription réussie
  void onRegisterSuccess(User user) {
    state = state.copyWith(
      isAuthenticated: true,
      currentUser: user,
      isLoading: false,
    );
  }

  // Appelé depuis une page de connexion (à venir)
  Future<bool> login({required String email, required String password}) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final useCase = ref.read(loginUserUseCaseProvider);
      final user = await useCase(email: email, password: password);
      state = state.copyWith(
        isLoading: false,
        isAuthenticated: true,
        currentUser: user,
      );
      return true;
    } catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
      return false;
    }
  }

  // Déconnexion
  void logout() {
    state = const AuthState(isLoading: false);
  }
}

final authStateProvider = NotifierProvider<AuthNotifier, AuthState>(() {
  return AuthNotifier();
});

// À ajouter dans auth_provider.dart — en bas du fichier

// ═══════════════════════════════════════════════════
// SECTION — État du formulaire de connexion
// ═══════════════════════════════════════════════════

class SignInFormState {
  final String email;
  final String password;
  final bool isLoading;
  final String? errorMessage;

  const SignInFormState({
    this.email = '',
    this.password = '',
    this.isLoading = false,
    this.errorMessage,
  });

  SignInFormState copyWith({
    String? email,
    String? password,
    bool? isLoading,
    String? errorMessage,
  }) {
    return SignInFormState(
      email: email ?? this.email,
      password: password ?? this.password,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }
}

class SignInNotifier extends Notifier<SignInFormState> {
  @override
  SignInFormState build() => const SignInFormState();

  void setEmail(String value) => state = state.copyWith(email: value);
  void setPassword(String value) => state = state.copyWith(password: value);

  Future<bool> submitSignIn() async {
    if (state.email.isEmpty || state.password.isEmpty) {
      state = state.copyWith(errorMessage: 'Veuillez remplir tous les champs');
      return false;
    }

    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      // Appeler AuthNotifier.login() qui met à jour authStateProvider
      final success = await ref.read(authStateProvider.notifier).login(
        email: state.email,
        password: state.password,
      );

      if (!success) {
        // L'erreur est déjà dans authStateProvider, on la recopie ici
        final authError = ref.read(authStateProvider).errorMessage;
        state = state.copyWith(
          isLoading: false,
          errorMessage: authError ?? 'Email ou mot de passe incorrect',
        );
        return false;
      }

      state = state.copyWith(isLoading: false);
      return true;

    } on Exception catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString().replaceAll('Exception: ', ''),
      );
      return false;
    }
  }

  void reset() => state = const SignInFormState();
}
final resetPasswordUseCaseProvider = Provider<ResetPassword>((ref) {
  return ResetPassword(ref.watch(authRepositoryProvider));
});

final signInProvider =
    NotifierProvider<SignInNotifier, SignInFormState>(() {
  return SignInNotifier();
});