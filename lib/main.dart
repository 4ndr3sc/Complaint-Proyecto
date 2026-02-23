import 'package:flutter/material.dart';
import 'features/auth/presentation/pages/login_page.dart';
import 'features/auth/presentation/pages/services_page.dart';
import 'features/pqr/presentation/pages/home_page.dart';
import 'features/pqr/presentation/pages/services_page.dart';
import 'features/pqr/presentation/pages/pqr_history_page.dart';
import 'features/pqr/presentation/pages/create_pqr_page.dart';
import 'features/auth/presentation/pages/profile_page.dart';
import 'features/pqr/presentation/pages/billing_page.dart';
import 'features/auth/presentation/pages/register_page.dart';
import 'features/auth/presentation/pages/forgot_password_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SateliteConnect',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF1A237E),
        useMaterial3: true,
      ),
      // Pantalla de Login
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginPage(),
        '/home': (context) => const HomePage(),
        '/register': (context) => const RegisterPage(),
        '/services': (context) => const ServicesPage(),
        '/pqr_history': (context) => const PqrHistoryPage(),
        '/create_pqr': (context) => const CreatePqrPage(),
        '/profile': (context) => const ProfilePage(),
        '/billing': (context) => const BillingPage(),
        '/forgot-password': (context) => const ForgotPasswordPage(),
      },

    );
  }
}