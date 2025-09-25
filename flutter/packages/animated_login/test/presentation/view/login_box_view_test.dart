import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:animated_login/animated_login.dart';
import 'package:animated_login/application/usecases/sign_in.dart';
import 'package:animated_login/application/usecases/sign_out.dart';
import 'package:animated_login/data/gateways/fake_auth_gateway.dart';

void main() {
  group('LoginBoxView (widget)', () {
    late LoginBoxViewModel vm;

    Widget _makeApp(LoginBoxViewModel viewModel) {
      return MaterialApp(
        home: Scaffold(
          body: Center(child: LoginBoxView(viewModel: viewModel)),
        ),
      );
    }

    setUp(() {
      final gw = FakeAuthGateway(latency: Duration.zero);
      vm = LoginBoxViewModel(
        signIn: SignInUseCase(gw),
        signOut: SignOutUseCase(gw),
      );
    });

    tearDown(() {
      vm.dispose();
    });

    testWidgets('shows validation error when submitting empty fields', (
      tester,
    ) async {
      await tester.pumpWidget(_makeApp(vm));

      await tester.tap(find.widgetWithText(ElevatedButton, 'Sign in'));
      await tester.pump();
      await tester.pumpAndSettle();

      // L’email viene validata per prima
      expect(find.byKey(const Key('loginErrorText')), findsOneWidget);
      expect(find.text('Invalid email'), findsOneWidget);
    });

    testWidgets('successful login: shows loader then completes without error', (
      tester,
    ) async {
      await tester.pumpWidget(_makeApp(vm));

      // Enter valid credentials
      await tester.enterText(
        find.bySemanticsLabel('Email'),
        'paolo@example.com',
      );
      await tester.enterText(find.bySemanticsLabel('Password'), 'password123');

      // Submit
      await tester.tap(find.widgetWithText(ElevatedButton, 'Sign in'));
      await tester.pump(); // triggers Submitting → loader should appear

      // Loader visible during submit
      expect(find.byType(CircularProgressIndicator), findsOneWidget);

      // Wait for completion
      await tester.pumpAndSettle();

      // ✅ No error shown on success
      expect(find.byKey(const Key('loginErrorText')), findsNothing);

      // ViewModel recorded success
      expect(vm.state.successUsername, 'paolo');
    });

    testWidgets('shows validation error when submitting empty fields', (
      tester,
    ) async {
      await tester.pumpWidget(_makeApp(vm));

      await tester.tap(find.widgetWithText(ElevatedButton, 'Sign in'));
      await tester.pump();
      await tester.pumpAndSettle();

      // L’email viene validata per prima
      expect(find.byKey(const Key('loginErrorText')), findsOneWidget);
      expect(find.text('Invalid email'), findsOneWidget);
    });
  });
}
