import 'package:flutter/material.dart';
import 'package:animated_login/animated_login.dart';
import 'package:animated_login/application/usecases/sign_in.dart';
import 'package:animated_login/application/usecases/sign_out.dart';

import '../data/http_auth_gateway.dart';
import 'home_view.dart';

class LoginView extends StatefulWidget {
  static const route = '/login';
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  late final LoginBoxViewModel _vm;

  @override
  void initState() {
    super.initState();

    // API base URL (override con --dart-define=API_URL=...)
    const baseUrl = String.fromEnvironment('API_URL', defaultValue: 'http://localhost:5271');

    final gateway = HttpAuthGateway(baseUrl: baseUrl);
    _vm = LoginBoxViewModel(
      signIn: SignInUseCase(gateway),
      signOut: SignOutUseCase(gateway),
      initialEmail: 'paolo@example.com',
    );

    // Naviga a Home quando successUsername viene valorizzato
    _vm.listenable.addListener(() {
      final s = _vm.state;
      if (s.successUsername != null && mounted) {
        // Post-frame per evitare side-effect durante build
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted) return;
          Navigator.of(context).pushReplacementNamed(HomeView.route, arguments: s.successUsername);
        });
      }
    });
  }

  @override
  void dispose() {
    _vm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign in')),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: LoginBoxView(viewModel: _vm),
          ),
        ),
      ),
    );
  }
}
