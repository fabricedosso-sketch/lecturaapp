import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lectura/features/auth/domain/entities/user.dart';
import 'dart:io';
import 'package:lectura/features/auth/presentation/providers/auth_provider.dart';
import 'package:path_provider/path_provider.dart';

// L'état complet du formulaire d'inscription en 5 étapes
class RegisterFormState {
  // Étape 1 — StepSexual
  final String gender; // 'Homme', 'Femme', 'Autres'

  // Étape 2 — StepProfile
  final String lastName;
  final String firstName;
  final DateTime? dateOfBirthday;

  // Étape 3 — StepImageIdentity
  final File? avatarFile; // Fichier image sélectionné

  // Étape 4 — StepAddress
  final String email;
  final String phoneNumber;

  // Étape 5 — StepFinalize
  final String passwordHash;
  final String confirmPasswordHash;

  // État de l'UI
  final bool isLoading;
  final String? errorMessage;
  final bool isSuccess;

  const RegisterFormState({
    this.gender = 'Homme',
    this.lastName = '',
    this.firstName = '',
    this.dateOfBirthday,
    this.avatarFile,
    this.email = '',
    this.phoneNumber = '',
    this.passwordHash = '',
    this.confirmPasswordHash = '',
    this.isLoading = false,
    this.errorMessage,
    this.isSuccess = false,
  });

  RegisterFormState copyWith({
    String? gender,
    String? lastName,
    String? firstName,
    DateTime? dateOfBirthday,
    File? avatarFile,
    String? email,
    String? phoneNumber,
    String? passwordHash,
    String? confirmPasswordHash,
    bool? isLoading,
    String? errorMessage,
    bool? isSuccess,
  }) {
    return RegisterFormState(
      gender: gender ?? this.gender,
      lastName: lastName ?? this.lastName,
      firstName: firstName ?? this.firstName,
      dateOfBirthday: dateOfBirthday ?? this.dateOfBirthday,
      avatarFile: avatarFile ?? this.avatarFile,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      passwordHash: passwordHash ?? this.passwordHash,
      confirmPasswordHash: confirmPasswordHash ?? this.confirmPasswordHash,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage, // null intentionnellement pour réinitialiser
      isSuccess: isSuccess ?? this.isSuccess,
    );
  }

  // Validation : le mot de passe est-il valide ?
  bool get isPasswordValid =>
      passwordHash.length >= 8 && passwordHash == confirmPasswordHash;

  // Validation : l'email est-il valide ?
  bool get isEmailValid =>
      RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
}

class RegisterNotifier extends Notifier<RegisterFormState> {
  @override
  RegisterFormState build() => const RegisterFormState();

  // --- Méthodes appelées depuis chaque Step ---

  // Étape 1 : StepSexual
  void setGender(String gender) {
    state = state.copyWith(gender: gender);
  }

  // Étape 2 : StepProfile
  void setLastName(String lastName) =>
      state = state.copyWith(lastName: lastName);
  void setFirstName(String firtName) =>
      state = state.copyWith(firstName: firtName);
  void setBirthDate(DateTime dateOfBirthday) =>
      state = state.copyWith(dateOfBirthday: dateOfBirthday);

  // Étape 3 : StepImageIdentity
  void setAvatarFile(File file) => state = state.copyWith(avatarFile: file);

  // Étape 4 : StepAddress
  void setEmail(String email) => state = state.copyWith(email: email);
  void setPhoneNumber(String phoneNumber) =>
      state = state.copyWith(phoneNumber: phoneNumber);

  // Étape 5 : StepFinalize
  void setPassword(String passwordHash) =>
      state = state.copyWith(passwordHash: passwordHash);
  void setConfirmPassword(String confirmPasswordHash) =>
      state = state.copyWith(confirmPasswordHash: confirmPasswordHash);

  // Soumettre l'inscription (appelé au dernier Step)
  Future<bool> submitRegistration() async {
    // ★ Debug temporaire — à supprimer après
    print('=== DEBUG INSCRIPTION ===');
    print('PhoneNumber reçu: "${state.phoneNumber}"');  
    print('Email reçu: "${state.email}"');
    print('isEmailValid: ${state.isEmailValid}');
    print('Password reçu: "${state.passwordHash}"');
    print('ConfirmPassword reçu: "${state.confirmPasswordHash}"');
    print('isPasswordValid: ${state.isPasswordValid}');
    print('LastName reçu: "${state.lastName}"');
    print('FirstName reçu: "${state.firstName}"');
    print('Gender: ${state.gender}');
    print('dateOfBirthday: ${state.dateOfBirthday}');
    print('=========================');

    // Validations avant envoi
    if (!state.isEmailValid) {
      state = state.copyWith(errorMessage: 'Email invalide');
      return false;
    }
    if (!state.isPasswordValid) {
      state = state.copyWith(
        errorMessage:
            'Les mots de passe ne correspondent pas ou sont trop courts (min. 8 caractères)',
      );
      return false;
    }
    if (state.dateOfBirthday == null) {
      state = state.copyWith(
        errorMessage: 'Veuillez saisir votre date de naissance',
      );
      return false;
    }

    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      // ÉTAPE 1 — Hasher le mot de passe (le clair ne quitte jamais le formulaire)
      final passwordHash = _hashPassword(state.passwordHash);

      // ÉTAPE 2 — Sauvegarder l'avatar dans un dossier permanent
      String? savedAvatarPath;
      if (state.avatarFile != null) {
        savedAvatarPath = await _saveAvatarToAppDirectory(state.avatarFile!);
      }

      // ÉTAPE 3 — Construire l'entité User
      final user = User(
        lastName: state.lastName,
        firstName: state.firstName,
        dateOfBirthday: state.dateOfBirthday!,
        gender: state.gender,
        avatarPath: savedAvatarPath,
        email: state.email,
        phoneNumber: state.phoneNumber,
        passwordHash: passwordHash, // ← hash, jamais le mot de passe en clair
        createdAt: DateTime.now(),
      );

      // ÉTAPE 4 — Appeler le UseCase
      final useCase = ref.read(registerUserUseCaseProvider);
      final newUserId = await useCase(user);

      // ÉTAPE 5 — Reconstruire l'User avec son id et notifier AuthState
      final registeredUser = User(
        id: newUserId,
        lastName: user.lastName,
        firstName: user.firstName,
        dateOfBirthday: user.dateOfBirthday,
        gender: user.gender,
        avatarPath: user.avatarPath,
        email: user.email,
        phoneNumber: user.phoneNumber,
        passwordHash: user.passwordHash,
        createdAt: user.createdAt,
      );

      ref.read(authStateProvider.notifier).onRegisterSuccess(registeredUser);

      // ÉTAPE 6 — Vider le formulaire
      state = const RegisterFormState(isLoading: false, isSuccess: true);
      return true;
    } on Exception catch (e) {
      // Exemple : "Exception: Cet email est déjà utilisé" lancé par le UseCase
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString().replaceAll('Exception: ', ''),
      );
      return false;
    }
  }

  // Réinitialiser le formulaire (ex: si l'user revient en arrière)
  void reset() => state = const RegisterFormState();

  // --- Méthodes privées ---

  String _hashPassword(String password) {
    final bytes = utf8.encode(password);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  Future<String> _saveAvatarToAppDirectory(File imageFile) async {
    final appDir = await getApplicationDocumentsDirectory();
    final avatarsDir = Directory('${appDir.path}/avatars');
    if (!await avatarsDir.exists()) {
      await avatarsDir.create(recursive: true);
    }
    final fileName = 'avatar_${DateTime.now().millisecondsSinceEpoch}.jpg';
    final savedFile = await imageFile.copy('${avatarsDir.path}/$fileName');
    return savedFile.path;
  }
}

final registerProvider = NotifierProvider<RegisterNotifier, RegisterFormState>(
  () {
    return RegisterNotifier();
  },
);
