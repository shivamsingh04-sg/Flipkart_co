/// App-wide constants.
class AppConstants {
  static const String appName = 'Flipkart';

  // Route paths - Public
  static const String homePath = '/';
  static const String loginPath = '/login';
  static const String signupPath = '/signup';
  static const String roleSelectionPath = '/role-selection';
  static const String productsPath = '/products';
  static const String productDetailPath = '/products/:id';
  static const String cartPath = '/cart';
  static const String checkoutPath = '/checkout';

  // Route paths - Protected (require auth)
  static const String ordersPath = '/orders';
  static const String profilePath = '/profile';

  // Role-specific dashboards
  static const String adminDashboardPath = '/admin/dashboard';
  static const String sellerDashboardPath = '/seller/dashboard';
}
