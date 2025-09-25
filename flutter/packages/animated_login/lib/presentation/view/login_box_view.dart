import 'package:flutter/material.dart';
import '../viewmodel/login_box_view_model.dart';

/// A responsive login box composed of two text fields (email/password)
/// and a primary action button. The view is *blind*: it binds to the
/// [LoginBoxViewModel] state and forwards user intents to it.
class LoginBoxView extends StatefulWidget {
  /// The ViewModel that owns state and operations for this view.
  final LoginBoxViewModel viewModel;

  const LoginBoxView({super.key, required this.viewModel});

  @override
  State<LoginBoxView> createState() => _LoginBoxViewState();
}

/// Internal state for [LoginBoxView].
/// Holds input controllers and wires UI widgets to the ViewModel.
class _LoginBoxViewState extends State<LoginBoxView> {
  late final TextEditingController _emailCtrl;
  late final TextEditingController _passCtrl;

  /// Initializes controllers from the initial ViewModel state.
  @override
  void initState() {
    super.initState();
    final s = widget.viewModel.state;
    _emailCtrl = TextEditingController(text: s.email);
    _passCtrl = TextEditingController(text: s.password);
  }

  /// Disposes text controllers to avoid memory leaks.
  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  /// Builds a responsive card that renders the current login state via
  /// [ValueListenableBuilder]. The UI disables inputs while submitting and
  /// displays an inline error message when present.
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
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

                        if (state.errorMessage != null) ...[
                          Text(
                            state.errorMessage!,
                            key: const Key('loginErrorText'),
                            style: TextStyle(color: Theme.of(context).colorScheme.error),
                          ),
                          const SizedBox(height: 8),
                        ],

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
