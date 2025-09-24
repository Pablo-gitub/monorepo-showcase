import 'package:test/test.dart';
import 'package:animated_login/domain/common/result.dart';
import 'package:animated_login/data/gateways/fake_auth_gateway.dart';
import 'package:animated_login/application/usecases/sign_in.dart';

void main() {
  group('SignInUseCase', () {
    test('returns Ok on valid credentials', () async {
      final uc = SignInUseCase(FakeAuthGateway(latency: Duration.zero));
      final res = await uc(email: 'paolo@example.com', password: 'password123');

      expect(res.isOk, isTrue);
      final ok = (res as Ok).value as ({dynamic user, String token});
      expect(ok.user.username, 'paolo');
      expect(ok.token, contains('tk_paolo_demo'));
    });

    test('returns Err(ValidationFailure) on invalid email', () async {
      final uc = SignInUseCase(FakeAuthGateway(latency: Duration.zero));
      final res = await uc(email: 'paolo', password: 'password123');
      expect(res.isErr, isTrue);
      final err = (res as Err).error;
      expect('$err', contains('Validation')); // message/type hint
    });

    test('returns Err(ValidationFailure) on short password', () async {
      final uc = SignInUseCase(FakeAuthGateway(latency: Duration.zero));
      final res = await uc(email: 'paolo@example.com', password: '123');
      expect(res.isErr, isTrue);
      final err = (res as Err).error;
      expect('$err', contains('Validation'));
    });

    test('returns Err(AuthFailure) on wrong password', () async {
      final uc = SignInUseCase(FakeAuthGateway(latency: Duration.zero));
      final res = await uc(email: 'paolo@example.com', password: 'wrongpass');
      expect(res.isErr, isTrue);
      final err = (res as Err).error;
      expect('$err', contains('Auth')); // type hint
    });
  });
}
