import '../models/rules/business_rule.dart';
import '../models/rules/rule_context.dart';

class PriorityManager {
  List<BusinessRule> sort(List<BusinessRule> rules) {
    final list = List<BusinessRule>.from(rules);
    list.sort((a, b) => a.priority.compareTo(b.priority));
    return list;
  }
}

class RulesEngine {
  final PriorityManager priorityManager;
  RulesEngine({PriorityManager? priorityManager})
      : priorityManager = priorityManager ?? PriorityManager();

  void process(List<BusinessRule> rules, RuleContext ctx) {
    for (final rule in priorityManager.sort(rules)) {
      rule.apply(ctx);
    }
  }
}
