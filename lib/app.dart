import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'auth/auth_state.dart';
import 'models/user_profile.dart';
import 'screens/login_screen.dart';
import 'screens/onboarding_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static const bleu = Color(0xFF4A90A4);
  static const vert = Color(0xFF8FB9A8);
  static const creme = Color(0xFFF5F1EB);
  static const anthracite = Color(0xFF2F2F2F);

  @override
  Widget build(BuildContext context) {
    final scheme = ColorScheme.fromSeed(
      seedColor: bleu,
      brightness: Brightness.light,
    );

    final theme = ThemeData(
      useMaterial3: true,
      colorScheme: scheme.copyWith(
        primary: bleu,
        secondary: vert,
        surface: creme,
        onSurface: anthracite,
        onPrimary: Colors.white,
      ),
      scaffoldBackgroundColor: creme,
      appBarTheme: const AppBarTheme(
        backgroundColor: creme,
        foregroundColor: anthracite,
        elevation: 0,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: bleu,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          padding: const EdgeInsets.symmetric(vertical: 14),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white.withOpacity(0.75),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthState()),
        ChangeNotifierProvider(create: (_) => UserProfile()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Activage',
        theme: theme,
        home: const _Root(),
      ),
    );
  }
}

class _Root extends StatelessWidget {
  const _Root();

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthState>();
    return auth.isLoggedIn ? const OnboardingScreen() : const LoginScreen();
  }
}
