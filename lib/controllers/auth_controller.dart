import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../models/user_model.dart';

// Simple auth controller using AuthService. Keeps minimal state for UI.
class AuthController extends ChangeNotifier {
  final AuthService _service = AuthService();
  UserModel? currentUser;
  bool isLoading = false;

  /// Attempts login. Returns null on success, or an error message on failure.
  Future<String?> login(String email, String password) async {
    isLoading = true;
    notifyListeners();
    try {
      final user = await _service.login(email, password);
      if (user != null) {
        currentUser = UserModel(id: user.uid, email: user.email ?? '');
        return null;
      }
      return 'Erro ao logar';
    } catch (e) {
      return e.toString().replaceFirst('Exception: ', '');
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  /// Attempts register. Returns null on success, or an error message on failure.
  Future<String?> register(String email, String password) async {
    isLoading = true;
    notifyListeners();
    try {
      final user = await _service.register(email, password);
      if (user != null) return null;
      return 'Erro ao registrar';
    } catch (e) {
      return e.toString().replaceFirst('Exception: ', '');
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
