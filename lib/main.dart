import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'controllers/form_controller.dart';
import 'models/products/product.dart';
import 'widgets/dynamic_budget_screen.dart';

void main() {
  runApp(const AltForceApp());
}

class AltForceApp extends StatelessWidget {
  const AltForceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => FormController<Product>()),
      ],
      child: MaterialApp(
        title: 'AltForce - Orçamentos Dinâmicos',
        theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.green),
        home: const DynamicBudgetScreen(),
      ),
    );
  }
}
