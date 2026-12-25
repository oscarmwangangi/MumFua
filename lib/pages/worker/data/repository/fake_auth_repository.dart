import 'package:mam_fua/pages/worker/data/model/user.dart';
import '../fake_user.dart';
import 'package:mam_fua/pages/worker/data/repository/auth_repository.dart';

class FakeAuthRepository implements AuthRepository {
  final List<User> _user = List.from(fakeUsers);

  String? _pendingPhone;
  User? _currentUser;

  @override
  User? get currentUser => _currentUser;

  @override
  Future<bool> sendOtp(String phone) async {
    await Future.delayed(const Duration(seconds: 1));

    final exists = _user.any((user) => user.phone == phone);

    if (!exists) return false;

    _pendingPhone = phone;

    return true;
  }

  @override
  Future<User?> verifyOtp({
    required String phone,
    required String otp,
  }) async {
    await Future.delayed(const Duration(seconds: 1));

    if (phone != _pendingPhone || otp != '123456') {
      return null;
    }

    try {
      final user = _user.firstWhere(
        (user) => user.phone == phone && user.isActive,
      );
      _currentUser = user;
      _pendingPhone = null;

      return user;
    } catch (_) {
      return null;
    }
  }

  @override
  Future<User?> register({
    required String firstName,
    required String lastName,
    required String phone,
    required String email,
    required UserRole role,
  }) async {
    final exists = _user.any((user) => user.phone == phone);

    if (exists) return null;

    final user = User(
      id: 'user-${_user.length + 1}',
      firstName: firstName,
      lastName: lastName,
      phone: phone,
      email: email,
      role: role,
    );
    _user.add(user);
    _currentUser = user;
    return user;
  }

  @override
  Future<void> logout() async {
    _currentUser = null;
    _pendingPhone = null;
  }
}
