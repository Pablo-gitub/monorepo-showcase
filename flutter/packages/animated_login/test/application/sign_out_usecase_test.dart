import 'package:test/test.dart';
import 'package:animated_login/data/gateways/fake_auth_gateway.dart';
import 'package:animated_login/application/usecases/sign_out.dart';

void main() {
  test('SignOutUseCase returns Ok', () async {
    final uc = SignOutUseCase(FakeAuthGateway(latency: Duration.zero));
    final res = await uc(token: 'any');
    expect(res.isOk, isTrue);
  });
}
