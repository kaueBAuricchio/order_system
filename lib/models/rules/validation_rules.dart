import '../products/industrial_product.dart';
import 'business_rule.dart';
import 'rule_context.dart';
import 'strategies.dart';

/// Certificação obrigatória (Industrial + voltagem > 220V)
class IndustrialCertificationRule extends BusinessRule
    implements IValidationStrategy {
  const IndustrialCertificationRule({super.priority = 50});

  @override
  void applyEffect(RuleContext ctx) {
    if (ctx.product is IndustrialProduct) {
      final voltage = (ctx.fields['voltage'] as int?) ?? 0;
      final hasCert = (ctx.fields['certification'] as bool?) ?? false;
      if (voltage > 220 && !hasCert) {
        ctx.requiredFields.add('certification');
        ctx.errors.add('Certificação é obrigatória para voltagem > 220V.');
      }
    }
  }
}
