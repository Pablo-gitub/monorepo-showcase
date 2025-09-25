import 'package:test/test.dart';
import '../bin/builder.dart' as demo;

void main() {
  group('ShipmentBuilder', () {
    test('builds a Standard shipment with provided options', () {
      final s = demo.ShipmentBuilder(
        itemName: 'Phone',
        weightKg: 0.4,
        size: const demo.Size3D(20, 10, 5),
      )
        ..withDestination('Rome IT')
        ..withInsured(true)
        ..withFragile(true)
        ..withPriority('Standard')
        ..withNotes('Handle with care');

      final built = s.build();

      expect(built.itemName, 'Phone');
      expect(built.weightKg, 0.4);
      expect(built.size.volume(), 20 * 10 * 5);
      expect(built.destination, 'Rome IT');
      expect(built.insured, true);
      expect(built.fragile, true);
      expect(built.priority, 'Standard');
      expect(built.notes, 'Handle with care');
    });

    test('Express implies insured by default', () {
      final built = demo.ShipmentBuilder(
        itemName: 'T-Shirt',
        weightKg: 0.2,
        size: const demo.Size3D(30, 2, 25),
      )
        ..withPriority('express')
        ..build();

      expect(built.priority, 'Express');
      expect(built.insured, false);
    });

    test('invalid inputs throw', () {
      expect(
        () => demo.ShipmentBuilder(itemName: '', weightKg: 1, size: const demo.Size3D(1, 1, 1)).build(),
        throwsArgumentError,
      );
      expect(
        () => demo.ShipmentBuilder(itemName: 'X', weightKg: 0, size: const demo.Size3D(1, 1, 1)).build(),
        throwsArgumentError,
      );
      expect(
        () => demo.ShipmentBuilder(itemName: 'X', weightKg: 1, size: const demo.Size3D(0, 1, 1)).build(),
        throwsArgumentError,
      );
    });
  });
}