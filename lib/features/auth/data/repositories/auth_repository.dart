import 'package:firebase_auth/firebase_auth.dart';
import '../services/firebase_auth_service.dart';

class AuthRepository {
  final FirebaseAuthService _authService = FirebaseAuthService();

  Future<UserCredential> login(String email, String password) async {
    return await _authService.signIn(email, password);
  }

  Future<UserCredential> signup(String email, String password) async {
    return await _authService.signUp(email, password);
  }

  Future<void> logout() async {
    await _authService.signOut();
  }
}
