import '../products/product.dart';

class RuleContext {
  Product product;
  int quantity;
  int urgencyDays;
  double price;
  final Map<String, dynamic> fields;
  final List<String> errors;
  final Set<String> hiddenFields;
  final Set<String> requiredFields;

  RuleContext({
    required this.product,
    required this.quantity,
    required this.urgencyDays,
    required this.price,
    Map<String, dynamic>? fields,
    List<String>? errors,
    Set<String>? hiddenFields,
    Set<String>? requiredFields,
  })  : fields = fields ?? {},
        errors = errors ?? [],
        hiddenFields = hiddenFields ?? {},
        requiredFields = requiredFields ?? {};

  RuleContext copyWith({
    Product? product,
    int? quantity,
    int? urgencyDays,
    double? price,
    Map<String, dynamic>? fields,
  }) {
    return RuleContext(
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
      urgencyDays: urgencyDays ?? this.urgencyDays,
      price: price ?? this.price,
      fields: fields ?? this.fields,
      errors: List.of(errors),
      hiddenFields: Set.of(hiddenFields),
      requiredFields: Set.of(requiredFields),
    );
  }
}
