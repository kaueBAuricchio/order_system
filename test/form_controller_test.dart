import 'package:flutter_test/flutter_test.dart';
import 'package:order_system/controllers/form_controller.dart';
import 'package:order_system/models/products/industrial_product.dart';
import 'package:order_system/models/products/product.dart';
import 'package:order_system/models/products/residential_product.dart';

void main() {
  group('FormController', () {
    test('Selecionar produto recalcula preço base', () {
      final controller = FormController<Product>();
      final product = IndustrialProduct(
        id: 'i1',
        name: 'Máquina',
        basePrice: 1000,
      );
      controller.selectProduct(product);
      expect(controller.price, 1000.0);
    });

    test('Atualizar quantidade aplica desconto de volume', () {
      final controller = FormController<Product>();
      final product = IndustrialProduct(
        id: 'i2',
        name: 'Máquina',
        basePrice: 100,
      );
      controller.selectProduct(product);
      controller.updateQuantity(100);
      expect(controller.price, lessThan(100 * 100));
    });

    test('Trocar de produto reconfigura campos', () {
      final controller = FormController<Product>();
      controller.selectProduct(
        IndustrialProduct(id: 'i3', name: 'Ind', basePrice: 1000),
      );
      expect(controller.hiddenFields.contains('voltage'), false);
      controller.selectProduct(
        ResidentialProduct(id: 'r1', name: 'Res', basePrice: 500),
      );
      expect(controller.hiddenFields.contains('voltage'), true);
    });
  });
}
