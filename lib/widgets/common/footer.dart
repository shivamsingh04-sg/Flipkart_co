import 'package:flutter/material.dart';

/// Reusable Footer - Professional Flipkart-inspired layout.
/// Optimized for mobile and desktop with elegant design.
class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.sizeOf(context).width < 768;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Main Footer Content
        Container(
          width: double.infinity,
          color: const Color(0xFF263238),
          padding: EdgeInsets.symmetric(
            vertical: isMobile ? 24 : 32,
            horizontal: isMobile ? 16 : 32,
          ),
          child: isMobile ? _buildMobileFooter() : _buildDesktopFooter(),
        ),

        // Bottom Footer Bar
        Container(
          width: double.infinity,
          color: const Color(0xFF1A1A1A),
          padding: EdgeInsets.symmetric(
            vertical: isMobile ? 16 : 20,
            horizontal: isMobile ? 16 : 32,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Divider
              Container(height: 1, color: Colors.grey[700]),
              const SizedBox(height: 16),

              // Bottom content - Contact info and copyright
              if (isMobile) ...[
                _buildBottomInfoMobile(),
              ] else ...[
                _buildBottomInfoDesktop(),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMobileFooter() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildFooterSection(
          title: 'ABOUT',
          items: ['Contact Us', 'About Us', 'Careers', 'Press'],
          isMobile: true,
        ),
        const SizedBox(height: 20),
        _Divider(),
        const SizedBox(height: 20),

        _buildFooterSection(
          title: 'HELP',
          items: ['FAQs', 'Payment', 'Shipping', 'Returns'],
          isMobile: true,
        ),
        const SizedBox(height: 20),
        _Divider(),
        const SizedBox(height: 20),

        _buildFooterSection(
          title: 'POLICY',
          items: ['Terms', 'Privacy', 'Security', 'Disclaimer'],
          isMobile: true,
        ),
        const SizedBox(height: 20),
        _Divider(),
        const SizedBox(height: 20),

        _buildFooterSection(
          title: 'SOCIAL',
          items: ['Facebook', 'Twitter', 'YouTube', 'Instagram'],
          isMobile: true,
        ),
      ],
    );
  }

  Widget _buildDesktopFooter() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Expanded(
          child: _buildFooterSection(
            title: 'ABOUT',
            items: ['Contact Us', 'About Us', 'Careers', 'Press'],
            isMobile: false,
          ),
        ),
        Expanded(
          child: _buildFooterSection(
            title: 'HELP',
            items: ['FAQs', 'Payment', 'Shipping', 'Returns'],
            isMobile: false,
          ),
        ),
        Expanded(
          child: _buildFooterSection(
            title: 'POLICY',
            items: ['Terms', 'Privacy', 'Security', 'Disclaimer'],
            isMobile: false,
          ),
        ),
        Expanded(
          child: _buildFooterSection(
            title: 'SOCIAL',
            items: ['Facebook', 'Twitter', 'YouTube', 'Instagram'],
            isMobile: false,
          ),
        ),
      ],
    );
  }

  Widget _buildFooterSection({
    required String title,
    required List<String> items,
    required bool isMobile,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.8,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 14),
        ...items.map(
          (item) => Padding(
            padding: EdgeInsets.only(bottom: isMobile ? 10 : 8),
            child: InkWell(
              onTap: () {},
              borderRadius: BorderRadius.circular(4),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 0),
                child: Text(
                  item,
                  style: TextStyle(
                    color: Colors.grey[400],
                    fontSize: isMobile ? 14 : 13,
                    height: 1.5,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomInfoMobile() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '© 2024 FlipKart. All rights reserved.',
          style: TextStyle(color: Colors.grey[500], fontSize: 12, height: 1.5),
        ),
        const SizedBox(height: 10),
        Text(
          'Follow us on social media for exclusive deals and updates.',
          style: TextStyle(color: Colors.grey[500], fontSize: 11, height: 1.5),
        ),
      ],
    );
  }

  Widget _buildBottomInfoDesktop() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          '© 2024 FlipKart. All rights reserved.',
          style: TextStyle(color: Colors.grey[500], fontSize: 13, height: 1.5),
        ),
        Text(
          'Follow us on social media for exclusive deals and updates.',
          style: TextStyle(color: Colors.grey[500], fontSize: 13, height: 1.5),
        ),
      ],
    );
  }
}

class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(height: 1, color: Colors.grey[700]);
  }
}
