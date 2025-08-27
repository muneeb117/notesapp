import 'package:flutter/material.dart';

class LoginProvider extends ChangeNotifier {
  bool _isLoading = false;
  bool _showPassword = false;
  bool _showConfirmPassword = false;
  bool _rememberMe = false;

  bool get isLoading => _isLoading;
  bool get showPassword => _showPassword;
  bool get showConfirmPassword => _showConfirmPassword;
  bool get rememberMe => _rememberMe;

  void toggleLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void toggleShowPassword() {
    _showPassword = !_showPassword;
    notifyListeners();
  }

  void toggleShowConfirmPassword() {
    _showConfirmPassword = !_showConfirmPassword;
    notifyListeners();
  }

  void toggleRememberMe(bool? value) {
    _rememberMe = value ?? false;
    notifyListeners();
  }

  void handleLogin(String email, String password) {
    // TODO: Implement login logic
    toggleLoading(true);
    // Simulate login delay
    Future.delayed(const Duration(seconds: 2), () {
      toggleLoading(false);
    });
  }

  @override
  void dispose() {
    super.dispose();
  }
}