import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../config/theme/app_theme.dart';
import '../../config/theme/design_system.dart';
import '../../core/models/product_model.dart';
import '../../core/utils/mock_data.dart';
import '../../widgets/common/footer.dart';
import '../../widgets/common/navbar.dart';
import '../../widgets/common/product_card.dart';

/// Product listing page - Professional e-commerce product listing
class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  String? _selectedCategoryId;
  String _sortBy = 'popular';

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final category = GoRouterState.of(context).uri.queryParameters['category'];
    if (category != null) _selectedCategoryId = category;
  }

  @override
  Widget build(BuildContext context) {
    List<ProductModel> products = MockData.mockProducts;

    if (_selectedCategoryId != null) {
      products = products
          .where((p) => p.categoryId == _selectedCategoryId)
          .toList();
    }

    // Sort products
    products = _sortProducts(products);

    final categories = MockData.mockCategories;
    final isDesktop = MediaQuery.sizeOf(context).width > 1024;

    return Scaffold(
      backgroundColor: DesignSystem.background,
      appBar: const Navbar(showSearch: true),
      body: Column(
        children: [
          // Filters Bar
          _buildFiltersBar(context, categories),

          // Products Grid
          Expanded(
            child: CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.all(DesignSystem.spacing16),
                  sliver: SliverLayoutBuilder(
                    builder: (context, constraints) {
                      final crossAxisCount = constraints.crossAxisExtent > 1200
                          ? 5
                          : constraints.crossAxisExtent > 900
                          ? 4
                          : constraints.crossAxisExtent > 600
                          ? 3
                          : 2;
                      return SliverGrid(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: crossAxisCount,
                          childAspectRatio: isDesktop ? 0.7 : 0.6,
                          crossAxisSpacing: DesignSystem.spacing12,
                          mainAxisSpacing: DesignSystem.spacing12,
                        ),
                        delegate: SliverChildBuilderDelegate(
                          (context, index) =>
                              ProductCard(product: products[index]),
                          childCount: products.length,
                        ),
                      );
                    },
                  ),
                ),
                const SliverToBoxAdapter(child: Footer()),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<ProductModel> _sortProducts(List<ProductModel> products) {
    switch (_sortBy) {
      case 'price-low':
        return products..sort((a, b) => a.price.compareTo(b.price));
      case 'price-high':
        return products..sort((a, b) => b.price.compareTo(a.price));
      case 'rating':
        return products..sort((a, b) => b.rating.compareTo(a.rating));
      case 'newest':
        return products;
      default:
        return products;
    }
  }

  Widget _buildFiltersBar(BuildContext context, List<dynamic> categories) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: DesignSystem.spacing16,
        vertical: DesignSystem.spacing12,
      ),
      decoration: BoxDecoration(
        color: DesignSystem.surface,
        border: Border(bottom: BorderSide(color: AppTheme.borderColor)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              // Category Filters
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildFilterChip(
                        label: 'All',
                        isSelected: _selectedCategoryId == null,
                        onTap: () => setState(() => _selectedCategoryId = null),
                      ),
                      ...categories.map(
                        (c) => Padding(
                          padding: const EdgeInsets.only(
                            left: DesignSystem.spacing8,
                          ),
                          child: _buildFilterChip(
                            label: c.name,
                            isSelected: _selectedCategoryId == c.id,
                            onTap: () =>
                                setState(() => _selectedCategoryId = c.id),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Sort Dropdown
              PopupMenuButton<String>(
                icon: const Icon(Icons.sort_outlined),
                onSelected: (value) => setState(() => _sortBy = value),
                itemBuilder: (context) => [
                  _buildSortItem('popular', 'Popular'),
                  _buildSortItem('price-low', 'Price: Low to High'),
                  _buildSortItem('price-high', 'Price: High to Low'),
                  _buildSortItem('rating', 'Top Rated'),
                  _buildSortItem('newest', 'Newest'),
                ],
              ),
            ],
          ),

          // Result Count
          Padding(
            padding: const EdgeInsets.only(top: DesignSystem.spacing8),
            child: Text(
              'Showing results',
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: AppTheme.textSecondary),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) => onTap(),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DesignSystem.radiusFull),
      ),
    );
  }

  PopupMenuItem<String> _buildSortItem(String value, String label) {
    return PopupMenuItem(value: value, child: Text(label));
  }
}
