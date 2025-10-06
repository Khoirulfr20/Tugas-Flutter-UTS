import 'package:flutter/material.dart';
import '../screens/auth/login_page.dart';
import '../screens/auth/register_page.dart';
import '../screens/auth/forgot_password_page.dart';
import '../screens/profile/profile_page.dart';
import '../screens/dashboard/dashboard_page.dart';
import 'app_routes.dart';

class AppPages {
  static const initial = AppRoutes.login;

  static final routes = <String, WidgetBuilder>{
    AppRoutes.login: (context) => const LoginPage(),
    AppRoutes.register: (context) => const RegisterPage(),
    AppRoutes.forgotPassword: (context) => const ForgotPasswordPage(),
    AppRoutes.profile: (context) => const ProfilePage(),
    AppRoutes.dashboard: (context) => const DashboardPage(),

    // dummy page sementara
    AppRoutes.krs: (context) => const DummyPage(title: "Halaman KRS"),
    AppRoutes.hasilStudi: (context) => const DummyPage(title: "Halaman Hasil Studi"),
    AppRoutes.pembayaran: (context) => const DummyPage(title: "Halaman Pembayaran"),
  };
}

class DummyPage extends StatelessWidget {
  final String title;
  const DummyPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Text(title, style: const TextStyle(fontSize: 20)),
      ),
    );
  }
}
