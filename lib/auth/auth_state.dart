import 'package:flutter/foundation.dart';
import 'auth_service.dart';

class AuthState extends ChangeNotifier {
  final AuthService _service = AuthService();

  bool isLoggedIn = false;
  String? email;

  Future<String?> login(String email, String password) async {
    final ok = await _service.login(email, password);
    if (!ok) return "Email ou mot de passe incorrect.";

    isLoggedIn = true;
    this.email = email.trim();
    notifyListeners();
    return null; // pas d'erreur
  }

  Future<void> logout() async {
    await _service.logout();
    isLoggedIn = false;
    email = null;
    notifyListeners();
  }
}
