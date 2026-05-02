import '../enums/user_role.dart';
import '../models/category_model.dart';
import '../models/order_model.dart';
import '../models/product_model.dart';
import '../models/user_model.dart';

/// Mock data for development. Replace with Firestore queries when integrating.
/// [Firestore] integration: Fetch users, products, orders from Firestore.
/// [Firebase Auth] integration: Replace login with Firebase Auth sign-in.

/// Dummy login credentials for testing (email / password):
/// Admin:  admin@flipkart.co / admin123
/// Seller: seller@flipkart.co / seller123
/// Customer: customer@flipkart.co / customer123
class MockData {
  static const mockUsers = [
    UserModel(
      id: 'user_admin_1',
      email: 'admin@flipkart.co',
      name: 'Admin User',
      role: UserRole.admin,
      phone: '+91 9876543210',
    ),
    UserModel(
      id: 'user_seller_1',
      email: 'seller@flipkart.co',
      name: 'Seller User',
      role: UserRole.seller,
      phone: '+91 9876543211',
    ),
    UserModel(
      id: 'user_customer_1',
      email: 'customer@flipkart.co',
      name: 'Customer User',
      role: UserRole.customer,
      phone: '+91 9876543212',
    ),
  ];

  static const mockCategories = [
    CategoryModel(id: 'cat_1', name: 'Electronics'),
    CategoryModel(id: 'cat_2', name: 'Fashion'),
    CategoryModel(id: 'cat_3', name: 'Home & Kitchen'),
    CategoryModel(id: 'cat_4', name: 'Books'),
  ];

  static final mockProducts = [
    ProductModel(
      id: 'prod_1',
      name: 'Wireless Bluetooth Headphones',
      description: 'Premium sound quality, 30hr battery, noise cancellation',
      price: 2499,
      originalPrice: 3999,
      imageUrl: 'https://picsum.photos/seed/p1/400/400',
      categoryId: 'cat_1',
      sellerId: 'user_seller_1',
      stock: 50,
      rating: 4.5,
      reviewCount: 128,
    ),
    ProductModel(
      id: 'prod_2',
      name: 'Smart Watch Pro',
      description: 'Heart rate, GPS, 7-day battery, water resistant',
      price: 3999,
      originalPrice: 5999,
      imageUrl: 'https://picsum.photos/seed/p2/400/400',
      categoryId: 'cat_1',
      sellerId: 'user_seller_1',
      stock: 30,
      rating: 4.3,
      reviewCount: 256,
    ),
    ProductModel(
      id: 'prod_3',
      name: 'Cotton Casual T-Shirt',
      description: '100% cotton, multiple colors, premium fit',
      price: 599,
      originalPrice: 999,
      imageUrl: 'https://picsum.photos/seed/p3/400/400',
      categoryId: 'cat_2',
      sellerId: 'user_seller_1',
      stock: 200,
      rating: 4.2,
      reviewCount: 89,
    ),
    ProductModel(
      id: 'prod_4',
      name: 'Non-Stick Cookware Set',
      description: '5-piece set, induction compatible, easy clean',
      price: 1899,
      originalPrice: 2499,
      imageUrl: 'https://picsum.photos/seed/p4/400/400',
      categoryId: 'cat_3',
      sellerId: 'user_seller_1',
      stock: 40,
      rating: 4.6,
      reviewCount: 312,
    ),
    ProductModel(
      id: 'prod_5',
      name: 'Programming Book - Flutter',
      description: 'Complete guide to Flutter development',
      price: 499,
      originalPrice: 699,
      imageUrl: 'https://picsum.photos/seed/p5/400/400',
      categoryId: 'cat_4',
      sellerId: 'user_seller_1',
      stock: 80,
      rating: 4.8,
      reviewCount: 156,
    ),
  ];

  static List<OrderModel> getMockOrders(String userId) {
    return [
      OrderModel(
        id: 'ord_1',
        userId: userId,
        sellerId: 'user_seller_1',
        items: [
          OrderItem(
            productId: 'prod_1',
            productName: 'Wireless Bluetooth Headphones',
            imageUrl: 'https://picsum.photos/seed/p1/100/100',
            price: 2499,
            quantity: 2,
          ),
        ],
        totalAmount: 4998,
        status: 'Delivered',
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
        shippingAddress: '123 Main St, City, State - 110001',
      ),
      OrderModel(
        id: 'ord_2',
        userId: userId,
        sellerId: 'user_seller_1',
        items: [
          OrderItem(
            productId: 'prod_3',
            productName: 'Cotton Casual T-Shirt',
            imageUrl: 'https://picsum.photos/seed/p3/100/100',
            price: 599,
            quantity: 3,
          ),
        ],
        totalAmount: 1797,
        status: 'Shipped',
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
        shippingAddress: '123 Main St, City, State - 110001',
      ),
    ];
  }

  static UserModel? findUserByCredentials(String email, String password) {
    final credentials = {
      'admin@flipkart.co': 'admin123',
      'seller@flipkart.co': 'seller123',
      'customer@flipkart.co': 'customer123',
    };
    if (credentials[email] == password) {
      return mockUsers.firstWhere((u) => u.email == email);
    }
    return null;
  }
}
