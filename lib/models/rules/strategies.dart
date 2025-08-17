import 'rule_context.dart';

abstract class IPricingStrategy {
  void apply(RuleContext ctx);
}

abstract class IValidationStrategy {
  void apply(RuleContext ctx);
}

abstract class IVisibilityStrategy {
  void apply(RuleContext ctx);
}
