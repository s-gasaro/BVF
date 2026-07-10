import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import 'login_screen.dart';
import 'student_home.dart';
import 'startup_home.dart';
import 'admin_home.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    if (!auth.isLoggedIn) {
      return const LoginScreen();
    }

    switch (auth.user!.role) {
      case 'student':
        return const StudentHome();
      case 'startup':
        return const StartupHome();
      case 'admin':
        return const AdminHome();
      default:
        return const StudentHome();
    }
  }
}