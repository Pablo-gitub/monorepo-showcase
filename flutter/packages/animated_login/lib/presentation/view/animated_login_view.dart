import 'package:flutter/widgets.dart';
import '../viewmodel/animated_login_viewmodel.dart';

/// Public widget for the login UI.
/// Binds to a [LoginViewModel] provided by the app or by a future factory.
class AnimatedLoginView extends StatelessWidget {
  final LoginViewModel viewModel;

  const AnimatedLoginView({
    super.key,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    // Minimal placeholder for now; real UI comes next.
    return const SizedBox.shrink();
  }
}
