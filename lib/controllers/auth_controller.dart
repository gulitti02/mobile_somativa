import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../models/user_model.dart';

// Simple auth controller using AuthService. Keeps minimal state for UI.
class AuthController extends ChangeNotifier {
  final AuthService _service = AuthService();
  UserModel? currentUser;
  bool isLoading = false;

  Future<bool> login(String email, String password) async {
    isLoading = true;
    notifyListeners();
    try {
      final user = await _service.login(email, password);
      if (user != null) {
        currentUser = UserModel(id: user.uid, email: user.email ?? '');
        return true;
      }
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> register(String email, String password) async {
    isLoading = true;
    notifyListeners();
    try {
      final user = await _service.register(email, password);
      return user != null;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    await _service.logout();
    currentUser = null;
    notifyListeners();
  }
}
