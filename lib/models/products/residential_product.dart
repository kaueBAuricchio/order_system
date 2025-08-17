import 'product.dart';

class ResidentialProduct extends Product {
  final int warrantyMonths;
  const ResidentialProduct({
    required super.id,
    required super.name,
    required super.basePrice,
    this.warrantyMonths = 12,
  }) : super(meta: const {'type': 'residential'});
}
