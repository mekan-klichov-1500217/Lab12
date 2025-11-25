import 'auth_service.dart';

class AuthManager {
  final AuthService service;

  AuthManager(this.service);

  Future<String> login(String email, String password) async {
    try {
      final ok = await service.signIn(email, password);
      if (ok) return 'ok';
      throw 'login failed';
    } catch (e) {
      rethrow;
    }
  }
}
