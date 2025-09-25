import 'package:test/test.dart';
import '../bin/factory_method.dart' as demo;

void main() {
  group('Size3D', () {
    test('toString prints dimensions in cm', () {
      expect(const demo.Size3D(50, 2, 40).toString(), '(50.0 x 2.0 x 40.0 cm)');
      expect(const demo.Size3D(65, 6, 55).toString(), '(65.0 x 6.0 x 55.0 cm)');
    });
  });

  group('Factory Method — SummerApparelCreator', () {
    test('creates expected TShirt', () {
      final c = demo.SummerApparelCreator();
      final t = c.createTShirt();
      expect(t.color, 'white');
      expect(t.sizeLabel, 'M');
      expect(t.weightKg, closeTo(0.2, 1e-9));
      expect(t.size.toString(), '(50.0 x 2.0 x 40.0 cm)');
      expect(t.describe(), contains('TShirt('));
    });

    test('creates expected Jacket', () {
      final c = demo.SummerApparelCreator();
      final j = c.createJacket();
      expect(j.color, 'light-blue');
      expect(j.sizeLabel, 'M');
      expect(j.weightKg, closeTo(0.6, 1e-9));
      expect(j.size.toString(), '(60.0 x 4.0 x 50.0 cm)');
      expect(j.describe(), contains('Jacket('));
      // waterproof estivo
      expect(j.describe(), contains('waterproof:false'));
    });
  });

  group('Factory Method — WinterApparelCreator', () {
    test('creates expected TShirt', () {
      final c = demo.WinterApparelCreator();
      final t = c.createTShirt();
      expect(t.color, 'black');
      expect(t.sizeLabel, 'L');
      expect(t.weightKg, closeTo(0.25, 1e-9));
      expect(t.size.toString(), '(55.0 x 3.0 x 45.0 cm)');
    });

    test('creates expected Jacket', () {
      final c = demo.WinterApparelCreator();
      final j = c.createJacket();
      expect(j.color, 'navy');
      expect(j.sizeLabel, 'L');
      expect(j.weightKg, closeTo(1.2, 1e-9));
      expect(j.size.toString(), '(65.0 x 6.0 x 55.0 cm)');
      // waterproof invernale
      expect(j.describe(), contains('waterproof:true'));
    });
  });

  test('sampleOutfit returns two descriptions', () {
    final c = demo.SummerApparelCreator();
    final list = c.sampleOutfit();
    expect(list, hasLength(2));
    expect(list.first, startsWith('TShirt('));
    expect(list.last, startsWith('Jacket('));
  });
}
