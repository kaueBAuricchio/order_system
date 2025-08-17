import 'product.dart';

class CorporateProduct extends Product {
  final bool vip;
  const CorporateProduct({
    required super.id,
    required super.name,
    required super.basePrice,
    this.vip = false,
  }) : super(meta: const {'type': 'corporate'});
}
