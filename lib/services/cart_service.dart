import '../core/models/product_model.dart';

/// Cart item with quantity.
class CartItem {
  final ProductModel product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});

  double get subtotal => product.price * quantity;
}

/// Placeholder Cart Service. Replace with Firestore when integrating.
///
/// [Firestore] integration points:
/// - Store cart in users/{userId}/cart/{productId} subcollection
/// - Sync on add/remove/update
/// - Load cart on login from Firestore
class CartService {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);

  double get totalAmount =>
      _items.fold(0.0, (sum, item) => sum + item.subtotal);

  void addToCart(ProductModel product, {int quantity = 1}) {
    final index = _items.indexWhere((i) => i.product.id == product.id);
    if (index >= 0) {
      _items[index].quantity += quantity;
    } else {
      _items.add(CartItem(product: product, quantity: quantity));
    }
  }

  void removeFromCart(String productId) {
    _items.removeWhere((i) => i.product.id == productId);
  }

  void updateQuantity(String productId, int quantity) {
    if (quantity <= 0) {
      removeFromCart(productId);
      return;
    }
    final index = _items.indexWhere((i) => i.product.id == productId);
    if (index >= 0) _items[index].quantity = quantity;
  }

  void clearCart() {
    _items.clear();
  }

  bool isInCart(String productId) {
    return _items.any((i) => i.product.id == productId);
  }
}
