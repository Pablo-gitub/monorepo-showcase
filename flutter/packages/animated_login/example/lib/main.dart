import 'package:animated_login/application/usecases/sign_in.dart';
import 'package:animated_login/application/usecases/sign_out.dart';
import 'package:animated_login/data/gateways/fake_auth_gateway.dart';
import 'package:flutter/material.dart';
import 'package:animated_login/animated_login.dart';

/// Entry-point for the example application showcasing the `animated_login`
/// package with a fake in-memory gateway.
void main() => runApp(const ExampleApp());

/// Minimal host app that wires theming and the home page.
class ExampleApp extends StatelessWidget {
  const ExampleApp({super.key});

  /// Builds the root [MaterialApp] with a simple theme and home route.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'animated_login example',
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: const ExamplePage(),
    );
  }
}

/// Example screen embedding the login box widget from the package.
class ExamplePage extends StatefulWidget {
  const ExamplePage({super.key});

  @override
  State<ExamplePage> createState() => _ExamplePageState();
}

/// State for [ExamplePage] that owns the [LoginBoxViewModel] lifecycle.
class _ExamplePageState extends State<ExamplePage> {
  late final LoginBoxViewModel _vm;

  /// Initializes the ViewModel with a [FakeAuthGateway] and default email.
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

  /// Disposes the ViewModel’s resources.
  @override
  void dispose() {
    _vm.dispose();
    super.dispose();
  }

  /// Renders the login box inside a scaffolded page.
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
