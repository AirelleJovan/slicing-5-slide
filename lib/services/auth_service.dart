import 'dart:async';
import 'package:flutter/foundation.dart';
import '../models/user_model.dart';

class AuthService extends ChangeNotifier {
  // Singleton pattern
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  UserModel? _currentUser;
  bool _isLoggedIn = false;

  UserModel? get currentUser => _currentUser;
  bool get isLoggedIn => _isLoggedIn;

  // Simulate network delay
  Future<void> _delay() => Future.delayed(const Duration(milliseconds: 1500));

  Future<bool> login(String email, String password) async {
    await _delay();

    // Simple mock logic: Accept any valid-looking credentials
    if (email.contains('@') && password.length >= 6) {
      _currentUser = UserModel(
        fullName: email.split('@')[0].toUpperCase(),
        email: email,
        avatarUrl:
            'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&q=80&w=200',
        phoneNumber: '+1 (555) 019-2834',
        bio:
            'Startup Builder & Flutter Developer. Ready to explore the future of mobile applications.',
      );
      _isLoggedIn = true;
      notifyListeners();
      return true;
    }
    return false;
  }

  Future<bool> loginWithGoogle() async {
    await _delay();

    _currentUser = UserModel(
      fullName: 'Google User',
      email: 'user.google@gmail.com',
      avatarUrl:
          'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?auto=format&fit=crop&q=80&w=200',
      phoneNumber: '+1 (555) 4321-098',
      bio: 'Tech enthusiast logged in securely via Google Single Sign-On.',
    );
    _isLoggedIn = true;
    notifyListeners();
    return true;
  }

  Future<bool> register({
    required String fullName,
    required String email,
    required String password,
  }) async {
    await _delay();

    if (fullName.isNotEmpty && email.contains('@') && password.length >= 6) {
      _currentUser = UserModel(
        fullName: fullName,
        email: email,
        avatarUrl:
            'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&q=80&w=200',
        phoneNumber: '+1 (555) 019-2834',
        bio: 'New explorer. Excited to start the journey with this platform!',
      );
      _isLoggedIn = true;
      notifyListeners();
      return true;
    }
    return false;
  }

  Future<void> logout() async {
    await _delay();
    _currentUser = null;
    _isLoggedIn = false;
    notifyListeners();
  }

  void updateProfile({String? fullName, String? phoneNumber, String? bio}) {
    if (_currentUser != null) {
      _currentUser = _currentUser!.copyWith(
        fullName: fullName,
        phoneNumber: phoneNumber,
        bio: bio,
      );
      notifyListeners();
    }
  }
}
