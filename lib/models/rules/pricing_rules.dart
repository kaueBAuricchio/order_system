import 'business_rule.dart';
import 'rule_context.dart';
import 'strategies.dart';
import '../products/corporate_product.dart';

/// Desconto de volume: >= 50 unidades => -15%
class VolumeDiscountRule extends BusinessRule implements IPricingStrategy {
  const VolumeDiscountRule({super.priority = 10});

  @override
  void applyEffect(RuleContext ctx) {
    if (ctx.quantity >= 50) {
      ctx.price *= 0.85;
    }
  }
}

/// Taxa de urgência: < 7 dias => +20%
class UrgencyFeeRule extends BusinessRule implements IPricingStrategy {
  const UrgencyFeeRule({super.priority = 5});

  @override
  void applyEffect(RuleContext ctx) {
    if (ctx.urgencyDays < 7) {
      ctx.price *= 1.20;
    }
  }
}

/// Desconto extra para cliente VIP (CorporateProduct.vip == true)
class VipExtraDiscountRule extends BusinessRule implements IPricingStrategy {
  const VipExtraDiscountRule({super.priority = 15});

  @override
  void applyEffect(RuleContext ctx) {
    if (ctx.product is CorporateProduct) {
      final corp = ctx.product as CorporateProduct;
      if (corp.vip) {
        ctx.price *= 0.95;
      }
    }
  }
}
