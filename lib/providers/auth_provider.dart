import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';

class AuthProvider extends ChangeNotifier {
  bool _isLoggedIn = false;
  String _userName = '';
  String _userEmail = '';

  bool get isLoggedIn => _isLoggedIn;
  String get userName => _userName;
  String get userEmail => _userEmail;

  AuthProvider() {
    _loadUserData();
  }

  void _loadUserData() {
    final box = Hive.box('userBox');
    _isLoggedIn = box.get('isLoggedIn', defaultValue: false);
    _userName = box.get('userName', defaultValue: '');
    _userEmail = box.get('userEmail', defaultValue: '');
    notifyListeners();
  }

  Future<bool> login(String email, String password) async {
    // Simulated login - in real app, connect to Firebase Auth
    await Future.delayed(const Duration(seconds: 1));
    
    if (email.isNotEmpty && password.length >= 6) {
      _isLoggedIn = true;
      _userEmail = email;
      _userName = email.split('@')[0];
      
      final box = Hive.box('userBox');
      await box.put('isLoggedIn', true);
      await box.put('userName', _userName);
      await box.put('userEmail', _userEmail);
      
      notifyListeners();
      return true;
    }
    return false;
  }

  Future<bool> register(String name, String email, String password) async {
    // Simulated registration
    await Future.delayed(const Duration(seconds: 1));
    
    if (name.isNotEmpty && email.isNotEmpty && password.length >= 6) {
      _isLoggedIn = true;
      _userName = name;
      _userEmail = email;
      
      final box = Hive.box('userBox');
      await box.put('isLoggedIn', true);
      await box.put('userName', _userName);
      await box.put('userEmail', _userEmail);
      
      notifyListeners();
      return true;
    }
    return false;
  }

  Future<void> logout() async {
    _isLoggedIn = false;
    _userName = '';
    _userEmail = '';
    
    final box = Hive.box('userBox');
    await box.clear();
    
    notifyListeners();
  }
}
