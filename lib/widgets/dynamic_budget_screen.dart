import 'package:flutter/material.dart';
import 'package:order_system/widgets/field_widget_factory.dart';
import 'package:provider/provider.dart';

import '../controllers/form_controller.dart';
import '../models/products/product.dart';

class DynamicBudgetScreen extends StatelessWidget {
  const DynamicBudgetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<FormController<Product>>();
    return Scaffold(
      appBar: AppBar(title: const Text('Orçamentos Dinâmicos')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Produto', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          FutureBuilder(
            future: controller.demoProducts(),
            builder: (ctx, snap) {
              if (!snap.hasData) return const CircularProgressIndicator();
              final products = snap.data!;
              return DropdownButtonFormField<Product>(
                value: controller.selectedProduct,
                items: products
                    .map(
                      (p) => DropdownMenuItem(
                        value: p,
                        child: Text('${p.name} (R\$ ${p.basePrice})'),
                      ),
                    )
                    .toList(),
                onChanged: (p) => controller.selectProduct(p!),
              );
            },
          ),

          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  decoration: const InputDecoration(labelText: 'Quantidade'),
                  initialValue: controller.quantity.toString(),
                  keyboardType: TextInputType.number,
                  onChanged: (v) => context
                      .read<FormController<Product>>()
                      .updateQuantity(int.tryParse(v) ?? 1),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: TextFormField(
                  decoration: const InputDecoration(
                    labelText: 'Urgência (dias)',
                  ),
                  initialValue: controller.urgencyDays.toString(),
                  keyboardType: TextInputType.number,
                  onChanged: (v) => context
                      .read<FormController<Product>>()
                      .updateUrgencyDays(int.tryParse(v) ?? 0),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          for (final key in controller.fields.keys)
            if (!controller.hiddenFields.contains(key))
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: FieldWidgetFactory.build(key, controller),
              ),
          const Divider(height: 32),
          if (controller.errors.isNotEmpty)
            Card(
              color: Colors.red,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: controller.errors.map((e) => Text('• $e')).toList(),
                ),
              ),
            ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Preço total',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Text(
                'R\$ ${controller.price.toStringAsFixed(2)}',
                style: const TextStyle(fontSize: 18),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
