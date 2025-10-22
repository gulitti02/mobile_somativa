import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  /// Returns the created/signed-in [User] on success.
  /// On failure throws [Exception] with a user-friendly message.
  Future<User?> login(String email, String password) async {
    try {
      final cred = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return cred.user;
    } on FirebaseAuthException catch (e) {
      throw Exception(_mapAuthError(e));
    }
  }

  Future<User?> register(String email, String password) async {
    try {
      final cred = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return cred.user;
    } on FirebaseAuthException catch (e) {
      throw Exception(_mapAuthError(e));
    }
  }

  Future<void> logout() async => _auth.signOut();

  String _mapAuthError(FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-email':
        return 'Email inválido';
      case 'user-disabled':
        return 'Conta desativada';
      case 'user-not-found':
        return 'Usuário não encontrado';
      case 'wrong-password':
        return 'Senha incorreta';
      case 'weak-password':
        return 'Digite uma senha com no mínimo 6 caracteres';
      case 'email-already-in-use':
        return 'Este email já está em uso';
      case 'too-many-requests':
        return 'Muitas tentativas; tente novamente mais tarde';
      case 'operation-not-allowed':
        return 'Operação não per mitida';
      default:
        return e.message ?? 'Erro de autenticação';
    }
  }
}
