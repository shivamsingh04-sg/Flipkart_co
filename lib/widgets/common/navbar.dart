import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../config/theme/app_theme.dart';
import '../../config/theme/design_system.dart';
import '../../core/enums/user_role.dart';
import '../../providers/auth_provider.dart';
import '../../providers/cart_provider.dart';

/// Reusable Navbar - Professional e-commerce navigation
class Navbar extends StatelessWidget implements PreferredSizeWidget {
  final bool showSearch;

  const Navbar({super.key, this.showSearch = true});

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final cart = context.watch<CartProvider>();
    final isMobile = MediaQuery.sizeOf(context).width < 768;

    return Container(
      decoration: BoxDecoration(
        color: DesignSystem.primary,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: SafeArea(
        bottom: false,
        child: Container(
          height: 56,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            children: [
              // Logo
              _buildLogo(context),
              const SizedBox(width: 16),

              // Search bar (desktop/tablet)
              if (showSearch && !isMobile)
                Expanded(child: _buildSearchBar(context)),

              // Spacer
              const Spacer(),

              // Actions
              if (showSearch && isMobile)
                IconButton(
                  icon: const Icon(Icons.search, color: DesignSystem.white),
                  onPressed: () => context.push('/products'),
                ),

              // Cart
              _buildCartButton(context, cart.itemCount),

              // User menu
              _buildUserMenu(context, auth),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLogo(BuildContext context) {
    return InkWell(
      onTap: () => context.go('/'),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Flip',
            style: TextStyle(
              color: DesignSystem.secondary,
              fontSize: 22,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.5,
            ),
          ),
          Text(
            'Kart',
            style: TextStyle(
              color: DesignSystem.white,
              fontSize: 22,
              fontWeight: FontWeight.w400,
              letterSpacing: -0.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return Container(
      height: 40,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: DesignSystem.white,
        borderRadius: BorderRadius.circular(DesignSystem.radiusSmall),
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Search for products, brands and more',
          hintStyle: TextStyle(
            color: AppTheme.textSecondary,
            fontSize: DesignSystem.fontSize14,
          ),
          prefixIcon: const Icon(
            Icons.search,
            color: AppTheme.textSecondary,
            size: 20,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 10,
          ),
        ),
        style: TextStyle(
          color: DesignSystem.textPrimary,
          fontSize: DesignSystem.fontSize14,
        ),
        onTap: () => context.push('/products'),
        readOnly: true,
      ),
    );
  }

  Widget _buildCartButton(BuildContext context, int itemCount) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        IconButton(
          onPressed: () => context.push('/cart'),
          icon: const Icon(
            Icons.shopping_cart_outlined,
            color: DesignSystem.white,
          ),
        ),
        if (itemCount > 0)
          Positioned(
            right: 0,
            top: 4,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: DesignSystem.error,
                borderRadius: BorderRadius.circular(DesignSystem.radiusFull),
              ),
              constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
              child: Text(
                itemCount > 99 ? '99+' : itemCount.toString(),
                style: const TextStyle(
                  color: DesignSystem.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildUserMenu(BuildContext context, AuthProvider auth) {
    if (auth.isLoggedIn) {
      return PopupMenuButton<String>(
        offset: const Offset(0, 48),
        icon: const Icon(Icons.account_circle, color: DesignSystem.white),
        onSelected: (value) {
          switch (value) {
            case 'profile':
              context.push('/profile');
              break;
            case 'orders':
              context.push('/orders');
              break;
            case 'admin':
              context.push('/admin/dashboard');
              break;
            case 'seller':
              context.push('/seller/dashboard');
              break;
            case 'sales':
              context.push('/sales/dashboard');
              break;
            case 'logout':
              auth.logout();
              context.go('/');
              break;
          }
        },
        itemBuilder: (context) => [
          _buildPopupMenuItem(
            value: 'profile',
            icon: Icons.person_outline,
            text: 'My Profile',
          ),
          _buildPopupMenuItem(
            value: 'orders',
            icon: Icons.receipt_long_outlined,
            text: 'My Orders',
          ),
          if (auth.currentRole == UserRole.admin)
            _buildPopupMenuItem(
              value: 'admin',
              icon: Icons.admin_panel_settings_outlined,
              text: 'Admin Dashboard',
            ),
          if (auth.currentRole == UserRole.seller)
            _buildPopupMenuItem(
              value: 'seller',
              icon: Icons.store_outlined,
              text: 'Seller Dashboard',
            ),
          if (auth.currentRole == UserRole.sales)
            _buildPopupMenuItem(
              value: 'sales',
              icon: Icons.point_of_sale_outlined,
              text: 'Sales Dashboard',
            ),
          const PopupMenuDivider(),
          _buildPopupMenuItem(
            value: 'logout',
            icon: Icons.logout,
            text: 'Logout',
            isDestructive: true,
          ),
        ],
      );
    } else {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: TextButton(
          onPressed: () => context.push('/login'),
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 12),
          ),
          child: const Text(
            'Login',
            style: TextStyle(
              color: DesignSystem.white,
              fontWeight: DesignSystem.fontWeightMedium,
              fontSize: DesignSystem.fontSize14,
            ),
          ),
        ),
      );
    }
  }

  PopupMenuItem<String> _buildPopupMenuItem({
    required String value,
    required IconData icon,
    required String text,
    bool isDestructive = false,
  }) {
    return PopupMenuItem(
      value: value,
      child: Row(
        children: [
          Icon(
            icon,
            size: 20,
            color: isDestructive ? DesignSystem.error : null,
          ),
          const SizedBox(width: 12),
          Text(
            text,
            style: TextStyle(
              color: isDestructive ? DesignSystem.error : null,
              fontWeight: DesignSystem.fontWeightMedium,
            ),
          ),
        ],
      ),
    );
  }
}

/// Compact Navbar for inner screens
class NavbarCompact extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBack;
  final List<Widget>? actions;

  const NavbarCompact({
    super.key,
    required this.title,
    this.showBack = true,
    this.actions,
  });

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: DesignSystem.primary,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: SafeArea(
        bottom: false,
        child: Container(
          height: 56,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            children: [
              if (showBack)
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: DesignSystem.white),
                  onPressed: () => context.pop(),
                ),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: DesignSystem.white,
                    fontSize: DesignSystem.fontSize18,
                    fontWeight: DesignSystem.fontWeightMedium,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (actions != null) ...actions!,
            ],
          ),
        ),
      ),
    );
  }
}
