import 'package:flutter/material.dart';
import 'login_view.dart';

class HomeView extends StatelessWidget {
  static const route = '/home';
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final username = ModalRoute.of(context)?.settings.arguments as String? ?? 'user';
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Login completed successfully ✅',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text('Welcome, $username!'),
            const SizedBox(height: 24),
            FilledButton.tonal(
              onPressed: () {
                Navigator.of(context).pushReplacementNamed(LoginView.route);
              },
              child: const Text('Log out'),
            ),
          ],
        ),
      ),
    );
  }
}
