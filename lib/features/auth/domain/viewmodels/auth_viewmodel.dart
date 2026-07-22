import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../data/repositories/auth_repository.dart';
import '../../../../core/routing/route_names.dart';

class AuthViewModel extends ChangeNotifier {
  final AuthRepository _repository = AuthRepository();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setError(String? message) {
    _errorMessage = message;
    notifyListeners();
  }

  Future<void> login(BuildContext context, String email, String password) async {
    if (email.isEmpty || password.isEmpty) {
      _setError('Please fill in all fields');
      return;
    }
    
    if (!RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(email)) {
      _setError('Please enter a valid email address');
      return;
    }

    _setLoading(true);
    _setError(null);

    try {
      await _repository.login(email.trim(), password);
      _setLoading(false);
      if (context.mounted) {
        if (email.trim().toLowerCase() == 'admin@gmail.com') {
          Navigator.pushReplacementNamed(context, RouteNames.adminDashboard);
        } else {
          Navigator.pushReplacementNamed(context, RouteNames.universitySelection);
        }
      }
    } on FirebaseAuthException catch (e) {
      _setLoading(false);
      _setError(_getFriendlyErrorMessage(e.code));
    } catch (e) {
      _setLoading(false);
      _setError('An unexpected error occurred. Please try again.');
    }
  }

  Future<void> signup(BuildContext context, String fullName, String email, String password) async {
    if (fullName.isEmpty || email.isEmpty || password.isEmpty) {
      _setError('Please fill in all fields');
      return;
    }

    if (!RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(email)) {
      _setError('Please enter a valid email address');
      return;
    }

    if (password.length < 6) {
      _setError('Password must be at least 6 characters long');
      return;
    }

    _setLoading(true);
    _setError(null);

    try {
      await _repository.signup(email.trim(), password);
      _setLoading(false);
      if (context.mounted) {
        Navigator.pushReplacementNamed(context, RouteNames.universitySelection);
      }
    } on FirebaseAuthException catch (e) {
      _setLoading(false);
      _setError(_getFriendlyErrorMessage(e.code));
    } catch (e) {
      _setLoading(false);
      _setError('An unexpected error occurred. Please try again.');
    }
  }

  String _getFriendlyErrorMessage(String code) {
    switch (code) {
      case 'user-not-found':
        return 'No user found for that email.';
      case 'wrong-password':
        return 'Wrong password provided for that user.';
      case 'email-already-in-use':
        return 'The account already exists for that email.';
      case 'invalid-email':
        return 'The email address is not valid.';
      case 'weak-password':
        return 'The password provided is too weak.';
      case 'network-request-failed':
        return 'Network error. Please check your connection.';
      case 'invalid-credential':
        return 'Invalid email or password.';
      default:
        return 'Authentication failed. Please try again.';
    }
  }
}
