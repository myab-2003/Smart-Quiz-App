import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum UserType { normal, admin, none }

class UserProvider extends ChangeNotifier {
  bool _isLoggedIn = false;
  UserType _userType = UserType.none;

  bool get isLoggedIn => _isLoggedIn;
  UserType get userType => _userType;

  Future<void> login(UserType type) async {
    _isLoggedIn = true;
    _userType = type;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', true);
    await prefs.setString('userType', type.toString());
    notifyListeners();
  }

  Future<void> logout() async {
    _isLoggedIn = false;
    _userType = UserType.none;
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    notifyListeners();
  }

  Future<void> loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    _isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
    String? type = prefs.getString('userType');
    if (type == UserType.admin.toString()) {
      _userType = UserType.admin;
    } else if (type == UserType.normal.toString()) {
      _userType = UserType.normal;
    } else {
      _userType = UserType.none;
    }
    notifyListeners();
  }
}
