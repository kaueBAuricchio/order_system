import 'package:flutter/foundation.dart';
import 'package:order_system/models/products/corporate_product.dart';
import 'package:order_system/repositories/repository.dart';

import '../models/products/product.dart';
import '../models/products/industrial_product.dart';
import '../models/products/residential_product.dart';
import '../models/rules/rule_context.dart';
import '../models/rules/business_rule.dart';
import '../models/rules/pricing_rules.dart';
import '../models/rules/validation_rules.dart';
import '../models/rules/visibility_rules.dart';
import '../services/rules_engine.dart';

class FormController<T extends Product> extends ChangeNotifier {
  late RulesEngine _engine;
  late List<BusinessRule> _rules;

  T? _selectedProduct;
  int _quantity = 1;
  int _urgencyDays = 14;

  // UI fields state
  final Map<String, dynamic> fields = {
    'voltage': 220,
    'certification': false,
    'color': 'Branco',
    'warrantyMonths': 12,
  };

  RuleContext? _ctx;

  FormController() {
    _engine = RulesEngine();
    _rules = const [
      UrgencyFeeRule(priority: 5),
      VolumeDiscountRule(priority: 10),
      IndustrialCertificationRule(priority: 50),
      ProductFieldVisibilityRule(priority: 100),
    ];
  }

  T? get selectedProduct => _selectedProduct;
  int get quantity => _quantity;
  int get urgencyDays => _urgencyDays;
  double get price => _ctx?.price ?? 0;
  List<String> get errors => _ctx?.errors ?? const [];
  Set<String> get hiddenFields => _ctx?.hiddenFields ?? const {};
  Set<String> get requiredFields => _ctx?.requiredFields ?? const {};

  void selectProduct(Product product) {
    _selectedProduct = product as T;
    _recompute();
  }

  void updateQuantity(int q) {
    _quantity = q.clamp(1, 9999);
    _recompute();
  }

  void updateUrgencyDays(int d) {
    _urgencyDays = d.clamp(0, 365);
    _recompute();
  }

  void setField(String key, dynamic value) {
    fields[key] = value;
    _recompute();
  }

  void _recompute() {
    if (_selectedProduct == null) {
      notifyListeners();
      return;
    }
    final basePrice = _selectedProduct!.basePrice * _quantity;
    final ctx = RuleContext(
      product: _selectedProduct!,
      quantity: _quantity,
      urgencyDays: _urgencyDays,
      price: basePrice,
      fields: Map<String, dynamic>.from(fields),
    );
    _engine.process(_rules, ctx);
    _ctx = ctx;
    notifyListeners();
  }

  final productRepo = InMemoryRepository<Product>([
    const IndustrialProduct(
      id: 'p1',
      name: 'Compressora X',
      basePrice: 1000,
      defaultVoltage: 380,
    ),
    const ResidentialProduct(
      id: 'p2',
      name: 'Aspirador Z',
      basePrice: 500,
      warrantyMonths: 24,
    ),
    const CorporateProduct(
      id: 'p3',
      name: 'Pacote VIP',
      basePrice: 2000,
      vip: true,
    ),
  ]);

  Future<List<Product>> demoProducts() => productRepo.getAll();
}
