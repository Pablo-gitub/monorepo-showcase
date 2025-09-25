import 'package:test/test.dart';
import '../bin/prototype.dart' as demo;

void main() {
  test('shallowClone shares attributes map reference', () {
    final base = demo.InventoryItemProto(
      name: 'Phone',
      weightKg: 0.4,
      size: const demo.Size3D(20, 10, 5),
      attributes: {'type': 'hardgood', 'color': 'white'},
    );

    final shallow = base.shallowClone();
    shallow.attributes['color'] = 'black';

    expect(base.attributes['color'], 'black');
    expect(identical(base.attributes, shallow.attributes), isTrue);
  });

  test('deepClone copies attributes map', () {
    final base = demo.InventoryItemProto(
      name: 'TShirt',
      weightKg: 0.2,
      size: const demo.Size3D(50, 2, 40),
      attributes: {'type': 'apparel', 'color': 'white'},
    );

    final deep = base.deepClone();
    deep.attributes['color'] = 'red';

    expect(base.attributes['color'], 'white');
    expect(deep.attributes['color'], 'red');
    expect(identical(base.attributes, deep.attributes), isFalse);
  });

  test('toString is informative', () {
    final item = demo.InventoryItemProto(
      name: 'Jacket',
      weightKg: 1.2,
      size: const demo.Size3D(65, 6, 55),
      attributes: {'color': 'navy', 'waterproof': true},
    );
    final s = item.toString();
    expect(s, contains('Jacket'));
    expect(s, contains('(65.0 x 6.0 x 55.0 cm)'));
    expect(s, contains('waterproof'));
  });
}
