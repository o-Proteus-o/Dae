class MockAuthService {
  Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String password,
    required String confirmPassword,
    required String gender,
    required String role,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return {
      'id': 1,
      'name': name,
      'email': email,
      'gender': gender,
      'role': role,
      'token': 'mock_token_123',
    };
  }

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return {
      'id': 1,
      'name': 'Mock User',
      'email': email,
      'gender': 'male',
      'role': 'student',
      'token': 'mock_token_123',
    };
  }

  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 100));
  }
}
