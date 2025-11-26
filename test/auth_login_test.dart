import 'package:flutter_test/flutter_test.dart';
import 'package:mp_testing/auth_service.dart';

class AuthLogic {
  final AuthService authService;
  AuthLogic(this.authService);

  Future<String> signIn(String email, String password) async {
    try {
      final ok = await authService.signIn(email, password);
      return ok ? 'success' : 'failure';
    } catch (e) {
      return 'error: ${e.toString()}';
    }
  }
}

void main() {
  test('AuthLogic handles success from auth service', () async {
    final service = FakeAuthServiceSuccess();
    final logic = AuthLogic(service);
    final result = await logic.signIn('a@b.com', 'pass');
    expect(result, 'success');
  });

  test('AuthLogic handles failure from auth service (throws)', () async {
    final service = FakeAuthServiceFailure();
    final logic = AuthLogic(service);
    final result = await logic.signIn('a@b.com', 'wrong');
    expect(result.startsWith('error'), isTrue);
  });
}
