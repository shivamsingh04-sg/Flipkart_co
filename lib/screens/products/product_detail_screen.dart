import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../config/theme/app_theme.dart';
import '../../config/theme/design_system.dart';
import '../../core/models/product_model.dart';
import '../../core/utils/mock_data.dart';
import '../../providers/cart_provider.dart';
import '../../widgets/common/navbar.dart';
import '../../widgets/common/product_card.dart';

/// Product details page - Professional e-commerce product detail
class ProductDetailScreen extends StatelessWidget {
  final String productId;

  const ProductDetailScreen({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    ProductModel? product;
    try {
      product = MockData.mockProducts.firstWhere((p) => p.id == productId);
    } catch (_) {
      product = null;
    }

    if (product == null) {
      return Scaffold(
        appBar: const Navbar(showSearch: false),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.error_outline,
                size: 64,
                color: AppTheme.textSecondary,
              ),
              const SizedBox(height: DesignSystem.spacing16),
              Text(
                'Product Not Found',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: DesignSystem.spacing8),
              Text(
                'The product you are looking for does not exist.',
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(color: AppTheme.textSecondary),
              ),
              const SizedBox(height: DesignSystem.spacing24),
              ElevatedButton(
                onPressed: () => context.go('/products'),
                child: const Text('Browse Products'),
              ),
            ],
          ),
        ),
      );
    }

    final cart = context.watch<CartProvider>();
    final inCart = cart.isInCart(productId);
    final discount = product.discountPercent.round();

    return Scaffold(
      backgroundColor: DesignSystem.background,
      appBar: const Navbar(showSearch: true),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image
            _buildProductImage(context, product, discount),

            // Product Info
            _buildProductInfo(context, product, discount, inCart, cart),

            // Related Products
            _buildRelatedProducts(context),
          ],
        ),
      ),
    );
  }

  Widget _buildProductImage(
    BuildContext context,
    ProductModel product,
    int discount,
  ) {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          color: DesignSystem.surface,
          child: AspectRatio(
            aspectRatio: 1,
            child: Image.network(
              product.imageUrl,
              fit: BoxFit.contain,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Center(
                  child: CircularProgressIndicator(
                    value: loadingProgress.expectedTotalBytes != null
                        ? loadingProgress.cumulativeBytesLoaded /
                              loadingProgress.expectedTotalBytes!
                        : null,
                  ),
                );
              },
              errorBuilder: (_, __, ___) => Container(
                color: DesignSystem.surfaceVariant,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.image_not_supported,
                      size: 64,
                      color: AppTheme.textSecondary,
                    ),
                    const SizedBox(height: DesignSystem.spacing8),
                    Text(
                      'Image not available',
                      style: TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: DesignSystem.fontSize14,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        // Discount Badge
        if (discount > 0)
          Positioned(
            top: DesignSystem.spacing16,
            left: DesignSystem.spacing16,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: DesignSystem.spacing12,
                vertical: DesignSystem.spacing6,
              ),
              decoration: BoxDecoration(
                color: DesignSystem.success,
                borderRadius: BorderRadius.circular(DesignSystem.radiusSmall),
              ),
              child: Text(
                '$discount% OFF',
                style: const TextStyle(
                  color: DesignSystem.white,
                  fontWeight: DesignSystem.fontWeightBold,
                  fontSize: DesignSystem.fontSize14,
                ),
              ),
            ),
          ),
        // Share Button
        Positioned(
          top: DesignSystem.spacing16,
          right: DesignSystem.spacing16,
          child: Container(
            decoration: BoxDecoration(
              color: DesignSystem.surface,
              borderRadius: BorderRadius.circular(DesignSystem.radiusFull),
            ),
            child: IconButton(
              onPressed: () {
                // TODO: Share functionality
              },
              icon: const Icon(Icons.share_outlined),
              color: AppTheme.textSecondary,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildProductInfo(
    BuildContext context,
    ProductModel product,
    int discount,
    bool inCart,
    CartProvider cart,
  ) {
    return Container(
      padding: const EdgeInsets.all(DesignSystem.spacing16),
      decoration: BoxDecoration(
        color: DesignSystem.surface,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(DesignSystem.radiusXL),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Brand
          Text(
            product.categoryId.toUpperCase(),
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: AppTheme.textSecondary,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: DesignSystem.spacing4),

          // Product Name
          Text(
            product.name,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: DesignSystem.fontWeightSemibold,
            ),
          ),
          const SizedBox(height: DesignSystem.spacing12),

          // Rating
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: DesignSystem.secondary,
                  borderRadius: BorderRadius.circular(DesignSystem.radiusSmall),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.star, size: 14, color: DesignSystem.textPrimary),
                    const SizedBox(width: 4),
                    Text(
                      '${product.rating}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: DesignSystem.fontSize12,
                        color: DesignSystem.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: DesignSystem.spacing8),
              Text(
                '${product.reviewCount} reviews',
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: AppTheme.textSecondary),
              ),
            ],
          ),
          const SizedBox(height: DesignSystem.spacing16),

          // Price
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                '₹${product.price.toStringAsFixed(0)}',
                style: TextStyle(
                  fontSize: DesignSystem.fontSize24,
                  fontWeight: FontWeight.bold,
                  color: DesignSystem.textPrimary,
                ),
              ),
              if (product.originalPrice != null) ...[
                const SizedBox(width: DesignSystem.spacing12),
                Text(
                  '₹${product.originalPrice!.toStringAsFixed(0)}',
                  style: TextStyle(
                    fontSize: DesignSystem.fontSize16,
                    color: AppTheme.textSecondary,
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
                const SizedBox(width: DesignSystem.spacing8),
                if (discount > 0)
                  Text(
                    '${((1 - product.price / product.originalPrice!) * 100).round()}% off',
                    style: TextStyle(
                      fontSize: DesignSystem.fontSize14,
                      color: DesignSystem.success,
                      fontWeight: DesignSystem.fontWeightMedium,
                    ),
                  ),
              ],
            ],
          ),
          const SizedBox(height: DesignSystem.spacing20),

          // Description
          Text(
            'Description',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: DesignSystem.fontWeightSemibold,
            ),
          ),
          const SizedBox(height: DesignSystem.spacing8),
          Text(
            product.description,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppTheme.textSecondary,
              height: 1.5,
            ),
          ),
          const SizedBox(height: DesignSystem.spacing24),

          // Action Buttons
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {
                    if (inCart) {
                      context.push('/cart');
                    } else {
                      cart.addToCart(product);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Row(
                            children: [
                              const Icon(
                                Icons.check_circle,
                                color: DesignSystem.white,
                              ),
                              const SizedBox(width: DesignSystem.spacing12),
                              const Text('Added to cart'),
                            ],
                          ),
                          backgroundColor: DesignSystem.success,
                        ),
                      );
                    }
                  },
                  icon: Icon(
                    inCart ? Icons.shopping_cart : Icons.add_shopping_cart,
                  ),
                  label: Text(inCart ? 'Go to Cart' : 'Add to Cart'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      vertical: DesignSystem.spacing16,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: DesignSystem.spacing12),
              // Wishlist Button
              IconButton(
                onPressed: () {
                  // TODO: Add to wishlist
                },
                icon: const Icon(Icons.favorite_border_outlined),
                style: IconButton.styleFrom(
                  backgroundColor: DesignSystem.surfaceVariant,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRelatedProducts(BuildContext context) {
    final relatedProducts = MockData.mockProducts
        .where((p) => p.categoryId == 'electronics')
        .take(4)
        .toList();

    return Container(
      padding: const EdgeInsets.all(DesignSystem.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Related Products',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: DesignSystem.fontWeightSemibold,
            ),
          ),
          const SizedBox(height: DesignSystem.spacing16),
          SizedBox(
            height: 260,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: relatedProducts.length,
              itemBuilder: (context, index) {
                final product = relatedProducts[index];
                return SizedBox(
                  width: 160,
                  child: Padding(
                    padding: const EdgeInsets.only(
                      right: DesignSystem.spacing12,
                    ),
                    child: ProductCard(product: product),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
