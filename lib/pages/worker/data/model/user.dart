enum UserRole {
  customer,
  worker,
  admin,
}

class User {
  final String id;
  final String firstName;
  final String lastName;
  final String phone;
  final String email;
  final String? avatarUrl;
  final UserRole role;
  final bool isActive;

  const User({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.phone,
    required this.email,
    this.avatarUrl,
    required this.role,
    this.isActive = true,
  });
}