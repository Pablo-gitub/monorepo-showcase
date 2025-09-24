import 'package:animated_login/application/usecases/sign_in.dart';
import 'package:animated_login/application/usecases/sign_out.dart';
import 'package:animated_login/data/gateways/fake_auth_gateway.dart';
import 'package:flutter/material.dart';
import 'package:animated_login/animated_login.dart';

void main() => runApp(const ExampleApp());

class ExampleApp extends StatelessWidget {
  const ExampleApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'animated_login example',
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: const ExamplePage(),
    );
  }
}

class ExamplePage extends StatefulWidget {
  const ExamplePage({super.key});
  @override
  State<ExamplePage> createState() => _ExamplePageState();
}

class _ExamplePageState extends State<ExamplePage> {
  late final LoginBoxViewModel _vm;
  @override
  void initState() {
    super.initState();
    final gw = FakeAuthGateway();
    _vm = LoginBoxViewModel(
      signIn: SignInUseCase(gw),
      signOut: SignOutUseCase(gw),
      initialEmail: 'paolo@example.com',
    );
  }
  @override
  void dispose() {
    _vm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('animated_login — example')),
      body: SafeArea(
        child: LoginBoxView(viewModel: _vm),
      ),
    );
  }
}