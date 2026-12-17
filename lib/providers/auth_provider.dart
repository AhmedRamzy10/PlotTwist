import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '/services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService;

  User? _user;
  bool _isInitialized = false;

  AuthProvider(this._authService) {
    _authService.authStateChanges.listen((user) {
      _user = user;
      _isInitialized = true;
      notifyListeners();
    });
  }

  User? get user => _user;

  bool get isLoggedIn => _user != null;

  bool get isInitialized => _isInitialized;

  String? get username => _user?.displayName;

  Future<void> register({
    required String username,
    required String email,
    required String password,
  }) async {
    await _authService.register(
      username: username,
      email: email,
      password: password,
    );
  }

  Future<void> login({required String email, required String password}) async {
    await _authService.login(email: email, password: password);
  }

  Future<void> logout() async {
    await _authService.signOut();
  }
}
