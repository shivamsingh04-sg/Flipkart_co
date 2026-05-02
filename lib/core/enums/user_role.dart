/// Defines user roles for role-based access control.
/// [Firebase Auth] integration: Roles will be stored in Firestore
/// under users/{userId}/role or via Custom Claims for security.
enum UserRole { admin, seller, sales, customer }

extension UserRoleExtension on UserRole {
  String get displayName {
    switch (this) {
      case UserRole.admin:
        return 'Admin';
      case UserRole.seller:
        return 'Seller';
      case UserRole.sales:
        return 'Sales';
      case UserRole.customer:
        return 'Customer';
    }
  }

  String get routePrefix {
    switch (this) {
      case UserRole.admin:
        return '/admin';
      case UserRole.seller:
        return '/seller';
      case UserRole.sales:
        return '/sales';
      case UserRole.customer:
        return '/user';
    }
  }
}
