import 'package:flutter/material.dart';

class CartItem {
  final String id;
  final String name;
  final double price;
  int quantity;

  CartItem({required this.id, required this.name, required this.price, this.quantity = 1});
}

class CartProvider with ChangeNotifier {
  Map<String, CartItem> _items = {};

  Map<String, CartItem> get items => _items;

  void addItem(String productId, String name, double price) {
    if (_items.containsKey(productId)) {
      _items.update(
          productId,
          (existingItem) => CartItem(
                id: existingItem.id,
                name: existingItem.name,
                price: existingItem.price,
                quantity: existingItem.quantity + 1,
              ));
    } else {
      _items.putIfAbsent(
          productId,
          () => CartItem(id: DateTime.now().toString(), name: name, price: price));
    }
    notifyListeners();
  }

  void updateQuantity(String productId, int delta) {
    if (!_items.containsKey(productId)) return;
    if (_items[productId]!.quantity + delta <= 0) {
      _items.remove(productId);
    } else {
      _items.update(
          productId,
          (item) => CartItem(
              id: item.id, name: item.name, price: item.price, quantity: item.quantity + delta));
    }
    notifyListeners();
  }

  double get itemsTotal {
    double total = 0.0;
    _items.forEach((key, item) => total += item.price * item.quantity);
    return total;
  }

  double get calculateTax => itemsTotal * 0.08; // Taxes (8%)
  double get totalPay => itemsTotal - 18.0 + calculateTax + 30.0; // Total - discount + tax + delivery
}