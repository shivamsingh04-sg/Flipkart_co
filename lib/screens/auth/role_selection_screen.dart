import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../config/theme/app_theme.dart';
import '../../config/theme/design_system.dart';
import '../../core/enums/user_role.dart';
import '../../providers/auth_provider.dart';
import '../../services/auth_service.dart';

/// Role selection screen - Professional role selection UI
class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DesignSystem.background,
      appBar: AppBar(
        backgroundColor: DesignSystem.primary,
        elevation: 0,
        title: const Text(
          'Choose Your Role',
          style: TextStyle(
            color: DesignSystem.white,
            fontWeight: DesignSystem.fontWeightMedium,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(DesignSystem.spacing24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(context),
                const SizedBox(height: DesignSystem.spacing32),
                _buildRoleCards(context),
                const SizedBox(height: DesignSystem.spacing24),
                _buildInfoCard(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'How do you want to use our app?',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontWeight: DesignSystem.fontWeightBold,
          ),
        ),
        const SizedBox(height: DesignSystem.spacing8),
        Text(
          'Select the role that best describes you',
          style: Theme.of(
            context,
          ).textTheme.bodyLarge?.copyWith(color: AppTheme.textSecondary),
        ),
      ],
    );
  }

  Widget _buildRoleCards(BuildContext context) {
    final roles = [
      _RoleData(
        role: UserRole.customer,
        icon: Icons.shopping_bag_outlined,
        iconSelected: Icons.shopping_bag,
        title: 'Customer',
        subtitle: 'Browse products, add to cart, and place orders',
        color: DesignSystem.primary,
      ),
      _RoleData(
        role: UserRole.seller,
        icon: Icons.store_outlined,
        iconSelected: Icons.store,
        title: 'Seller',
        subtitle: 'Add and manage your products, view orders',
        color: DesignSystem.success,
      ),
      _RoleData(
        role: UserRole.sales,
        icon: Icons.point_of_sale,
        iconSelected: Icons.point_of_sale,
        title: 'Sales',
        subtitle: 'Manage orders and customer relationships',
        color: DesignSystem.warning,
      ),
      _RoleData(
        role: UserRole.admin,
        icon: Icons.admin_panel_settings_outlined,
        iconSelected: Icons.admin_panel_settings,
        title: 'Admin',
        subtitle:
            'Full access to manage products, categories, orders, and users',
        color: DesignSystem.error,
      ),
    ];

    return Column(
      children: roles.map((role) {
        return Padding(
          padding: const EdgeInsets.only(bottom: DesignSystem.spacing12),
          child: _RoleCard(role: role),
        );
      }).toList(),
    );
  }

  Widget _buildInfoCard() {
    return Container(
      padding: const EdgeInsets.all(DesignSystem.spacing16),
      decoration: BoxDecoration(
        color: DesignSystem.infoLight,
        borderRadius: BorderRadius.circular(DesignSystem.radiusLarge),
      ),
      child: Row(
        children: [
          Icon(Icons.info_outline, color: DesignSystem.info, size: 24),
          const SizedBox(width: DesignSystem.spacing12),
          Expanded(
            child: Text(
              'You can change your role later in settings if needed.',
              style: TextStyle(
                color: DesignSystem.infoDark,
                fontSize: DesignSystem.fontSize14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RoleData {
  final UserRole role;
  final IconData icon;
  final IconData iconSelected;
  final String title;
  final String subtitle;
  final Color color;

  _RoleData({
    required this.role,
    required this.icon,
    required this.iconSelected,
    required this.title,
    required this.subtitle,
    required this.color,
  });
}

class _RoleCard extends StatelessWidget {
  final _RoleData role;

  const _RoleCard({required this.role});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DesignSystem.radiusLarge),
        side: BorderSide(color: AppTheme.borderColor),
      ),
      child: InkWell(
        onTap: () => _selectRole(context, role.role),
        borderRadius: BorderRadius.circular(DesignSystem.radiusLarge),
        child: Padding(
          padding: const EdgeInsets.all(DesignSystem.spacing16),
          child: Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: role.color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(
                    DesignSystem.radiusMedium,
                  ),
                ),
                child: Icon(role.icon, size: 28, color: role.color),
              ),
              const SizedBox(width: DesignSystem.spacing16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      role.title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: DesignSystem.fontWeightSemibold,
                      ),
                    ),
                    const SizedBox(height: DesignSystem.spacing4),
                    Text(
                      role.subtitle,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right,
                size: 24,
                color: AppTheme.textSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _selectRole(BuildContext context, UserRole role) async {
    final authProvider = context.read<AuthProvider>();
    final authService = AuthService();

    final user = authProvider.user;
    if (user != null) {
      await authService.updateUserRole(user.id, role);
      authProvider.fetchUserRole();
    }

    switch (role) {
      case UserRole.admin:
        context.go('/admin/dashboard');
        break;
      case UserRole.seller:
        context.go('/seller/dashboard');
        break;
      case UserRole.sales:
        context.go('/sales/dashboard');
        break;
      case UserRole.customer:
        context.go('/');
        break;
    }
  }
}
