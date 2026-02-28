import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'auth_provider.dart';

class ForgetPasswordState {
  final String email;
  final String newPassword;
  final String confirmNewPassword;
  final bool isLoading;
  final String? errorMessage;
  final bool isSuccess;

  const ForgetPasswordState({
    this.email = '',
    this.newPassword = '',
    this.confirmNewPassword = '',
    this.isLoading = false,
    this.errorMessage,
    this.isSuccess = false,
  });

  ForgetPasswordState copyWith({
    String? email,
    String? newPassword,
    String? confirmNewPassword,
    bool? isLoading,
    String? errorMessage,
    bool? isSuccess,
  }) {
    return ForgetPasswordState(
      email: email ?? this.email,
      newPassword: newPassword ?? this.newPassword,
      confirmNewPassword: confirmNewPassword ?? this.confirmNewPassword,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
      isSuccess: isSuccess ?? this.isSuccess,
    );
  }

  bool get isEmailValid =>
      RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);

  bool get isPasswordValid =>
      newPassword.length >= 8 && newPassword == confirmNewPassword;
}

class ForgetPasswordNotifier extends Notifier<ForgetPasswordState> {
  @override
  ForgetPasswordState build() => const ForgetPasswordState();

  // Étape 1 — StepForget
  void setEmail(String value) => state = state.copyWith(email: value);

  // Étape 2 — StepReset
  void setNewPassword(String value) =>
      state = state.copyWith(newPassword: value);
  void setConfirmNewPassword(String value) =>
      state = state.copyWith(confirmNewPassword: value);

  // Vérifier que l'email existe en base avant de passer au StepReset
  Future<bool> verifyEmail() async {
    if (!state.isEmailValid) {
      state = state.copyWith(errorMessage: 'Email invalide');
      return false;
    }

    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      final repository = ref.read(authRepositoryProvider);
      final exists = await repository.emailAlreadyExists(state.email);

      if (!exists) {
        state = state.copyWith(
          isLoading: false,
          errorMessage: 'Aucun compte trouvé avec cet email',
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

  Future<bool> submitResetPassword() async {
    if (!state.isEmailValid) {
      state = state.copyWith(errorMessage: 'Email invalide');
      return false;
    }
    if (!state.isPasswordValid) {
      state = state.copyWith(
        errorMessage:
            'Les mots de passe ne correspondent pas ou font moins de 8 caractères',
      );
      return false;
    }

    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      final newPasswordHash = _hashPassword(state.newPassword);

      // Appeler le UseCase reset password
      final useCase = ref.read(resetPasswordUseCaseProvider);
      await useCase(email: state.email, newPasswordHash: newPasswordHash);

      state = state.copyWith(isLoading: false, isSuccess: true);
      return true;
    } on Exception catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString().replaceAll('Exception: ', ''),
      );
      return false;
    }
  }

  void reset() => state = const ForgetPasswordState();

  String _hashPassword(String password) {
    final bytes = utf8.encode(password);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }
}

final forgetPasswordProvider =
    NotifierProvider<ForgetPasswordNotifier, ForgetPasswordState>(() {
      return ForgetPasswordNotifier();
    });
