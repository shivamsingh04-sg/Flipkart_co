import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../config/theme/app_theme.dart';
import '../../config/theme/design_system.dart';
import '../../providers/auth_provider.dart';
import '../../providers/cart_provider.dart';
import '../../widgets/common/navbar.dart';

/// Checkout page - Professional e-commerce checkout UI
class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final _addressController = TextEditingController(
    text: '123 Main St, City, State - 110001',
  );
  final _cityController = TextEditingController(text: 'New Delhi');
  final _pincodeController = TextEditingController(text: '110001');
  String _paymentMethod = 'cod';

  @override
  void dispose() {
    _addressController.dispose();
    _cityController.dispose();
    _pincodeController.dispose();
    super.dispose();
  }

  Future<void> _placeOrder() async {
    if (!_formKey.currentState!.validate()) return;
    final cart = context.read<CartProvider>();
    final auth = context.read<AuthProvider>();

    if (!auth.isLoggedIn) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please login to place order'),
          backgroundColor: DesignSystem.error,
        ),
      );
      return;
    }

    // If online payment selected, go to payment screen
    if (_paymentMethod == 'online') {
      final totalAmount = cart.totalAmount;
      context.push('/payment', extra: totalAmount);
      return;
    }

    await Future.delayed(const Duration(seconds: 1));
    if (!mounted) return;
    cart.clearCart();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Order placed successfully!'),
        backgroundColor: DesignSystem.success,
      ),
    );
    context.go('/orders');
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final auth = context.watch<AuthProvider>();
    final isDesktop = MediaQuery.sizeOf(context).width > 768;

    if (cart.items.isEmpty && auth.isLoggedIn) {
      return Scaffold(
        appBar: const Navbar(showSearch: false),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.shopping_cart_outlined,
                size: 64,
                color: AppTheme.textSecondary,
              ),
              const SizedBox(height: DesignSystem.spacing16),
              const Text('Your cart is empty'),
              const SizedBox(height: DesignSystem.spacing16),
              ElevatedButton(
                onPressed: () => context.go('/products'),
                child: const Text('Browse Products'),
              ),
            ],
          ),
        ),
      );
    }

    if (!auth.isLoggedIn) {
      return Scaffold(
        appBar: const Navbar(showSearch: false),
        body: Center(
          child: Card(
            margin: const EdgeInsets.all(DesignSystem.spacing24),
            child: Padding(
              padding: const EdgeInsets.all(DesignSystem.spacing24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.lock_outline,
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
                    'Please login to proceed with checkout',
                    style: TextStyle(color: AppTheme.textSecondary),
                  ),
                  const SizedBox(height: DesignSystem.spacing24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () =>
                          context.push('/login?redirect=/checkout'),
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

    return Scaffold(
      backgroundColor: DesignSystem.background,
      appBar: const Navbar(showSearch: false),
      body: isDesktop
          ? _buildDesktopLayout(context, cart)
          : _buildMobileLayout(context, cart),
    );
  }

  Widget _buildMobileLayout(BuildContext context, CartProvider cart) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(DesignSystem.spacing16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Checkout',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: DesignSystem.fontWeightBold,
                ),
              ),
              const SizedBox(height: DesignSystem.spacing24),

              // Shipping Address
              _buildSectionCard(
                title: 'Shipping Address',
                icon: Icons.location_on_outlined,
                children: [
                  TextFormField(
                    controller: _addressController,
                    decoration: const InputDecoration(
                      labelText: 'Address',
                      hintText: 'Enter full address',
                      prefixIcon: Icon(Icons.home_outlined),
                    ),
                    maxLines: 3,
                    validator: (v) =>
                        v == null || v.isEmpty ? 'Enter address' : null,
                  ),
                  const SizedBox(height: DesignSystem.spacing12),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _cityController,
                          decoration: const InputDecoration(labelText: 'City'),
                          validator: (v) =>
                              v == null || v.isEmpty ? 'Enter city' : null,
                        ),
                      ),
                      const SizedBox(width: DesignSystem.spacing12),
                      Expanded(
                        child: TextFormField(
                          controller: _pincodeController,
                          decoration: const InputDecoration(
                            labelText: 'Pincode',
                          ),
                          validator: (v) =>
                              v == null || v.isEmpty ? 'Enter pincode' : null,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: DesignSystem.spacing16),

              // Payment Method
              _buildPaymentSection(),
              const SizedBox(height: DesignSystem.spacing16),

              // Order Summary
              _buildOrderSummaryCard(cart),
              const SizedBox(height: DesignSystem.spacing16),

              // Place Order Button
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: _placeOrder,
                  child: const Text('Place Order'),
                ),
              ),
              const SizedBox(height: DesignSystem.spacing24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDesktopLayout(BuildContext context, CartProvider cart) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(DesignSystem.spacing24),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Left Side - Forms
            Expanded(
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Checkout',
                      style: Theme.of(context).textTheme.headlineMedium
                          ?.copyWith(fontWeight: DesignSystem.fontWeightBold),
                    ),
                    const SizedBox(height: DesignSystem.spacing24),

                    // Shipping Address
                    _buildSectionCard(
                      title: 'Shipping Address',
                      icon: Icons.location_on_outlined,
                      children: [
                        TextFormField(
                          controller: _addressController,
                          decoration: const InputDecoration(
                            labelText: 'Address',
                            hintText: 'Enter full address',
                            prefixIcon: Icon(Icons.home_outlined),
                          ),
                          maxLines: 3,
                          validator: (v) =>
                              v == null || v.isEmpty ? 'Enter address' : null,
                        ),
                        const SizedBox(height: DesignSystem.spacing12),
                        Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                controller: _cityController,
                                decoration: const InputDecoration(
                                  labelText: 'City',
                                ),
                                validator: (v) => v == null || v.isEmpty
                                    ? 'Enter city'
                                    : null,
                              ),
                            ),
                            const SizedBox(width: DesignSystem.spacing12),
                            Expanded(
                              child: TextFormField(
                                controller: _pincodeController,
                                decoration: const InputDecoration(
                                  labelText: 'Pincode',
                                ),
                                validator: (v) => v == null || v.isEmpty
                                    ? 'Enter pincode'
                                    : null,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: DesignSystem.spacing16),

                    // Payment Method
                    _buildPaymentSection(),
                  ],
                ),
              ),
            ),
            const SizedBox(width: DesignSystem.spacing24),

            // Right Side - Order Summary
            SizedBox(
              width: 400,
              child: Column(
                children: [
                  _buildOrderSummaryCard(cart),
                  const SizedBox(height: DesignSystem.spacing16),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: _placeOrder,
                      child: const Text('Place Order'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionCard({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(DesignSystem.spacing16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: DesignSystem.primary),
                const SizedBox(width: DesignSystem.spacing8),
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: DesignSystem.fontSize16,
                  ),
                ),
              ],
            ),
            const SizedBox(height: DesignSystem.spacing16),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(DesignSystem.spacing16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.payment_outlined, color: DesignSystem.primary),
                const SizedBox(width: DesignSystem.spacing8),
                Text(
                  'Payment Method',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: DesignSystem.fontSize16,
                  ),
                ),
              ],
            ),
            const SizedBox(height: DesignSystem.spacing16),
            RadioListTile<String>(
              value: 'cod',
              groupValue: _paymentMethod,
              onChanged: (value) => setState(() => _paymentMethod = value!),
              title: const Text('Cash on Delivery'),
              secondary: const Icon(Icons.money_outlined),
            ),
            RadioListTile<String>(
              value: 'online',
              groupValue: _paymentMethod,
              onChanged: (value) => setState(() => _paymentMethod = value!),
              title: const Text('Online Payment (UPI/Cards/Wallets)'),
              secondary: const Icon(Icons.credit_card_outlined),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderSummaryCard(CartProvider cart) {
    final tax = cart.totalAmount * 0.18;
    final shipping = cart.totalAmount > 500 ? 0 : 50;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(DesignSystem.spacing16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Order Summary',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: DesignSystem.fontSize16,
              ),
            ),
            const SizedBox(height: DesignSystem.spacing16),
            ...cart.items.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: DesignSystem.spacing8),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${item.product.name} x ${item.quantity}',
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Text('₹${item.subtotal.toStringAsFixed(0)}'),
                  ],
                ),
              ),
            ),
            const Divider(height: DesignSystem.spacing16),
            _buildSummaryRow('Subtotal', cart.totalAmount - tax - shipping),
            _buildSummaryRow('Shipping', shipping.toDouble()),
            _buildSummaryRow('Tax', tax),
            const Divider(height: DesignSystem.spacing16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: DesignSystem.fontSize18,
                  ),
                ),
                Text(
                  '₹${cart.totalAmount.toStringAsFixed(0)}',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: DesignSystem.fontSize18,
                    color: DesignSystem.primary,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, double value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: DesignSystem.spacing4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: AppTheme.textSecondary)),
          Text('₹${value.toStringAsFixed(0)}'),
        ],
      ),
    );
  }
}
