import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../config/theme/app_theme.dart';
import '../../config/theme/design_system.dart';
import '../../providers/cart_provider.dart';
import '../../services/cart_service.dart';
import '../../widgets/common/navbar.dart';

/// Cart page - Professional e-commerce cart UI
class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final isDesktop = MediaQuery.sizeOf(context).width > 768;

    return Scaffold(
      backgroundColor: DesignSystem.background,
      appBar: const Navbar(showSearch: false),
      body: cart.items.isEmpty
          ? _buildEmptyState(context)
          : isDesktop
          ? _buildDesktopLayout(context, cart)
          : _buildMobileLayout(context, cart),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(DesignSystem.spacing32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.shopping_cart_outlined,
              size: 80,
              color: AppTheme.textSecondary,
            ),
            const SizedBox(height: DesignSystem.spacing16),
            Text(
              'Your cart is empty',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: DesignSystem.fontWeightMedium,
              ),
            ),
            const SizedBox(height: DesignSystem.spacing8),
            Text(
              'Looks like you haven\'t added anything to your cart yet.',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: AppTheme.textSecondary),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: DesignSystem.spacing24),
            ElevatedButton.icon(
              onPressed: () => context.push('/products'),
              icon: const Icon(Icons.shopping_bag_outlined),
              label: const Text('Start Shopping'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMobileLayout(BuildContext context, CartProvider cart) {
    return Column(
      children: [
        // Cart Items
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(DesignSystem.spacing16),
            itemCount: cart.items.length,
            itemBuilder: (context, index) {
              final item = cart.items[index];
              return _CartItemCard(
                item: item,
                onUpdateQuantity: (quantity) =>
                    cart.updateQuantity(item.product.id, quantity),
                onRemove: () => cart.removeFromCart(item.product.id),
              );
            },
          ),
        ),

        // Bottom Bar
        _buildBottomBar(context, cart),
      ],
    );
  }

  Widget _buildDesktopLayout(BuildContext context, CartProvider cart) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(DesignSystem.spacing24),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Cart Items
            Expanded(
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(DesignSystem.spacing16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Shopping Cart (${cart.itemCount} items)',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: DesignSystem.fontWeightSemibold,
                        ),
                      ),
                      const SizedBox(height: DesignSystem.spacing16),
                      ...cart.items.map(
                        (item) => _CartItemRow(
                          item: item,
                          onUpdateQuantity: (quantity) =>
                              cart.updateQuantity(item.product.id, quantity),
                          onRemove: () => cart.removeFromCart(item.product.id),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: DesignSystem.spacing24),
            // Order Summary
            SizedBox(width: 360, child: _buildOrderSummary(context, cart)),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomBar(BuildContext context, CartProvider cart) {
    return Container(
      padding: const EdgeInsets.all(DesignSystem.spacing16),
      decoration: BoxDecoration(
        color: DesignSystem.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Total',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppTheme.textSecondary,
                    ),
                  ),
                  Text(
                    '₹${cart.totalAmount.toStringAsFixed(0)}',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: DesignSystem.fontWeightBold,
                    ),
                  ),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: () => context.push('/checkout'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: DesignSystem.spacing32,
                  vertical: DesignSystem.spacing12,
                ),
              ),
              child: const Text('Checkout'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderSummary(BuildContext context, CartProvider cart) {
    final tax = cart.totalAmount * 0.18;
    final shipping = 0.0;
    final subtotal = cart.totalAmount - tax;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(DesignSystem.spacing20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Order Summary',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: DesignSystem.fontWeightSemibold,
              ),
            ),
            const SizedBox(height: DesignSystem.spacing16),
            _buildSummaryRow('Subtotal', subtotal),
            const SizedBox(height: DesignSystem.spacing8),
            _buildSummaryRow('Shipping', shipping),
            const SizedBox(height: DesignSystem.spacing8),
            _buildSummaryRow('Tax', tax),
            const Divider(height: DesignSystem.spacing24),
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
                  '₹${cart.totalAmount.toStringAsFixed(0)}',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: DesignSystem.fontWeightBold,
                    color: DesignSystem.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: DesignSystem.spacing20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => context.push('/checkout'),
                child: const Text('Proceed to Checkout'),
              ),
            ),
            const SizedBox(height: DesignSystem.spacing12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => context.push('/products'),
                child: const Text('Continue Shopping'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, double value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(color: AppTheme.textSecondary)),
        Text('₹${value.toStringAsFixed(0)}'),
      ],
    );
  }
}

class _CartItemCard extends StatelessWidget {
  final CartItem item;
  final VoidCallback onRemove;
  final Function(int) onUpdateQuantity;

  const _CartItemCard({
    required this.item,
    required this.onRemove,
    required this.onUpdateQuantity,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: DesignSystem.spacing12),
      child: Padding(
        padding: const EdgeInsets.all(DesignSystem.spacing12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: DesignSystem.surfaceVariant,
                borderRadius: BorderRadius.circular(DesignSystem.radiusMedium),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(DesignSystem.radiusMedium),
                child: Image.network(
                  item.product.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Icon(
                    Icons.image_not_supported,
                    color: AppTheme.textSecondary,
                  ),
                ),
              ),
            ),
            const SizedBox(width: DesignSystem.spacing12),
            // Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.product.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: DesignSystem.fontWeightMedium,
                    ),
                  ),
                  const SizedBox(height: DesignSystem.spacing4),
                  Text(
                    '₹${item.product.price.toStringAsFixed(0)}',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: DesignSystem.fontSize16,
                    ),
                  ),
                  const SizedBox(height: DesignSystem.spacing12),
                  Row(
                    children: [
                      // Quantity Selector
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: AppTheme.borderColor),
                          borderRadius: BorderRadius.circular(
                            DesignSystem.radiusSmall,
                          ),
                        ),
                        child: Row(
                          children: [
                            IconButton(
                              onPressed: item.quantity > 1
                                  ? () => onUpdateQuantity(item.quantity - 1)
                                  : onRemove,
                              icon: const Icon(Icons.remove, size: 18),
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: DesignSystem.spacing12,
                              ),
                              child: Text(
                                '${item.quantity}',
                                style: const TextStyle(
                                  fontWeight: DesignSystem.fontWeightMedium,
                                ),
                              ),
                            ),
                            IconButton(
                              onPressed: () =>
                                  onUpdateQuantity(item.quantity + 1),
                              icon: const Icon(Icons.add, size: 18),
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      // Subtotal
                      Text(
                        '₹${item.subtotal.toStringAsFixed(0)}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: DesignSystem.fontSize15,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CartItemRow extends StatelessWidget {
  final CartItem item;
  final VoidCallback onRemove;
  final Function(int) onUpdateQuantity;

  const _CartItemRow({
    required this.item,
    required this.onRemove,
    required this.onUpdateQuantity,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: DesignSystem.spacing16),
      child: Row(
        children: [
          // Product Image
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: DesignSystem.surfaceVariant,
              borderRadius: BorderRadius.circular(DesignSystem.radiusMedium),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(DesignSystem.radiusMedium),
              child: Image.network(
                item.product.imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Icon(
                  Icons.image_not_supported,
                  color: AppTheme.textSecondary,
                ),
              ),
            ),
          ),
          const SizedBox(width: DesignSystem.spacing16),
          // Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.product.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: DesignSystem.fontWeightMedium,
                  ),
                ),
                const SizedBox(height: DesignSystem.spacing4),
                Text(
                  '₹${item.product.price.toStringAsFixed(0)}',
                  style: TextStyle(color: AppTheme.textSecondary),
                ),
              ],
            ),
          ),
          // Quantity
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: AppTheme.borderColor),
              borderRadius: BorderRadius.circular(DesignSystem.radiusSmall),
            ),
            child: Row(
              children: [
                IconButton(
                  onPressed: item.quantity > 1
                      ? () => onUpdateQuantity(item.quantity - 1)
                      : onRemove,
                  icon: const Icon(Icons.remove, size: 18),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: DesignSystem.spacing12,
                  ),
                  child: Text(
                    '${item.quantity}',
                    style: const TextStyle(
                      fontWeight: DesignSystem.fontWeightMedium,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () => onUpdateQuantity(item.quantity + 1),
                  icon: const Icon(Icons.add, size: 18),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ),
          ),
          const SizedBox(width: DesignSystem.spacing16),
          // Subtotal
          SizedBox(
            width: 80,
            child: Text(
              '₹${item.subtotal.toStringAsFixed(0)}',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: DesignSystem.fontSize15,
              ),
              textAlign: TextAlign.end,
            ),
          ),
          // Remove Button
          IconButton(
            onPressed: onRemove,
            icon: Icon(Icons.delete_outline, color: AppTheme.textSecondary),
          ),
        ],
      ),
    );
  }
}
