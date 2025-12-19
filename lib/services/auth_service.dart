class AuthService {
  AuthService._internal();
  static final AuthService instance = AuthService._internal();
  String? _email;
  String? _password;
  bool get isLoggedIn => _email != null;
  Future<bool> register(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _email = email;
    _password = password;
    return true;
  }

  Future<bool> login(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 300));
    // Si aucun compte enregistre, on accepte le premier login comme inscription
    if (_email == null) {
      if (password.length >= 6) {
        _email = email;
        _password = password;
        return true;
      }
      return false;
    }
    return _email == email && _password == password;
  }

  void logout() {
    _email = null;
    _password = null;
  }
}
