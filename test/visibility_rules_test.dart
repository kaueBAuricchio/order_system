import 'package:flutter_test/flutter_test.dart';
import 'package:order_system/models/products/corporate_product.dart';
import 'package:order_system/models/products/industrial_product.dart';
import 'package:order_system/models/products/residential_product.dart';
import 'package:order_system/models/rules/rule_context.dart';
import 'package:order_system/models/rules/visibility_rules.dart'
    show ProductFieldVisibilityRule;

void main() {
  group('Visibility Rules', () {
    test('Industrial mostra voltage/certification', () {
      final product = IndustrialProduct(id: 'i1', name: 'Ind', basePrice: 1000);
      final ctx = RuleContext(
        product: product,
        quantity: 1,
        urgencyDays: 5,
        price: 1000,
      );
      const ProductFieldVisibilityRule().apply(ctx);
      expect(ctx.hiddenFields.contains('voltage'), false);
      expect(ctx.hiddenFields.contains('certification'), false);
      expect(ctx.hiddenFields.contains('color'), true);
    });

    test('Residential mostra color/warranty', () {
      final product = ResidentialProduct(id: 'r1', name: 'Res', basePrice: 500);
      final ctx = RuleContext(
        product: product,
        quantity: 1,
        urgencyDays: 5,
        price: 500,
      );
      const ProductFieldVisibilityRule().apply(ctx);
      expect(ctx.hiddenFields.contains('color'), false);
      expect(ctx.hiddenFields.contains('warrantyMonths'), false);
      expect(ctx.hiddenFields.contains('voltage'), true);
    });

    test('Corporate mostra todos', () {
      final product = CorporateProduct(id: 'c1', name: 'Corp', basePrice: 2000);
      final ctx = RuleContext(
        product: product,
        quantity: 1,
        urgencyDays: 5,
        price: 2000,
      );
      const ProductFieldVisibilityRule().apply(ctx);
      expect(ctx.hiddenFields.isEmpty, true);
    });
  });
}
