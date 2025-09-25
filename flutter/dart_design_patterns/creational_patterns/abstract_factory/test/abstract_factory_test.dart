import 'package:test/test.dart';
import '../bin/abstract_factory.dart';

void main() {
  group('Size3D', () {
    test('volume is width * height * depth', () {
      expect(const Size3D(20, 10, 5).volume(), 20 * 10 * 5);   // 1000
      expect(const Size3D(22, 12, 7).volume(), 22 * 12 * 7);   // 1848
      expect(const Size3D(50, 40, 1).volume(), 50 * 40 * 1);   // 2000
    });
  });

  group('Apparel family', () {
    test('factory produces Apparel item and Bag packaging with expected strings', () {
      final f = ApparelFactory();
      final item = f.createItem();
      final pack = f.createPackaging();

      expect(
        item.describe(),
        'Apparel(color:white, size:M, weight:0.2 kg, size:(50.0 cm x 40.0 cm x 1.0 cm))',
      );
      expect(pack.label(), 'Bag (poly) M');
    });
  });

  group('Hardgoods family', () {
    test('factory produces Hardgood item and Box packaging with expected strings', () {
      final f = HardgoodsFactory();
      final item = f.createItem();
      final pack = f.createPackaging();

      expect(
        item.describe(),
        'Hardgood(type:phone, weight:0.4 kg, size:(20.0 cm x 10.0 cm x 5.0 cm))',
      );
      expect(pack.label(), 'Box (cardboard) ~1848 cm³');
    });
  });
}
