import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application/auth_manager.dart';
import 'package:flutter_application/auth_service.dart';

/// Manual fake implementations
class FakeAuthSuccess implements AuthService {
  @override
  Future<bool> signIn(String email, String password) async {
    return true;
  }
}

class FakeAuthFailure implements AuthService {
  @override
  Future<bool> signIn(String email, String password) async {
    throw Exception('Network error or invalid credentials');
  }
}

void main() {
  test('AuthManager login success', () async {
    final manager = AuthManager(FakeAuthSuccess());
    final res = await manager.login('a@b.c', 'pwd');
    expect(res, 'ok');
  });

  test('AuthManager login failure throws', () async {
    final manager = AuthManager(FakeAuthFailure());
    expect(manager.login('a@b.c', 'pwd'), throwsException);
  });
}
