/// Setup script to register default admin, seller, and sales users.
/// Run this script once to initialize admin, seller, and sales accounts.
///
/// To run this script:
/// 1. Enable Email/Password sign-in method in Firebase Console
/// 2. Run: dart run lib/scripts/setup_users.dart
///
/// Note: This script should be run from a trusted environment.
/// In production, use Firebase Admin SDK or Cloud Functions instead.

import 'package:firebase_core/firebase_core.dart';
import '../core/enums/user_role.dart';
import '../services/auth_service.dart';

/// Default user credentials - CHANGE THESE IN PRODUCTION
class DefaultUsers {
  static const admin = {
    'email': 'admin@flipkart.co',
    'password': 'admin123456',
    'name': 'Admin User',
  };

  static const seller = {
    'email': 'seller@flipkart.co',
    'password': 'seller123456',
    'name': 'Seller User',
  };

  static const sales = {
    'email': 'sales@flipkart.co',
    'password': 'sales123456',
    'name': 'Sales User',
  };
}

Future<void> main() async {
  // Initialize Firebase (configure with your firebase_options.dart)
  // await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // For running standalone, uncomment the above and use:
  // flutter run -d chrome lib/scripts/setup_users.dart

  print('=' * 50);
  print('Flipkart CO - User Setup Script');
  print('=' * 50);
  print('');

  final authService = AuthService();

  // Setup Admin User
  print('Creating admin user...');
  try {
    final adminUser = await authService.registerWithRole(
      email: DefaultUsers.admin['email']!,
      password: DefaultUsers.admin['password']!,
      name: DefaultUsers.admin['name']!,
      role: UserRole.admin,
    );
    if (adminUser != null) {
      print('✓ Admin user created successfully!');
      print('  Email: ${adminUser.email}');
      print('  Role: ${adminUser.role.displayName}');
    } else {
      print('✗ Admin user may already exist (email in use)');
    }
  } catch (e) {
    print('✗ Error creating admin user: $e');
  }

  print('');

  // Setup Seller User
  print('Creating seller user...');
  try {
    final sellerUser = await authService.registerWithRole(
      email: DefaultUsers.seller['email']!,
      password: DefaultUsers.seller['password']!,
      name: DefaultUsers.seller['name']!,
      role: UserRole.seller,
    );
    if (sellerUser != null) {
      print('✓ Seller user created successfully!');
      print('  Email: ${sellerUser.email}');
      print('  Role: ${sellerUser.role.displayName}');
    } else {
      print('✗ Seller user may already exist (email in use)');
    }
  } catch (e) {
    print('✗ Error creating seller user: $e');
  }

  print('');

  // Setup Sales User
  print('Creating sales user...');
  try {
    final salesUser = await authService.registerWithRole(
      email: DefaultUsers.sales['email']!,
      password: DefaultUsers.sales['password']!,
      name: DefaultUsers.sales['name']!,
      role: UserRole.sales,
    );
    if (salesUser != null) {
      print('✓ Sales user created successfully!');
      print('  Email: ${salesUser.email}');
      print('  Role: ${salesUser.role.displayName}');
    } else {
      print('✗ Sales user may already exist (email in use)');
    }
  } catch (e) {
    print('✗ Error creating sales user: $e');
  }

  print('');
  print('=' * 50);
  print('Setup complete!');
  print('=' * 50);
  print('');
  print('Default Credentials:');
  print(
    'Admin:  ${DefaultUsers.admin['email']!} / ${DefaultUsers.admin['password']!}',
  );
  print(
    'Seller: ${DefaultUsers.seller['email']!} / ${DefaultUsers.seller['password']!}',
  );
  print(
    'Sales:  ${DefaultUsers.sales['email']!} / ${DefaultUsers.sales['password']!}',
  );
  print('');
  print('IMPORTANT: Change these passwords after first login!');
}
