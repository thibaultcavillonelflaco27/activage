class AuthService {
  // Démo: un seul compte “en dur”
  static const demoEmail = "patrickdupont@gmail.com";
  static const demoPassword = "12345";

  Future<bool> login(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return email.trim().toLowerCase() == demoEmail && password == demoPassword;
  }

  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 150));
  }
}
