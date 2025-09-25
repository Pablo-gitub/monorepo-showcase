import 'package:flutter/material.dart';
import '../viewmodel/login_box_view_model.dart';

/// A responsive login box with two fields and a Sign in button.
/// The View is blind: it binds to [LoginBoxViewModel] and shows its state.
class LoginBoxView extends StatefulWidget {
  final LoginBoxViewModel viewModel;

  const LoginBoxView({super.key, required this.viewModel});

  @override
  State<LoginBoxView> createState() => _LoginBoxViewState();
}

class _LoginBoxViewState extends State<LoginBoxView> {
  late final TextEditingController _emailCtrl;
  late final TextEditingController _passCtrl;

  @override
  void initState() {
    super.initState();
    final s = widget.viewModel.state;
    _emailCtrl = TextEditingController(text: s.email);
    _passCtrl = TextEditingController(text: s.password);
  }

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        // Simple responsive sizing
        final maxCardWidth = c.maxWidth >= 900
            ? 420.0
            : c.maxWidth >= 600
                ? 480.0
                : double.infinity;

        return Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxCardWidth),
            child: Card(
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: ValueListenableBuilder<LoginBoxState>(
                  valueListenable: widget.viewModel.listenable,
                  builder: (context, state, _) {
                    final isSubmitting = state.isSubmitting;
                    final obscured = state.obscured;

                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Sign in',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 12),

                        // Email
                        TextField(
                          controller: _emailCtrl,
                          enabled: !isSubmitting,
                          keyboardType: TextInputType.emailAddress,
                          decoration: const InputDecoration(
                            labelText: 'Email',
                            border: OutlineInputBorder(),
                          ),
                          onChanged: widget.viewModel.setEmail,
                        ),
                        const SizedBox(height: 12),

                        // Password
                        TextField(
                          controller: _passCtrl,
                          enabled: !isSubmitting,
                          obscureText: obscured,
                          decoration: InputDecoration(
                            labelText: 'Password',
                            border: const OutlineInputBorder(),
                            suffixIcon: IconButton(
                              icon: Icon(obscured ? Icons.visibility : Icons.visibility_off),
                              onPressed: isSubmitting ? null : widget.viewModel.toggleObscured,
                            ),
                          ),
                          onChanged: widget.viewModel.setPassword,
                          onSubmitted: (_) => isSubmitting ? null : widget.viewModel.submit(),
                        ),
                        const SizedBox(height: 16),

                        // Error (from VM)
                        if (state.errorMessage != null) ...[
                          Text(
                            state.errorMessage!,
                            key: const Key('loginErrorText'),
                            style: TextStyle(color: Theme.of(context).colorScheme.error),
                          ),
                          const SizedBox(height: 8),
                        ],

                        // Button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: isSubmitting ? null : widget.viewModel.submit,
                            child: isSubmitting
                                ? const SizedBox(
                                    width: 18,
                                    height: 18,
                                    child: CircularProgressIndicator(strokeWidth: 2),
                                  )
                                : const Text('Sign in'),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
