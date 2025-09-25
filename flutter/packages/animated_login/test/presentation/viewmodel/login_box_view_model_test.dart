import 'package:test/test.dart';

import 'package:animated_login/presentation/viewmodel/login_box_view_model.dart';
import 'package:animated_login/data/gateways/fake_auth_gateway.dart';
import 'package:animated_login/application/usecases/sign_in.dart';
import 'package:animated_login/application/usecases/sign_out.dart';

LoginBoxViewModel makeVm() {
  final gw = FakeAuthGateway(latency: Duration.zero);
  return LoginBoxViewModel(
    signIn: SignInUseCase(gw),
    signOut: SignOutUseCase(gw),
    initialEmail: '',
  );
}

void main() {
  group('LoginBoxViewModel', () {
    test('initial state', () {
      final vm = makeVm();
      final s = vm.state;
      expect(s.email, '');
      expect(s.password, '');
      expect(s.obscured, isTrue);
      expect(s.isSubmitting, isFalse);
      expect(s.errorMessage, isNull);
      expect(s.successUsername, isNull);
      vm.dispose();
    });

    test('setEmail / setPassword update state and clear messages', () {
      final vm = makeVm();
      vm.setEmail('paolo@example.com');
      vm.setPassword('secret!');
      final s = vm.state;
      expect(s.email, 'paolo@example.com');
      expect(s.password, 'secret!');
      expect(s.errorMessage, isNull);
      expect(s.successUsername, isNull);
      vm.dispose();
    });

    test('toggleObscured flips flag', () {
      final vm = makeVm();
      final before = vm.state.obscured;
      vm.toggleObscured();
      expect(vm.state.obscured, isNot(before));
      vm.dispose();
    });

    test('submit -> success path', () async {
      final vm = makeVm();
      vm.setEmail('paolo@example.com');
      vm.setPassword('password123');

      final f = vm.submit();
      expect(vm.state.isSubmitting, isTrue);

      await f;
      final s = vm.state;
      expect(s.isSubmitting, isFalse);
      expect(s.successUsername, 'paolo');
      expect(s.errorMessage, isNull);
      vm.dispose();
    });

    test('submit -> invalid email (validation error)', () async {
      final vm = makeVm();
      vm.setEmail('invalid');
      vm.setPassword('password123');

      await vm.submit();
      final s = vm.state;
      expect(s.isSubmitting, isFalse);
      expect(s.errorMessage, isNotNull);
      expect(s.successUsername, isNull);
      vm.dispose();
    });

    test('submit -> wrong password (auth error)', () async {
      final vm = makeVm();
      vm.setEmail('paolo@example.com');
      vm.setPassword('nope');

      await vm.submit();
      final s = vm.state;
      expect(s.isSubmitting, isFalse);
      expect(s.errorMessage, isNotNull); // e.g. "invalid_credentials"
      expect(s.successUsername, isNull);
      vm.dispose();
    });
  });
}
