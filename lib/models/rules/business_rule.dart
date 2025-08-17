import 'rule_context.dart';

abstract class BusinessRule {
  final int priority;
  const BusinessRule({this.priority = 0});

  void apply(RuleContext ctx) {
    if (canApply(ctx)) {
      applyEffect(ctx);
    }
  }

  bool canApply(RuleContext ctx) => true;
  void applyEffect(RuleContext ctx);
}
