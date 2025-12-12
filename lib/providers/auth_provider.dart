import 'package:flutter/material.dart';
import '../services/auth_services.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();

  bool _isLoggedIn = false;
  bool get isLoggedIn => _isLoggedIn;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    final result = await _authService.login(email, password);

    _isLoading = false;

    if (result) {
      _isLoggedIn = true;
      notifyListeners();
      return true;
    }

    notifyListeners();
    return false;
  }

  void logout() {
    _isLoggedIn = false;
    notifyListeners();
  }
}
