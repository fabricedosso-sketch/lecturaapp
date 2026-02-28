
import '../../domain/entities/user.dart';

class UserModel extends User {
  const UserModel({
    super.id,
    required super.lastName,
    required super.firstName,
    required super.dateOfBirthday,
    required super.gender,
    super.avatarPath,
    required super.email,
    required super.phoneNumber,
    required super.passwordHash,
    required super.createdAt,
  });

  // Depuis la DB → Objet Dart
  factory UserModel.fromMap(Map map) {
    return UserModel(
      id: map['id'] as int?,
      lastName: map['last_name'] as String,
      firstName: map['first_name'] as String,
      dateOfBirthday: DateTime.parse(map['date_of_birthday'] as String),
      gender: map['gender'] as String,
      avatarPath: map['avatar_path'] as String?,
      email: map['email'] as String,
      phoneNumber: map['phone_number'] as String,
      passwordHash: map['password_hash'] as String,
      createdAt: DateTime.parse(map['created_at'] as String),
    );
  }

  // Objet Dart → vers la DB
  Map<String, Object?> toMap() {
    return {
      if (id != null) 'id': id,
      'last_name': lastName,
      'first_name': firstName,
      'date_of_birthday': dateOfBirthday.toIso8601String(),
      'gender': gender,
      'avatar_path': avatarPath,
      'email': email,
      'phone_number': phoneNumber,
      'password_hash': passwordHash,
      'created_at': createdAt.toIso8601String(),
    };
  }

  // Convertir une entité User en UserModel
  factory UserModel.fromEntity(User user) {
    return UserModel(
      id: user.id,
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
  }
}