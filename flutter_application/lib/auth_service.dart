abstract class AuthService {
  Future<bool> signIn(String email, String password);
}

class RealAuthService implements AuthService {
  @override
  Future<bool> signIn(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 200));
    if (email == 'user@example.com' && password == 'pass') return true;
    throw Exception('Invalid credentials');
  }
}
