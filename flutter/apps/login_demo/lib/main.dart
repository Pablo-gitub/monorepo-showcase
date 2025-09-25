import 'package:flutter/material.dart';
import 'views/splash_view.dart';
import 'views/login_view.dart';
import 'views/home_view.dart';

void main() => runApp(const LoginDemoApp());

class LoginDemoApp extends StatelessWidget {
  const LoginDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Login Demo',
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),
      initialRoute: SplashView.route,
      routes: {
        SplashView.route: (_) => const SplashView(),
        LoginView.route: (_) => const LoginView(),
        HomeView.route: (_) => const HomeView(),
      },
    );
  }
}
