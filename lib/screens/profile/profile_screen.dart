import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../config/theme/app_theme.dart';
import '../../config/theme/design_system.dart';
import '../../core/enums/user_role.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/common/navbar.dart';

/// User profile page - Protected route.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    if (!auth.isLoggedIn) {
      return Scaffold(
        appBar: const Navbar(showSearch: false),
        body: Center(
          child: Card(
            margin: const EdgeInsets.all(DesignSystem.spacing24),
            child: Padding(
              padding: const EdgeInsets.all(DesignSystem.spacing32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.person_outline,
                    size: 64,
                    color: DesignSystem.primary,
                  ),
                  const SizedBox(height: DesignSystem.spacing16),
                  const Text(
                    'Login Required',
                    style: TextStyle(
                      fontSize: DesignSystem.fontSize20,
                      fontWeight: DesignSystem.fontWeightSemibold,
                    ),
                  ),
                  const SizedBox(height: DesignSystem.spacing8),
                  const Text(
                    'Login to view your profile',
                    style: TextStyle(color: AppTheme.textSecondary),
                  ),
                  const SizedBox(height: DesignSystem.spacing24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => context.push('/login?redirect=/profile'),
                      child: const Text('Login'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    final user = auth.user!;

    return Scaffold(
      backgroundColor: DesignSystem.background,
      appBar: const Navbar(showSearch: false),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Profile Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(DesignSystem.spacing24),
              decoration: BoxDecoration(
                color: DesignSystem.surface,
                border: Border(bottom: BorderSide(color: AppTheme.borderColor)),
              ),
              child: Column(
                children: [
                  const SizedBox(height: DesignSystem.spacing24),
                  CircleAvatar(
                    radius: 56,
                    backgroundColor: DesignSystem.primarySurface,
                    child: Text(
                      user.name.isNotEmpty ? user.name[0].toUpperCase() : '?',
                      style: TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                        color: DesignSystem.primary,
                      ),
                    ),
                  ),
                  const SizedBox(height: DesignSystem.spacing16),
                  Text(
                    user.name,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: DesignSystem.fontWeightBold,
                    ),
                  ),
                  const SizedBox(height: DesignSystem.spacing4),
                  Text(
                    user.email,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppTheme.textSecondary,
                    ),
                  ),
                  const SizedBox(height: DesignSystem.spacing12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: DesignSystem.spacing16,
                      vertical: DesignSystem.spacing6,
                    ),
                    decoration: BoxDecoration(
                      color: DesignSystem.primarySurface,
                      borderRadius: BorderRadius.circular(
                        DesignSystem.radiusFull,
                      ),
                    ),
                    child: Text(
                      user.role.displayName,
                      style: TextStyle(
                        color: DesignSystem.primary,
                        fontWeight: DesignSystem.fontWeightMedium,
                        fontSize: DesignSystem.fontSize13,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: DesignSystem.spacing16),

            // Menu Items
            Card(
              margin: const EdgeInsets.symmetric(
                horizontal: DesignSystem.spacing16,
              ),
              child: Column(
                children: [
                  _buildMenuTile(
                    icon: Icons.receipt_long_outlined,
                    title: 'My Orders',
                    onTap: () => context.push('/orders'),
                  ),
                  _buildMenuTile(
                    icon: Icons.shopping_cart_outlined,
                    title: 'Cart',
                    onTap: () => context.push('/cart'),
                  ),
                  _buildMenuTile(
                    icon: Icons.favorite_border_outlined,
                    title: 'Wishlist',
                    onTap: () {},
                  ),
                  _buildMenuTile(
                    icon: Icons.location_on_outlined,
                    title: 'Saved Addresses',
                    onTap: () {},
                  ),
                  const Divider(height: 1),
                  _buildMenuTile(
                    icon: Icons.settings_outlined,
                    title: 'Settings',
                    onTap: () {},
                  ),
                ],
              ),
            ),

            const SizedBox(height: DesignSystem.spacing16),

            // Role-specific Dashboards
            if (user.role == UserRole.admin)
              Card(
                margin: const EdgeInsets.symmetric(
                  horizontal: DesignSystem.spacing16,
                ),
                child: _buildMenuTile(
                  icon: Icons.admin_panel_settings_outlined,
                  title: 'Admin Dashboard',
                  onTap: () => context.push('/admin/dashboard'),
                  showDivider: true,
                ),
              ),
            if (user.role == UserRole.seller)
              Card(
                margin: const EdgeInsets.symmetric(
                  horizontal: DesignSystem.spacing16,
                ),
                child: _buildMenuTile(
                  icon: Icons.store_outlined,
                  title: 'Seller Dashboard',
                  onTap: () => context.push('/seller/dashboard'),
                  showDivider: true,
                ),
              ),
            if (user.role == UserRole.sales)
              Card(
                margin: const EdgeInsets.symmetric(
                  horizontal: DesignSystem.spacing16,
                ),
                child: _buildMenuTile(
                  icon: Icons.point_of_sale_outlined,
                  title: 'Sales Dashboard',
                  onTap: () => context.push('/sales/dashboard'),
                  showDivider: true,
                ),
              ),

            const SizedBox(height: DesignSystem.spacing16),

            // Logout
            Card(
              margin: const EdgeInsets.symmetric(
                horizontal: DesignSystem.spacing16,
              ),
              child: _buildMenuTile(
                icon: Icons.logout,
                title: 'Logout',
                onTap: () async {
                  await auth.logout();
                  if (context.mounted) context.go('/');
                },
                iconColor: DesignSystem.error,
                textColor: DesignSystem.error,
                showDivider: true,
              ),
            ),

            const SizedBox(height: DesignSystem.spacing24),

            // App Info
            Text(
              'ShopHub v1.0.0',
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: AppTheme.textSecondary),
            ),
            const SizedBox(height: DesignSystem.spacing16),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Color? iconColor,
    Color? textColor,
    bool showDivider = false,
  }) {
    return Column(
      children: [
        ListTile(
          leading: Icon(icon, color: iconColor ?? AppTheme.textSecondary),
          title: Text(
            title,
            style: TextStyle(
              color: textColor ?? DesignSystem.textPrimary,
              fontWeight: DesignSystem.fontWeightMedium,
            ),
          ),
          trailing: Icon(
            Icons.chevron_right,
            color: textColor ?? AppTheme.textSecondary,
          ),
          onTap: onTap,
        ),
        if (showDivider) const Divider(height: 1),
      ],
    );
  }
}
