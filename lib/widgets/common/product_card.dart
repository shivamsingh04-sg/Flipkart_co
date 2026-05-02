import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../config/theme/app_theme.dart';
import '../../config/theme/design_system.dart';
import '../../core/models/product_model.dart';

/// Reusable ProductCard - Professional e-commerce product card
/// Shows image, name, price, discount badge, and rating
class ProductCard extends StatelessWidget {
  final ProductModel product;
  final bool compact;

  const ProductCard({super.key, required this.product, this.compact = false});

  @override
  Widget build(BuildContext context) {
    final discount = product.discountPercent.round();

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DesignSystem.radiusLarge),
        side: BorderSide(color: AppTheme.borderColor),
      ),
      child: InkWell(
        onTap: () => context.push('/products/${product.id}'),
        borderRadius: BorderRadius.circular(DesignSystem.radiusLarge),
        child: compact
            ? _buildCompactLayout(context)
            : _buildFullLayout(context, discount),
      ),
    );
  }

  Widget _buildFullLayout(BuildContext context, int discount) {
    return Padding(
      padding: const EdgeInsets.all(DesignSystem.spacing12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Image with discount badge
          Stack(
            children: [
              AspectRatio(
                aspectRatio: 1,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(
                    DesignSystem.radiusMedium,
                  ),
                  child: Image.network(
                    product.imageUrl,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Container(
                        color: DesignSystem.surfaceVariant,
                        child: const Center(child: CircularProgressIndicator()),
                      );
                    },
                    errorBuilder: (_, __, ___) => Container(
                      color: DesignSystem.surfaceVariant,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.image_not_supported,
                            size: 32,
                            color: AppTheme.textSecondary,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'No Image',
                            style: TextStyle(
                              fontSize: DesignSystem.fontSize10,
                              color: AppTheme.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              if (discount > 0)
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: DesignSystem.success,
                      borderRadius: BorderRadius.circular(
                        DesignSystem.radiusSmall,
                      ),
                    ),
                    child: Text(
                      '$discount% OFF',
                      style: const TextStyle(
                        color: DesignSystem.white,
                        fontSize: DesignSystem.fontSize11,
                        fontWeight: DesignSystem.fontWeightBold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: DesignSystem.spacing12),
          // Product name
          Text(
            product.name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(height: 1.3),
          ),
          const SizedBox(height: DesignSystem.spacing8),
          // Price row
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                '₹${product.price.toStringAsFixed(0)}',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: DesignSystem.fontSize16,
                  color: DesignSystem.textPrimary,
                ),
              ),
              if (product.originalPrice != null) ...[
                const SizedBox(width: DesignSystem.spacing8),
                Text(
                  '₹${product.originalPrice!.toStringAsFixed(0)}',
                  style: TextStyle(
                    color: AppTheme.textSecondary,
                    fontSize: DesignSystem.fontSize12,
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: DesignSystem.spacing4),
          // Rating row
          if (product.rating > 0)
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: DesignSystem.secondary,
                    borderRadius: BorderRadius.circular(
                      DesignSystem.radiusSmall,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.star,
                        size: 10,
                        color: DesignSystem.textPrimary,
                      ),
                      const SizedBox(width: 2),
                      Text(
                        '${product.rating}',
                        style: TextStyle(
                          fontSize: DesignSystem.fontSize10,
                          fontWeight: DesignSystem.fontWeightMedium,
                          color: DesignSystem.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: DesignSystem.spacing6),
                Text(
                  '(${product.reviewCount})',
                  style: TextStyle(
                    fontSize: DesignSystem.fontSize11,
                    color: AppTheme.textSecondary,
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildCompactLayout(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 80,
          height: 80,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(DesignSystem.radiusMedium),
            child: Image.network(
              product.imageUrl,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Container(
                  color: DesignSystem.surfaceVariant,
                  child: const Center(
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                );
              },
              errorBuilder: (_, __, ___) => Container(
                color: DesignSystem.surfaceVariant,
                child: Icon(
                  Icons.image_not_supported,
                  color: AppTheme.textSecondary,
                ),
              ),
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(DesignSystem.spacing12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: DesignSystem.spacing4),
                Row(
                  children: [
                    Text(
                      '₹${product.price.toStringAsFixed(0)}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: DesignSystem.fontSize15,
                      ),
                    ),
                    if (product.originalPrice != null) ...[
                      const SizedBox(width: DesignSystem.spacing8),
                      Text(
                        '₹${product.originalPrice!.toStringAsFixed(0)}',
                        style: TextStyle(
                          color: AppTheme.textSecondary,
                          fontSize: DesignSystem.fontSize12,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Horizontal Product Card for lists
class ProductCardHorizontal extends StatelessWidget {
  final ProductModel product;
  final VoidCallback? onAddToCart;

  const ProductCardHorizontal({
    super.key,
    required this.product,
    this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    final discount = product.discountPercent.round();

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DesignSystem.radiusLarge),
        side: BorderSide(color: AppTheme.borderColor),
      ),
      child: InkWell(
        onTap: () => context.push('/products/${product.id}'),
        borderRadius: BorderRadius.circular(DesignSystem.radiusLarge),
        child: Padding(
          padding: const EdgeInsets.all(DesignSystem.spacing12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image
              SizedBox(
                width: 100,
                height: 100,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(
                    DesignSystem.radiusMedium,
                  ),
                  child: Image.network(
                    product.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: DesignSystem.surfaceVariant,
                      child: Icon(
                        Icons.image_not_supported,
                        color: AppTheme.textSecondary,
                      ),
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
                    if (discount > 0)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: DesignSystem.successLight,
                          borderRadius: BorderRadius.circular(
                            DesignSystem.radiusSmall,
                          ),
                        ),
                        child: Text(
                          '$discount% OFF',
                          style: const TextStyle(
                            color: DesignSystem.success,
                            fontSize: DesignSystem.fontSize10,
                            fontWeight: DesignSystem.fontWeightBold,
                          ),
                        ),
                      ),
                    const SizedBox(height: DesignSystem.spacing8),
                    Text(
                      product.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: DesignSystem.fontWeightMedium,
                      ),
                    ),
                    const SizedBox(height: DesignSystem.spacing4),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          '₹${product.price.toStringAsFixed(0)}',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: DesignSystem.fontSize18,
                            color: DesignSystem.textPrimary,
                          ),
                        ),
                        if (product.originalPrice != null) ...[
                          const SizedBox(width: DesignSystem.spacing8),
                          Text(
                            '₹${product.originalPrice!.toStringAsFixed(0)}',
                            style: TextStyle(
                              color: AppTheme.textSecondary,
                              fontSize: DesignSystem.fontSize14,
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                        ],
                      ],
                    ),
                    const Spacer(),
                    // Add to cart button
                    if (onAddToCart != null)
                      SizedBox(
                        height: 32,
                        child: ElevatedButton.icon(
                          onPressed: onAddToCart,
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: DesignSystem.spacing12,
                            ),
                          ),
                          icon: const Icon(Icons.add_shopping_cart, size: 16),
                          label: const Text('Add'),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
