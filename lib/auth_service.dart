abstract class AuthService {
  Future<bool> signIn(String email, String password);
}

class FakeAuthServiceSuccess implements AuthService {
  @override
  Future<bool> signIn(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 50));
    return true;
  }
}

class FakeAuthServiceFailure implements AuthService {
  @override
  Future<bool> signIn(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 50));
    throw Exception('Invalid credentials');
  }
}
