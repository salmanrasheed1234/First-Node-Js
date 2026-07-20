import 'package:flutter/foundation.dart';

enum AuthStatus { idle, loading, authenticated, error }

class AuthProvider extends ChangeNotifier {
  AuthStatus _status = AuthStatus.idle;
  String? _errorMessage;
  String? _loggedInEmail;

  AuthStatus get status => _status;
  String? get errorMessage => _errorMessage;
  String? get loggedInEmail => _loggedInEmail;
  bool get isAuthenticated => _status == AuthStatus.authenticated;

  /// Simulates a login request. Replace the body with a real API call.
  Future<void> login(String email, String password) async {
    _status = AuthStatus.loading;
    _errorMessage = null;
    notifyListeners();

    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));

    // Demo credentials — swap this block for an HTTP call when ready
    if (email == 'admin@fresh.com' && password == 'password123') {
      _loggedInEmail = email;
      _status = AuthStatus.authenticated;
    } else {
      _errorMessage = 'Invalid email or password.';
      _status = AuthStatus.error;
    }

    notifyListeners();
  }

  void logout() {
    _status = AuthStatus.idle;
    _loggedInEmail = null;
    _errorMessage = null;
    notifyListeners();
  }

  /// Clear any previous error so the UI resets gracefully
  void clearError() {
    if (_status == AuthStatus.error) {
      _status = AuthStatus.idle;
      _errorMessage = null;
      notifyListeners();
    }
  }
}
