import '../model/user.dart';

abstract class AuthRepository {
  Future<bool> sendOtp(String phone);

  Future<User?> verifyOtp({
    required String phone,
    required String otp,
  });

  Future<User?> register({
    required String firstName,
    required String lastName,
    required String phone,
    required String email,
    required UserRole role,
});
  Future<void> logout();

  User? get currentUser;
}