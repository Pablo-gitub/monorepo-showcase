import 'package:test/test.dart';
import 'package:animated_login/domain/common/result.dart';
import 'package:animated_login/domain/entities/email.dart';
import 'package:animated_login/domain/entities/password.dart';
import 'package:animated_login/data/gateways/fake_auth_gateway.dart';

void main() {
  group('FakeAuthGateway', () {
    test('signIn returns Ok for known user with correct password', () async {
      final gw = FakeAuthGateway(latency: Duration.zero);
      final email = (Email.create('paolo@example.com')).unwrap();
      final pass  = (Password.create('password123')).unwrap();

      final res = await gw.signIn(email: email, password: pass);
      expect(res.isOk, isTrue);
      final ok = (res as Ok).value as ({dynamic user, String token});
      expect(ok.user.username, 'paolo');
      expect(ok.token, contains('tk_paolo_demo'));
    });

    test('signIn returns Err on wrong password', () async {
      final gw = FakeAuthGateway(latency: Duration.zero);
      final email = (Email.create('paolo@example.com')).unwrap();
      final pass  = (Password.create('wrongpass')).unwrap();

      final res = await gw.signIn(email: email, password: pass);
      expect(res.isErr, isTrue);
    });

    test('signOut always Ok', () async {
      final gw = FakeAuthGateway(latency: Duration.zero);
      final res = await gw.signOut(token: 'any');
      expect(res.isOk, isTrue);
    });
  });
}
