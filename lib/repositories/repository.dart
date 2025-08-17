import 'dart:async';
import '../models/base_model.dart';

abstract class IRepository<T extends BaseModel> {
  Future<List<T>> getAll();
  Future<void> save(T item);
}

class InMemoryRepository<T extends BaseModel> implements IRepository<T> {
  final List<T> _items;
  InMemoryRepository([List<T>? seed]) : _items = seed ?? [];

  @override
  Future<List<T>> getAll() async => List.unmodifiable(_items);

  @override
  Future<void> save(T item) async {
    _items.removeWhere((e) => e.id == item.id);
    _items.add(item);
  }
}
