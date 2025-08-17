import 'package:flutter_test/flutter_test.dart';
import 'package:order_system/models/products/industrial_product.dart';
import 'package:order_system/models/rules/rule_context.dart';
import 'package:order_system/models/rules/validation_rules.dart';

void main() {
  group('Validation Rules', () {
    test('Exige certificação para Industrial >220V', () {
      final product = IndustrialProduct(
        id: 'i1',
        name: 'Máquina',
        basePrice: 5000,
        defaultVoltage: 380,
      );
      final ctx = RuleContext(
        product: product,
        quantity: 1,
        urgencyDays: 10,
        price: 5000,
        fields: {'voltage': 380, 'certification': false},
      );
      const IndustrialCertificationRule().apply(ctx);
      expect(ctx.requiredFields.contains('certification'), true);
      expect(ctx.errors.isNotEmpty, true);
    });

    test('Não exige certificação se <=220V', () {
      final product = IndustrialProduct(
        id: 'i2',
        name: 'Máquina',
        basePrice: 5000,
        defaultVoltage: 220,
      );
      final ctx = RuleContext(
        product: product,
        quantity: 1,
        urgencyDays: 10,
        price: 5000,
        fields: {'voltage': 220, 'certification': false},
      );
      const IndustrialCertificationRule().apply(ctx);
      expect(ctx.requiredFields.contains('certification'), false);
      expect(ctx.errors.isEmpty, true);
    });
  });
}
