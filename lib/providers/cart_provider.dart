
import 'package:flutter/material.dart';
import '../models/product.dart';
import '../data/product_data.dart';

class CartProvider extends ChangeNotifier {
  final Map<int, int> _cart = {};

  Map<int, int> get cart => _cart;

  // Total items in cart
  int get totalItems {
    return _cart.values.fold(0, (sum, quantity) => sum + quantity);
  }

  // Calculate subtotal
  double get subtotal {
    double total = 0;

    _cart.forEach((id, quantity) {
      final product = _products.firstWhere((p) => p.id == id);
      total += product.price * quantity;
    });

    return total;
  }

  // Calculate 10% discount if subtotal is above 2000
  double get discount {
    return subtotal > 2000 ? subtotal * 0.10 : 0;
  }

  // Calculate final total
  double get finalTotal {
    return subtotal - discount;
  }

  // Get products from local product_data.dart
  List<Product> get _products => products;

  // Add product to cart
  void addToCart(Product product) {
    _cart[product.id] = (_cart[product.id] ?? 0) + 1;
    notifyListeners();
  }

  // Increase quantity
  void increaseQuantity(int id) {
    if (_cart.containsKey(id)) {
      _cart[id] = _cart[id]! + 1;
      notifyListeners();
    }
  }

  // Decrease quantity
  void decreaseQuantity(int id) {
    if (_cart.containsKey(id)) {
      if (_cart[id]! > 1) {
        _cart[id] = _cart[id]! - 1;
      } else {
        _cart.remove(id);
      }

      notifyListeners();
    }
  }

  // Remove product from cart
  void removeFromCart(int id) {
    _cart.remove(id);
    notifyListeners();
  }

  // Clear entire cart
  void clearCart() {
    _cart.clear();
    notifyListeners();
  }

  // Get product by ID
  Product getProduct(int id) {
    return _products.firstWhere((product) => product.id == id);
  }
}