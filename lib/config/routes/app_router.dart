import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../core/enums/user_role.dart';
import '../../providers/auth_provider.dart';
import '../../screens/admin/admin_dashboard_screen.dart';
import '../../screens/admin/user_management_screen.dart';
import '../../screens/auth/login_screen.dart';
import '../../screens/auth/signup_screen.dart';
import '../../screens/cart/cart_screen.dart';
import '../../screens/checkout/checkout_screen.dart';
import '../../screens/home/home_screen.dart';
import '../../screens/orders/orders_screen.dart';
import '../../screens/payment/payment_screen.dart';
import '../../screens/products/product_detail_screen.dart';
import '../../screens/products/product_list_screen.dart';
import '../../screens/profile/profile_screen.dart';
import '../../screens/auth/role_selection_screen.dart';
import '../../screens/seller/seller_dashboard_screen.dart';
import '../../screens/sales/sales_dashboard_screen.dart';

/// App router with public & protected routes.
/// [Role-based access]: Redirect logic in redirect() handles route guards.
class AppRouter {
  static String productDetailPath(String id) => '/products/$id';

  static final GoRouter router = GoRouter(
    initialLocation: '/',
    debugLogDiagnostics: true,
    redirect: (BuildContext context, GoRouterState state) {
      final authProvider = context.read<AuthProvider>();
      final isLoggedIn = authProvider.isLoggedIn;
      final currentRole = authProvider.currentRole;
      final path = state.matchedLocation;

      // Public routes - no auth required
      final publicPaths = ['/', '/login', '/signup', '/products'];
      final isPublicRoute =
          publicPaths.any((p) => path.startsWith(p)) ||
          path.startsWith('/products/');

      if (isPublicRoute && path != '/login' && path != '/signup') {
        return null; // Allow access
      }

      if (path == '/login' || path == '/signup') {
        if (isLoggedIn) {
          // Redirect to role-specific dashboard
          switch (currentRole) {
            case UserRole.admin:
              return '/admin/dashboard';
            case UserRole.seller:
              return '/seller/dashboard';
            case UserRole.sales:
              return '/sales/dashboard';
            case UserRole.customer:
            case null:
              return '/';
          }
        }
        return null;
      }

      // Protected routes - require auth
      if (!isLoggedIn) {
        if (path.startsWith('/admin') ||
            path.startsWith('/seller') ||
            path == '/cart' ||
            path == '/checkout' ||
            path == '/orders' ||
            path == '/profile') {
          return '/login?redirect=$path';
        }
      }

      // Role guards - Admin only
      if (path.startsWith('/admin') && currentRole != UserRole.admin) {
        return '/';
      }

      // Role guards - Seller only
      if (path.startsWith('/seller') && currentRole != UserRole.seller) {
        return '/';
      }

      // Role guards - Sales only
      if (path.startsWith('/sales') && currentRole != UserRole.sales) {
        return '/';
      }

      return null;
    },
    routes: [
      GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(
        path: '/signup',
        builder: (context, state) => const SignupScreen(),
      ),
      GoRoute(
        path: '/role-selection',
        builder: (context, state) => const RoleSelectionScreen(),
      ),
      GoRoute(
        path: '/products',
        builder: (context, state) => const ProductListScreen(),
      ),
      GoRoute(
        path: '/products/:id',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return ProductDetailScreen(productId: id);
        },
      ),
      GoRoute(path: '/cart', builder: (context, state) => const CartScreen()),
      GoRoute(
        path: '/checkout',
        builder: (context, state) => const CheckoutScreen(),
      ),
      GoRoute(
        path: '/payment',
        builder: (context, state) {
          final amount = state.extra as double? ?? 0.0;
          return PaymentScreen(amount: amount);
        },
      ),
      GoRoute(
        path: '/orders',
        builder: (context, state) => const OrdersScreen(),
      ),
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(
        path: '/admin/dashboard',
        builder: (context, state) => const AdminDashboardScreen(),
      ),
      GoRoute(
        path: '/admin/users',
        builder: (context, state) => const UserManagementScreen(),
      ),
      GoRoute(
        path: '/seller/dashboard',
        builder: (context, state) => const SellerDashboardScreen(),
      ),
      GoRoute(
        path: '/sales/dashboard',
        builder: (context, state) => const SalesDashboardScreen(),
      ),
    ],
  );
}
