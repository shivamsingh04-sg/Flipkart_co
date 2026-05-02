import 'dart:math';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../config/theme/app_theme.dart';
import '../../config/theme/design_system.dart';
import '../../providers/auth_provider.dart';
import '../../providers/cart_provider.dart';

/// Payment Screen - UPI, QR Code, and Digital Payment Options
class PaymentScreen extends StatefulWidget {
  final double amount;

  const PaymentScreen({super.key, required this.amount});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String _selectedPaymentMethod = 'upi';
  final _upiController = TextEditingController();
  bool _isProcessing = false;

  // Demo UPI ID for the merchant
  final String _merchantUpiId = 'merchant@upi';

  @override
  void dispose() {
    _upiController.dispose();
    super.dispose();
  }

  Future<void> _processPayment(String appName) async {
    if (_isProcessing) return;

    setState(() => _isProcessing = true);

    // Show payment processing dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 16),
            Text('Opening $appName...', style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            const Text(
              'Please complete payment in the app',
              style: TextStyle(color: AppTheme.textSecondary),
            ),
          ],
        ),
      ),
    );

    // Simulate payment processing
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;
    Navigator.of(context).pop(); // Close dialog

    // In production, you would use url_launcher or app links
    // to deep link to PhonePe/Paytm/GPay

    // For demo, show success
    _showPaymentSuccessDialog();
  }

  void _showPaymentSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        title: Row(
          children: [
            const Icon(
              Icons.check_circle,
              color: DesignSystem.success,
              size: 28,
            ),
            const SizedBox(width: 8),
            const Text('Payment Successful!'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Amount: ₹${widget.amount.toStringAsFixed(2)}'),
            const SizedBox(height: 8),
            const Text(
              'Your order has been placed successfully!',
              style: TextStyle(color: AppTheme.textSecondary),
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              final cart = context.read<CartProvider>();
              cart.clearCart();
              context.go('/orders');
            },
            child: const Text('View Orders'),
          ),
        ],
      ),
    );
  }

  Future<void> _payWithUpi() async {
    if (_selectedPaymentMethod == 'qr') {
      // Show QR Code dialog
      _showQRCodeDialog();
      return;
    }

    if (_upiController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter UPI ID'),
          backgroundColor: DesignSystem.error,
        ),
      );
      return;
    }

    setState(() => _isProcessing = true);

    // Show processing
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => const AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text('Processing UPI Payment...'),
          ],
        ),
      ),
    );

    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;
    Navigator.of(context).pop();
    _showPaymentSuccessDialog();
  }

  void _showQRCodeDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Scan to Pay'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppTheme.borderColor),
              ),
              child: CustomPaint(
                size: const Size(200, 200),
                painter: QRCustomPainter(
                  data:
                      'upi://pay?pa=$_merchantUpiId&pn=FlipKart&am=${widget.amount.toStringAsFixed(2)}',
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Amount: ₹${widget.amount.toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Scan with any UPI app',
              style: TextStyle(color: AppTheme.textSecondary),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildUpiAppIcon('GPay', Icons.circle, Colors.blue),
                _buildUpiAppIcon('PhonePe', Icons.phone_android, Colors.purple),
                _buildUpiAppIcon(
                  'Paytm',
                  Icons.account_balance_wallet,
                  Colors.orange,
                ),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              _showPaymentSuccessDialog();
            },
            child: const Text('I\'ve Paid'),
          ),
        ],
      ),
    );
  }

  Widget _buildUpiAppIcon(String name, IconData icon, Color color) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        const SizedBox(height: 4),
        Text(name, style: const TextStyle(fontSize: 10)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final isDesktop = MediaQuery.sizeOf(context).width > 768;

    if (!auth.isLoggedIn) {
      return Scaffold(
        appBar: AppBar(title: const Text('Payment')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.lock_outline,
                size: 64,
                color: AppTheme.textSecondary,
              ),
              const SizedBox(height: 16),
              const Text('Please login to complete payment'),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => context.push('/login?redirect=/checkout'),
                child: const Text('Login'),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: DesignSystem.background,
      appBar: AppBar(
        title: const Text('Payment'),
        backgroundColor: DesignSystem.primary,
        foregroundColor: DesignSystem.white,
      ),
      body: isDesktop ? _buildDesktopLayout() : _buildMobileLayout(),
    );
  }

  Widget _buildMobileLayout() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(DesignSystem.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildOrderSummaryCard(),
          const SizedBox(height: DesignSystem.spacing24),
          _buildPaymentMethodsSection(),
          const SizedBox(height: DesignSystem.spacing24),
          _buildUpiIdSection(),
          const SizedBox(height: DesignSystem.spacing32),
          _buildPayButton(),
        ],
      ),
    );
  }

  Widget _buildDesktopLayout() {
    return Center(
      child: Container(
        constraints: const BoxConstraints(maxWidth: 600),
        padding: const EdgeInsets.all(DesignSystem.spacing24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildOrderSummaryCard(),
            const SizedBox(height: DesignSystem.spacing24),
            _buildPaymentMethodsSection(),
            const SizedBox(height: DesignSystem.spacing24),
            _buildUpiIdSection(),
            const SizedBox(height: DesignSystem.spacing32),
            _buildPayButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderSummaryCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(DesignSystem.spacing16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.receipt_long, color: DesignSystem.primary),
                SizedBox(width: 8),
                Text(
                  'Order Summary',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: DesignSystem.fontSize16,
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Amount to Pay'),
                Text(
                  '₹${widget.amount.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: DesignSystem.fontSize20,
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

  Widget _buildPaymentMethodsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Payment Method',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: DesignSystem.fontSize16,
          ),
        ),
        const SizedBox(height: DesignSystem.spacing12),

        // UPI Apps
        _buildPaymentOption(
          value: 'phonepe',
          title: 'PhonePe',
          subtitle: 'Pay instantly using PhonePe',
          icon: Icons.phone_android,
          color: Colors.purple,
          onTap: () => _processPayment('PhonePe'),
        ),
        _buildPaymentOption(
          value: 'paytm',
          title: 'Paytm',
          subtitle: 'Fast & secure payments',
          icon: Icons.account_balance_wallet,
          color: Colors.orange,
          onTap: () => _processPayment('Paytm'),
        ),
        _buildPaymentOption(
          value: 'gpay',
          title: 'Google Pay',
          subtitle: 'Pay with Google Pay',
          icon: Icons.circle,
          color: Colors.blue,
          onTap: () => _processPayment('Google Pay'),
        ),

        const SizedBox(height: DesignSystem.spacing12),

        // UPI Option
        _buildPaymentOption(
          value: 'upi',
          title: 'Other UPI Apps',
          subtitle: 'Pay using any UPI app',
          icon: Icons.payment,
          color: DesignSystem.primary,
          onTap: () {},
        ),

        const SizedBox(height: DesignSystem.spacing12),

        // QR Code
        _buildPaymentOption(
          value: 'qr',
          title: 'Scan QR Code',
          subtitle: 'Scan & pay with any UPI app',
          icon: Icons.qr_code,
          color: DesignSystem.success,
          onTap: () {},
        ),
      ],
    );
  }

  Widget _buildPaymentOption({
    required String value,
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    final isSelected = _selectedPaymentMethod == value;

    return Card(
      color: isSelected ? DesignSystem.primarySurface : null,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DesignSystem.radiusMedium),
        side: BorderSide(
          color: isSelected ? DesignSystem.primary : AppTheme.borderColor,
          width: isSelected ? 2 : 1,
        ),
      ),
      child: InkWell(
        onTap: () {
          setState(() => _selectedPaymentMethod = value);
          if (value == 'phonepe' || value == 'paytm' || value == 'gpay') {
            _processPayment(title);
          } else if (value == 'qr') {
            _showQRCodeDialog();
          }
        },
        borderRadius: BorderRadius.circular(DesignSystem.radiusMedium),
        child: Padding(
          padding: const EdgeInsets.all(DesignSystem.spacing16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: DesignSystem.fontSize15,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: DesignSystem.fontSize12,
                      ),
                    ),
                  ],
                ),
              ),
              Radio<String>(
                value: value,
                groupValue: _selectedPaymentMethod,
                onChanged: (v) => setState(() => _selectedPaymentMethod = v!),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUpiIdSection() {
    if (_selectedPaymentMethod != 'upi') return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Enter UPI ID',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: DesignSystem.fontSize16,
          ),
        ),
        const SizedBox(height: DesignSystem.spacing8),
        TextField(
          controller: _upiController,
          decoration: InputDecoration(
            hintText: 'yourname@upi',
            prefixIcon: const Icon(Icons.account_balance),
            suffixText: '@upi',
            filled: true,
            fillColor: DesignSystem.surface,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(DesignSystem.radiusMedium),
            ),
          ),
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: 8),
        const Text(
          'Example: john@okhdfcbank',
          style: TextStyle(
            color: AppTheme.textSecondary,
            fontSize: DesignSystem.fontSize12,
          ),
        ),
      ],
    );
  }

  Widget _buildPayButton() {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: _isProcessing ? null : _payWithUpi,
        style: ElevatedButton.styleFrom(
          backgroundColor: DesignSystem.primary,
          foregroundColor: DesignSystem.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(DesignSystem.radiusMedium),
          ),
        ),
        child: _isProcessing
            ? const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : Text(
                'Pay ₹${widget.amount.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontSize: DesignSystem.fontSize16,
                  fontWeight: FontWeight.w600,
                ),
              ),
      ),
    );
  }
}

/// Custom QR Code Painter for basic QR visualization
class QRCustomPainter extends CustomPainter {
  final String data;

  QRCustomPainter({required this.data});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.fill;

    final cellSize = size.width / 21;

    // Generate a pseudo-random pattern based on data
    final random = Random(data.hashCode);

    // Draw QR-like pattern (simplified)
    // Position detection patterns (corners)
    _drawPositionPattern(canvas, paint, 0, 0, cellSize * 7);
    _drawPositionPattern(
      canvas,
      paint,
      size.width - cellSize * 7,
      0,
      cellSize * 7,
    );
    _drawPositionPattern(
      canvas,
      paint,
      0,
      size.height - cellSize * 7,
      cellSize * 7,
    );

    // Draw data modules (random pattern for demo)
    for (int row = 0; row < 21; row++) {
      for (int col = 0; col < 21; col++) {
        // Skip position patterns
        if (_isPositionPattern(row, col)) continue;

        if (random.nextBool()) {
          canvas.drawRect(
            Rect.fromLTWH(
              col * cellSize,
              row * cellSize,
              cellSize * 0.8,
              cellSize * 0.8,
            ),
            paint,
          );
        }
      }
    }
  }

  void _drawPositionPattern(
    Canvas canvas,
    Paint paint,
    double x,
    double y,
    double size,
  ) {
    // Outer square
    canvas.drawRect(Rect.fromLTWH(x, y, size, size), paint);
    // Inner white
    final innerPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    canvas.drawRect(
      Rect.fromLTWH(x + size * 0.15, y + size * 0.15, size * 0.7, size * 0.7),
      innerPaint,
    );
    // Center square
    canvas.drawRect(
      Rect.fromLTWH(x + size * 0.3, y + size * 0.3, size * 0.4, size * 0.4),
      paint,
    );
  }

  bool _isPositionPattern(int row, int col) {
    // Top-left
    if (row < 8 && col < 8) return true;
    // Top-right
    if (row < 8 && col > 12) return true;
    // Bottom-left
    if (row > 12 && col < 8) return true;
    return false;
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
