
class User {
  final int? id;
  final String lastName;
  final String firstName;
  final String gender;
  final DateTime dateOfBirthday;
  final String email;
  final String phoneNumber;
  final String passwordHash;
  final String? avatarPath;
  final DateTime createdAt;

  const User({
    this.id,
    required this.lastName,
    required this.firstName,
    required this.gender, 
    required this.dateOfBirthday, 
    required this.email,
    required this.phoneNumber,
    required this.passwordHash,
    this.avatarPath,
    required this.createdAt,  
  });

  // Nom d'affichage complet
  String get fullName => '$firstName $lastName';
}