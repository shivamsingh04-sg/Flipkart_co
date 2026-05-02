/// Order model for purchase history.
/// [Firestore] integration: Will map to orders/{orderId} collection.
class OrderItem {
  final String productId;
  final String productName;
  final String imageUrl;
  final double price;
  final int quantity;

  const OrderItem({
    required this.productId,
    required this.productName,
    required this.imageUrl,
    required this.price,
    required this.quantity,
  });

  double get subtotal => price * quantity;
}

class OrderModel {
  final String id;
  final String userId;
  final String? sellerId;
  final List<OrderItem> items;
  final double totalAmount;
  final String status;
  final DateTime createdAt;
  final String? shippingAddress;

  const OrderModel({
    required this.id,
    required this.userId,
    this.sellerId,
    required this.items,
    required this.totalAmount,
    required this.status,
    required this.createdAt,
    this.shippingAddress,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    final itemsList = json['items'] as List<dynamic>;
    return OrderModel(
      id: json['id'] as String,
      userId: json['userId'] as String,
      sellerId: json['sellerId'] as String?,
      items: itemsList
          .map(
            (e) => OrderItem(
              productId: e['productId'] as String,
              productName: e['productName'] as String,
              imageUrl: e['imageUrl'] as String,
              price: (e['price'] as num).toDouble(),
              quantity: e['quantity'] as int,
            ),
          )
          .toList(),
      totalAmount: (json['totalAmount'] as num).toDouble(),
      status: json['status'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      shippingAddress: json['shippingAddress'] as String?,
    );
  }
}
