import '../products/industrial_product.dart';
import '../products/residential_product.dart';
import 'business_rule.dart';
import 'rule_context.dart';
import 'strategies.dart';

/// Visibilidade de campos por tipo de produto
class ProductFieldVisibilityRule extends BusinessRule
    implements IVisibilityStrategy {
  const ProductFieldVisibilityRule({super.priority = 100});

  @override
  void applyEffect(RuleContext ctx) {
    if (ctx.product is IndustrialProduct) {
      ctx.hiddenFields.removeAll(['voltage', 'certification']);
      ctx.hiddenFields.addAll(['color', 'warrantyMonths']);
    } else if (ctx.product is ResidentialProduct) {
      ctx.hiddenFields.removeAll(['color', 'warrantyMonths']);
      ctx.hiddenFields.addAll(['voltage', 'certification']);
    } else {
      ctx.hiddenFields.removeAll([
        'voltage',
        'certification',
        'color',
        'warrantyMonths',
      ]);
    }
  }
}
