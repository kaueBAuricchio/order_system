import '../base_model.dart';

abstract class Product extends BaseModel {
  final String name;
  final double basePrice;
  final Map<String, dynamic> meta;
  const Product({
    required String id,
    required this.name,
    required this.basePrice,
    this.meta = const {},
  }) : super(id);
}
