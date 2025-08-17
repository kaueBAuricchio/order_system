import 'package:flutter_test/flutter_test.dart';
import 'package:order_system/models/products/corporate_product.dart';
import 'package:order_system/models/products/industrial_product.dart';
import 'package:order_system/models/rules/pricing_rules.dart';
import 'package:order_system/models/rules/rule_context.dart';

void main() {
  group('Pricing Rules', () {
    test('Aplica desconto de volume (>=50)', () {
      final product = IndustrialProduct(
        id: 'i1',
        name: 'Máquina',
        basePrice: 1000,
      );
      final ctx = RuleContext(
        product: product,
        quantity: 50,
        urgencyDays: 10,
        price: 1000 * 50,
      );
      const VolumeDiscountRule().apply(ctx);
      expect(ctx.price, 1000 * 50 * 0.85);
    });

    test('Aplica taxa de urgência (<7 dias)', () {
      final product = IndustrialProduct(
        id: 'i2',
        name: 'Máquina',
        basePrice: 1000,
      );
      final ctx = RuleContext(
        product: product,
        quantity: 10,
        urgencyDays: 3,
        price: 1000 * 10,
      );
      const UrgencyFeeRule().apply(ctx);
      expect(ctx.price, 1000 * 10 * 1.2);
    });
  });

  test('Cliente VIP recebe desconto adicional', () {
    final product = CorporateProduct(
      id: 'c1',
      name: 'VIP Corp',
      basePrice: 100,
      vip: true,
    );
    final ctx = RuleContext(
      product: product,
      quantity: 100,
      urgencyDays: 10,
      price: 100 * 100,
    );
    const VolumeDiscountRule().apply(ctx);
    const VipExtraDiscountRule().apply(ctx);
    expect(ctx.price, 100 * 100 * 0.85 * 0.95);
  });
}
