import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../config/theme/app_theme.dart';
import '../../config/theme/design_system.dart';
import '../../core/utils/mock_data.dart';
import '../../widgets/common/footer.dart';
import '../../widgets/common/navbar.dart';
import '../../widgets/common/product_card.dart';

/// Landing / Home page - Professional e-commerce homepage
/// Enhanced with mobile-first responsive design
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final products = MockData.mockProducts.take(10).toList();
    final categories = MockData.mockCategories;
    final isDesktop = MediaQuery.sizeOf(context).width > 1024;
    final isMobile = MediaQuery.sizeOf(context).width < 768;

    return Scaffold(
      appBar: const Navbar(showSearch: true),
      body: RefreshIndicator(
        onRefresh: () async {
          await Future.delayed(const Duration(milliseconds: 500));
        },
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Hero Banner - Full width on mobile
              _buildHeroBanner(context, isMobile),

              // Mobile-friendly categories
              if (isMobile) _buildMobileCategories(context, categories),

              const SizedBox(height: DesignSystem.spacing16),

              // Categories Section - Desktop/Tablet
              if (!isMobile) ...[
                _buildCategoriesSection(context, categories),
                const SizedBox(height: DesignSystem.spacing24),
              ],

              // Featured Products - Grid
              _buildFeaturedSection(context, products, isDesktop),
              const SizedBox(height: DesignSystem.spacing24),

              // Deal of the Day
              _buildDealOfTheDay(context, isMobile),
              const SizedBox(height: DesignSystem.spacing24),

              // Trending Products
              _buildTrendingSection(context, products, isDesktop),
              const SizedBox(height: DesignSystem.spacing24),

              // Brand Showcase
              _buildBrandShowcase(context),
              const SizedBox(height: DesignSystem.spacing24),

              // Footer
              const Footer(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeroBanner(BuildContext context, bool isMobile) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.all(isMobile ? 0 : DesignSystem.spacing16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF2874F0), Color(0xFF1A5ACD)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: isMobile
            ? BorderRadius.zero
            : BorderRadius.circular(DesignSystem.radiusLarge),
      ),
      child: Stack(
        children: [
          // Background Pattern
          Positioned(
            right: -20,
            bottom: -20,
            child: Opacity(
              opacity: 0.1,
              child: Icon(
                Icons.shopping_bag,
                size: isMobile ? 150 : 200,
                color: DesignSystem.white,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(isMobile ? 16 : DesignSystem.spacing24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Big Sale!',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: DesignSystem.secondary,
                    fontWeight: DesignSystem.fontWeightBold,
                  ),
                ),
                const SizedBox(height: DesignSystem.spacing4),
                Text(
                  'Up to 70% Off',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: DesignSystem.white,
                    fontWeight: DesignSystem.fontWeightBold,
                  ),
                ),
                if (isMobile) const SizedBox(height: 4),
                Text(
                  'On top brands',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: DesignSystem.white.withValues(alpha: 0.9),
                  ),
                ),
                const SizedBox(height: DesignSystem.spacing16),
                ElevatedButton(
                  onPressed: () => context.push('/products'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: DesignSystem.secondary,
                    foregroundColor: DesignSystem.textPrimary,
                    padding: EdgeInsets.symmetric(
                      horizontal: isMobile ? 16 : DesignSystem.spacing24,
                      vertical: isMobile ? 10 : DesignSystem.spacing12,
                    ),
                  ),
                  child: Text(
                    'Shop Now',
                    style: TextStyle(
                      fontWeight: DesignSystem.fontWeightSemibold,
                      fontSize: isMobile ? 14 : 15,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileCategories(
    BuildContext context,
    List<dynamic> categories,
  ) {
    return Container(
      height: 100,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final cat = categories[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: _MobileCategoryChip(category: cat),
          );
        },
      ),
    );
  }

  Widget _buildCategoriesSection(
    BuildContext context,
    List<dynamic> categories,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: DesignSystem.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  'Shop by Category',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: DesignSystem.fontWeightSemibold,
                  ),
                ),
              ),
              TextButton(
                onPressed: () => context.push('/products'),
                child: const Text('View All'),
              ),
            ],
          ),
          const SizedBox(height: DesignSystem.spacing12),
          SizedBox(
            height: 120,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(
                horizontal: DesignSystem.spacing4,
              ),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final cat = categories[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: DesignSystem.spacing8,
                  ),
                  child: _CategoryCard(category: cat),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturedSection(
    BuildContext context,
    List<dynamic> products,
    bool isDesktop,
  ) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final isMobile = screenWidth < 768;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 12 : DesignSystem.spacing16,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Featured Products',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: DesignSystem.fontWeightSemibold,
                      ),
                    ),
                    Text(
                      'Handpicked for you',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              TextButton(
                onPressed: () => context.push('/products'),
                child: const Text('View All'),
              ),
            ],
          ),
          const SizedBox(height: DesignSystem.spacing12),
          LayoutBuilder(
            builder: (context, constraints) {
              final crossAxisCount = isDesktop
                  ? 5
                  : constraints.maxWidth > 600
                  ? 4
                  : 2;
              final childAspectRatio = isMobile ? 0.58 : 0.65;
              final spacing = isMobile ? 6.0 : 8.0;

              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.zero,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  childAspectRatio: childAspectRatio,
                  crossAxisSpacing: spacing,
                  mainAxisSpacing: spacing,
                ),
                itemCount: products.length,
                itemBuilder: (context, index) =>
                    ProductCard(product: products[index]),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildDealOfTheDay(BuildContext context, bool isMobile) {
    final dealProduct = MockData.mockProducts.firstWhere(
      (p) => p.discountPercent > 20,
      orElse: () => MockData.mockProducts.first,
    );

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: DesignSystem.spacing16),
      padding: EdgeInsets.all(isMobile ? 12 : DesignSystem.spacing24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFFF8E1), Color(0xFFFFECB3)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(DesignSystem.radiusLarge),
      ),
      child: Row(
        children: [
          // Deal Badge
          Container(
            padding: EdgeInsets.all(isMobile ? 8 : DesignSystem.spacing16),
            decoration: BoxDecoration(
              color: DesignSystem.error,
              borderRadius: BorderRadius.circular(DesignSystem.radiusMedium),
            ),
            child: Column(
              children: [
                Text(
                  'DEAL',
                  style: TextStyle(
                    color: DesignSystem.white,
                    fontWeight: FontWeight.bold,
                    fontSize: isMobile ? 10 : DesignSystem.fontSize12,
                  ),
                ),
                Text(
                  'OF THE',
                  style: TextStyle(
                    color: DesignSystem.white,
                    fontWeight: FontWeight.bold,
                    fontSize: isMobile ? 8 : DesignSystem.fontSize10,
                  ),
                ),
                Text(
                  'DAY',
                  style: TextStyle(
                    color: DesignSystem.white,
                    fontWeight: FontWeight.bold,
                    fontSize: isMobile ? 10 : DesignSystem.fontSize12,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: isMobile ? 12 : DesignSystem.spacing20),
          // Product Info
          Expanded(
            child: isMobile
                ? _buildDealMobile(context, dealProduct)
                : _buildDealDesktop(context, dealProduct),
          ),
        ],
      ),
    );
  }

  Widget _buildDealMobile(BuildContext context, dynamic dealProduct) {
    return Row(
      children: [
        Container(
          width: 70,
          height: 70,
          decoration: BoxDecoration(
            color: DesignSystem.surface,
            borderRadius: BorderRadius.circular(DesignSystem.radiusMedium),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(DesignSystem.radiusMedium),
            child: Image.network(
              dealProduct.imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Icon(
                Icons.image_not_supported,
                color: AppTheme.textSecondary,
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                dealProduct.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: DesignSystem.fontWeightMedium,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Text(
                    '₹${dealProduct.price.toStringAsFixed(0)}',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: DesignSystem.fontSize16,
                      color: DesignSystem.primary,
                    ),
                  ),
                  const SizedBox(width: 4),
                  if (dealProduct.originalPrice != null)
                    Text(
                      '₹${dealProduct.originalPrice!.toStringAsFixed(0)}',
                      style: TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: DesignSystem.fontSize12,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDealDesktop(BuildContext context, dynamic dealProduct) {
    return Row(
      children: [
        // Product Image
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            color: DesignSystem.surface,
            borderRadius: BorderRadius.circular(DesignSystem.radiusMedium),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(DesignSystem.radiusMedium),
            child: Image.network(
              dealProduct.imageUrl,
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
                dealProduct.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: DesignSystem.fontWeightMedium,
                ),
              ),
              const SizedBox(height: DesignSystem.spacing8),
              Row(
                children: [
                  Text(
                    '₹${dealProduct.price.toStringAsFixed(0)}',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: DesignSystem.fontSize20,
                      color: DesignSystem.primary,
                    ),
                  ),
                  const SizedBox(width: DesignSystem.spacing8),
                  if (dealProduct.originalPrice != null)
                    Text(
                      '₹${dealProduct.originalPrice!.toStringAsFixed(0)}',
                      style: TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: DesignSystem.fontSize14,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: DesignSystem.spacing4),
              Row(
                children: [
                  Icon(Icons.star, size: 16, color: DesignSystem.secondary),
                  const SizedBox(width: 4),
                  Text(
                    '${dealProduct.rating} (${dealProduct.reviewCount})',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTrendingSection(
    BuildContext context,
    List<dynamic> products,
    bool isDesktop,
  ) {
    final trendingProducts = products
        .where((p) => p.rating >= 4.0)
        .take(6)
        .toList();

    final screenWidth = MediaQuery.sizeOf(context).width;
    final isMobile = screenWidth < 768;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 12 : DesignSystem.spacing16,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Trending Now',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: DesignSystem.fontWeightSemibold,
                      ),
                    ),
                    Text(
                      'Top rated products',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              TextButton(
                onPressed: () => context.push('/products'),
                child: const Text('View All'),
              ),
            ],
          ),
          const SizedBox(height: DesignSystem.spacing12),
          LayoutBuilder(
            builder: (context, constraints) {
              final crossAxisCount = isDesktop ? 3 : 2;
              final childAspectRatio = isMobile ? 0.62 : 0.75;
              final spacing = isMobile ? 6.0 : 8.0;

              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.zero,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  childAspectRatio: childAspectRatio,
                  crossAxisSpacing: spacing,
                  mainAxisSpacing: spacing,
                ),
                itemCount: trendingProducts.length,
                itemBuilder: (context, index) =>
                    ProductCard(product: trendingProducts[index]),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildBrandShowcase(BuildContext context) {
    final brands = ['Apple', 'Samsung', 'Sony', 'Nike', 'Adidas', 'Puma'];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: DesignSystem.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Top Brands',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: DesignSystem.fontWeightSemibold,
            ),
          ),
          const SizedBox(height: DesignSystem.spacing12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: brands.map((brand) {
              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: DesignSystem.surface,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppTheme.borderColor),
                ),
                child: Text(
                  brand,
                  style: TextStyle(
                    color: AppTheme.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class _MobileCategoryChip extends StatelessWidget {
  final dynamic category;

  const _MobileCategoryChip({required this.category});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => context.push('/products?category=${category.id}'),
      borderRadius: BorderRadius.circular(DesignSystem.radiusMedium),
      child: Container(
        width: 80,
        padding: const EdgeInsets.all(8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: DesignSystem.primarySurface,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Icon(
                _getCategoryIcon(category.id),
                size: 24,
                color: DesignSystem.primary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              category.name,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: DesignSystem.fontSize11,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getCategoryIcon(String id) {
    switch (id) {
      case 'cat_1':
        return Icons.devices;
      case 'cat_2':
        return Icons.checkroom;
      case 'cat_3':
        return Icons.kitchen;
      case 'cat_4':
        return Icons.menu_book;
      default:
        return Icons.category;
    }
  }
}

class _CategoryCard extends StatelessWidget {
  final dynamic category;

  const _CategoryCard({required this.category});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => context.push('/products?category=${category.id}'),
      borderRadius: BorderRadius.circular(DesignSystem.radiusMedium),
      child: Container(
        width: 100,
        padding: const EdgeInsets.all(DesignSystem.spacing8),
        decoration: BoxDecoration(
          color: DesignSystem.surface,
          borderRadius: BorderRadius.circular(DesignSystem.radiusMedium),
          border: Border.all(color: AppTheme.borderColor),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: DesignSystem.primarySurface,
                borderRadius: BorderRadius.circular(DesignSystem.radiusMedium),
              ),
              child: Icon(
                _getCategoryIcon(category.id),
                size: 24,
                color: DesignSystem.primary,
              ),
            ),
            const SizedBox(height: DesignSystem.spacing8),
            Text(
              category.name,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                fontWeight: DesignSystem.fontWeightMedium,
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getCategoryIcon(String id) {
    switch (id) {
      case 'cat_1':
        return Icons.devices;
      case 'cat_2':
        return Icons.checkroom;
      case 'cat_3':
        return Icons.kitchen;
      case 'cat_4':
        return Icons.menu_book;
      default:
        return Icons.category;
    }
  }
}
