// FACTORY METHOD — Apparel variants

class Size3D {
  final double w, h, d;
  const Size3D(this.w, this.h, this.d);
  @override String toString() => '($w x $h x $d cm)';
}

// ----- Product interface
abstract class Garment {
  String describe();
}

// ----- Concrete products
class TShirt implements Garment {
  final String color;
  final String sizeLabel;
  final double weightKg;
  final Size3D size;
  const TShirt({required this.color, required this.sizeLabel, required this.weightKg, required this.size});

  @override
  String describe() => 'TShirt(color:$color, size:$sizeLabel, weight:$weightKg kg, size:$size)';
}

class Jacket implements Garment {
  final String color;
  final String sizeLabel;
  final bool waterproof;
  final double weightKg;
  final Size3D size;
  const Jacket({
    required this.color,
    required this.sizeLabel,
    required this.waterproof,
    required this.weightKg,
    required this.size,
  });

  @override
  String describe() =>
      'Jacket(color:$color, size:$sizeLabel, waterproof:$waterproof, weight:$weightKg kg, size:$size)';
}

// ----- Creator (factory methods)
abstract class ApparelCreator {
  TShirt createTShirt();
  Jacket createJacket();

  // Operazione che usa i prodotti creati
  List<String> sampleOutfit() => [createTShirt().describe(), createJacket().describe()];
}

// ----- Concrete creators
class SummerApparelCreator extends ApparelCreator {
  @override
  TShirt createTShirt() => const TShirt(
        color: 'white',
        sizeLabel: 'M',
        weightKg: 0.2,
        size: Size3D(50, 2, 40),
      );

  @override
  Jacket createJacket() => const Jacket(
        color: 'light-blue',
        sizeLabel: 'M',
        waterproof: false,
        weightKg: 0.6,
        size: Size3D(60, 4, 50),
      );
}

class WinterApparelCreator extends ApparelCreator {
  @override
  TShirt createTShirt() => const TShirt(
        color: 'black',
        sizeLabel: 'L',
        weightKg: 0.25,
        size: Size3D(55, 3, 45),
      );

  @override
  Jacket createJacket() => const Jacket(
        color: 'navy',
        sizeLabel: 'L',
        waterproof: true,
        weightKg: 1.2,
        size: Size3D(65, 6, 55),
      );
}

void main() {
  final creators = [SummerApparelCreator(), WinterApparelCreator()];
  for (final c in creators) {
    print('${c.runtimeType}:');
    for (final line in c.sampleOutfit()) {
      print('  $line');
    }
  }
}
