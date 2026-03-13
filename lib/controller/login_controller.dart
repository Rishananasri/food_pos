import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class LoginController extends ChangeNotifier {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final String fixedUsername = "bearer";
  final int fixedPassword = 123;

  bool login() {
    final Box authBox = Hive.box('authBox');
    try {
      if (usernameController.text.trim().toLowerCase() == fixedUsername &&
          int.parse(passwordController.text.trim()) == fixedPassword) {
        authBox.put('isLoggedIn', true);
        return true;
      }
    } catch (e) {
      return false; 
    }
    return false;
  }

  void logout() {
    final Box authBox = Hive.box('authBox'); 
    authBox.put('isLoggedIn', false);
  }
}
