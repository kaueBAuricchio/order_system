import 'package:flutter/material.dart';

import '../controllers/form_controller.dart';
import '../models/products/product.dart';

class FieldWidgetFactory {
  static Widget build(String key, FormController<Product> controller) {
    switch (key) {
      case 'voltage':
        return TextFormField(
          decoration: const InputDecoration(labelText: 'Voltagem'),
          initialValue: (controller.fields['voltage'] ?? '').toString(),
          keyboardType: TextInputType.number,
          onChanged: (v) =>
              controller.setField('voltage', int.tryParse(v) ?? 0),
        );
      case 'certification':
        return Row(
          children: [
            Checkbox(
              value: (controller.fields['certification'] as bool?) ?? false,
              onChanged: (v) =>
                  controller.setField('certification', v ?? false),
            ),
            Text(
              'Certificação${controller.requiredFields.contains('certification') ? ' *' : ''}',
              style: TextStyle(
                fontWeight: controller.requiredFields.contains('certification')
                    ? FontWeight.bold
                    : FontWeight.normal,
              ),
            ),
          ],
        );
      case 'color':
        return TextFormField(
          decoration: const InputDecoration(labelText: 'Cor'),
          initialValue: (controller.fields['color'] ?? '').toString(),
          onChanged: (v) => controller.setField('color', v),
        );
      case 'warrantyMonths':
        return TextFormField(
          decoration: const InputDecoration(labelText: 'Garantia (meses)'),
          initialValue: (controller.fields['warrantyMonths'] ?? '').toString(),
          keyboardType: TextInputType.number,
          onChanged: (v) =>
              controller.setField('warrantyMonths', int.tryParse(v) ?? 0),
        );
      default:
        return const SizedBox.shrink();
    }
  }
}
