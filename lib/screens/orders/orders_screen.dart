import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../config/theme/app_theme.dart';
import '../../config/theme/design_system.dart';
import '../../core/utils/mock_data.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/common/navbar.dart';

/// Orders page - Protected route. Shows order history.
class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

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
                    Icons.receipt_long_outlined,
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
                    'Login to view your orders',
                    style: TextStyle(color: AppTheme.textSecondary),
                  ),
                  const SizedBox(height: DesignSystem.spacing24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => context.push('/login?redirect=/orders'),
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

    final orders = MockData.getMockOrders(auth.user!.id);

    return Scaffold(
      backgroundColor: DesignSystem.background,
      appBar: const Navbar(showSearch: false),
      body: orders.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.receipt_long_outlined,
                    size: 80,
                    color: AppTheme.textSecondary,
                  ),
                  const SizedBox(height: DesignSystem.spacing16),
                  Text(
                    'No orders yet',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: DesignSystem.fontWeightMedium,
                    ),
                  ),
                  const SizedBox(height: DesignSystem.spacing8),
                  Text(
                    'Start shopping to see your orders here',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppTheme.textSecondary,
                    ),
                  ),
                  const SizedBox(height: DesignSystem.spacing24),
                  ElevatedButton.icon(
                    onPressed: () => context.push('/products'),
                    icon: const Icon(Icons.shopping_bag_outlined),
                    label: const Text('Start Shopping'),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(DesignSystem.spacing16),
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final order = orders[index];
                return _OrderCard(order: order);
              },
            ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  final dynamic order;

  const _OrderCard({required this.order});

  @override
  Widget build(BuildContext context) {
    final statusColor = _getStatusColor(order.status);

    return Card(
      margin: const EdgeInsets.only(bottom: DesignSystem.spacing12),
      child: Padding(
        padding: const EdgeInsets.all(DesignSystem.spacing16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Order #${order.id}',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: DesignSystem.fontWeightSemibold,
                      ),
                    ),
                    const SizedBox(height: DesignSystem.spacing4),
                    Text(
                      'Placed on ${_formatDate(order.createdAt)}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: DesignSystem.spacing12,
                    vertical: DesignSystem.spacing6,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(
                      DesignSystem.radiusSmall,
                    ),
                  ),
                  child: Text(
                    order.status,
                    style: TextStyle(
                      color: statusColor,
                      fontWeight: DesignSystem.fontWeightMedium,
                      fontSize: DesignSystem.fontSize12,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: DesignSystem.spacing16),

            // Items
            ...order.items.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: DesignSystem.spacing8),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${item.productName} x ${item.quantity}',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                    Text(
                      '₹${item.subtotal.toStringAsFixed(0)}',
                      style: TextStyle(
                        fontWeight: DesignSystem.fontWeightMedium,
                        fontSize: DesignSystem.fontSize14,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const Divider(height: DesignSystem.spacing16),

            // Total
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: DesignSystem.fontWeightSemibold,
                  ),
                ),
                Text(
                  '₹${order.totalAmount.toStringAsFixed(0)}',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: DesignSystem.fontWeightBold,
                    color: DesignSystem.primary,
                  ),
                ),
              ],
            ),

            const SizedBox(height: DesignSystem.spacing12),

            // Track Order Button
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {},
                child: const Text('Track Order'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'delivered':
        return DesignSystem.success;
      case 'shipped':
        return DesignSystem.info;
      case 'processing':
        return DesignSystem.warning;
      case 'cancelled':
        return DesignSystem.error;
      default:
        return DesignSystem.textSecondary;
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
