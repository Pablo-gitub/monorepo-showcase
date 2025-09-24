import 'package:test/test.dart';

import 'package:animated_login/presentation/viewmodel/login_view_model_impl.dart';
import 'package:animated_login/presentation/viewmodel/animated_login_viewmodel.dart';

import 'package:animated_login/data/gateways/fake_auth_gateway.dart';
import 'package:animated_login/application/usecases/sign_in.dart';
import 'package:animated_login/application/usecases/sign_out.dart';

void main() {
  LoginViewModelImpl makeVm() {
    final gw = FakeAuthGateway(latency: Duration.zero);
    final signIn = SignInUseCase(gw);
    final signOut = SignOutUseCase(gw);
    return LoginViewModelImpl(signIn: signIn, signOut: signOut);
  }

  test('initial state is LoginIdle with empty fields', () {
    final vm = makeVm();
    expect(vm.state, isA<LoginIdle>());
    final s = vm.state as LoginIdle;
    expect(s.email, '');
    expect(s.password, '');
    expect(s.obscured, isTrue);
    vm.dispose();
  });

  test('setEmail / setPassword update idle state', () {
    final vm = makeVm();
    vm.setEmail('paolo@example.com');
    vm.setPassword('password123');
    final s = vm.state as LoginIdle;
    expect(s.email, 'paolo@example.com');
    expect(s.password, 'password123');
    vm.dispose();
  });

  test('toggleObscure flips the flag', () {
    final vm = makeVm();
    final before = (vm.state as LoginIdle).obscured;
    vm.toggleObscure();
    final after = (vm.state as LoginIdle).obscured;
    expect(after, isNot(before));
    vm.dispose();
  });

  test('submit success goes Submitting -> Success', () async {
    final vm = makeVm();
    vm.setEmail('paolo@example.com');
    vm.setPassword('password123');

    // Trigger
    final future = vm.submit();
    expect(vm.state, isA<LoginSubmitting>());

    await future;
    expect(vm.state, isA<LoginSuccess>());
    final s = vm.state as LoginSuccess;
    expect(s.username, 'paolo');
    vm.dispose();
  });

  test('invalid email yields Error', () async {
    final vm = makeVm();
    vm.setEmail('paolo'); // invalid
    vm.setPassword('password123');

    await vm.submit();
    expect(vm.state, isA<LoginError>());
    final err = (vm.state as LoginError).message;
    expect(err.toLowerCase(), contains('invalid')); // minimal check
    vm.dispose();
  });

  test('wrong password yields Error', () async {
    final vm = makeVm();
    vm.setEmail('paolo@example.com');
    vm.setPassword('nope');

    await vm.submit();
    expect(vm.state, isA<LoginError>());
    vm.dispose();
  });
}
