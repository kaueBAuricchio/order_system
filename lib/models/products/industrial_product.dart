import 'product.dart';

class IndustrialProduct extends Product {
  final int defaultVoltage; // ex.: 110, 220, 380
  const IndustrialProduct({
    required super.id,
    required super.name,
    required super.basePrice,
    this.defaultVoltage = 220,
  }) : super(meta: const {'type': 'industrial'});
}
