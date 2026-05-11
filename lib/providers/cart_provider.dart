import 'package:flutter/material.dart';
import '../services/firestore_service.dart'; // Nhớ import Firestore Service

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
      _items.update(productId, (existing) => CartItem(id: existing.id, name: existing.name, price: existing.price, quantity: existing.quantity + 1));
    } else {
      _items.putIfAbsent(productId, () => CartItem(id: productId, name: name, price: price));
    }
    notifyListeners();
  }

  void updateQuantity(String id, int delta) {
    if (!_items.containsKey(id)) return;
    if (_items[id]!.quantity + delta <= 0) {
      _items.remove(id);
    } else {
      _items[id]!.quantity += delta;
    }
    notifyListeners();
  }

  double get subTotal => _items.values.fold(0, (sum, item) => sum + (item.price * item.quantity));
  double get discount => 18.0; 
  double get tax => (subTotal - discount) * 0.08; 
  double get deliveryFee => 30.0; 
  double get totalPay => subTotal > 0 ? (subTotal - discount + tax + deliveryFee) : 0; 

  Future<void> checkOut(String userEmail) async {
    if (_items.isEmpty) return;

    List<Map<String, dynamic>> orderItems = _items.values.map((item) => {
      'name': item.name,
      'quantity': item.quantity,
      'price': item.price,
    }).toList();

    await FirestoreService().placeOrder(userEmail, totalPay, orderItems);
    
    _items.clear();
    notifyListeners();
  }
}