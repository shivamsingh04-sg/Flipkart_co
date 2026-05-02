import 'package:flutter/foundation.dart';

import '../core/models/product_model.dart';
import '../services/cart_service.dart';

/// Cart Provider for app-wide cart state.
/// [Firestore]: Sync cart with Firestore when user is logged in.
class CartProvider extends ChangeNotifier {
  final CartService _cartService = CartService();

  List<CartItem> get items => _cartService.items;
  int get itemCount => _cartService.itemCount;
  double get totalAmount => _cartService.totalAmount;

  void addToCart(ProductModel product, {int quantity = 1}) {
    _cartService.addToCart(product, quantity: quantity);
    notifyListeners();
  }

  void removeFromCart(String productId) {
    _cartService.removeFromCart(productId);
    notifyListeners();
  }

  void updateQuantity(String productId, int quantity) {
    _cartService.updateQuantity(productId, quantity);
    notifyListeners();
  }

  void clearCart() {
    _cartService.clearCart();
    notifyListeners();
  }

  bool isInCart(String productId) => _cartService.isInCart(productId);
}
