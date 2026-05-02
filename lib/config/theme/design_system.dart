import 'package:flutter/material.dart';

/// Design System - Professional E-commerce UI
/// Inspired by Flipkart's usability with a unique brand identity
class DesignSystem {
  // ==================== COLORS ====================

  /// Primary Brand Colors
  static const Color primary = Color(0xFF2874F0);
  static const Color primaryDark = Color(0xFF1A5ACD);
  static const Color primaryLight = Color(0xFF4D94FF);
  static const Color primarySurface = Color(0xFFE8F0FE);

  /// Secondary/Accent Colors
  static const Color secondary = Color(0xFFFFB800);
  static const Color secondaryDark = Color(0xFFD49F00);
  static const Color secondaryLight = Color(0xFFFFD54F);
  static const Color secondarySurface = Color(0xFFFFF8E1);

  /// Semantic Colors
  static const Color success = Color(0xFF388E3C);
  static const Color successLight = Color(0xFFE8F5E9);
  static const Color successDark = Color(0xFF2E7D32);

  static const Color error = Color(0xFFD32F2F);
  static const Color errorLight = Color(0xFFFFEBEE);
  static const Color errorDark = Color(0xFFC62828);

  static const Color warning = Color(0xFFF57C00);
  static const Color warningLight = Color(0xFFFFF3E0);
  static const Color warningDark = Color(0xFFE65100);

  static const Color info = Color(0xFF0288D1);
  static const Color infoLight = Color(0xFFE1F5FE);
  static const Color infoDark = Color(0xFF01579B);

  /// Neutral Colors
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color transparent = Colors.transparent;

  // Background colors
  static const Color background = Color(0xFFF5F7FA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF0F2F5);
  static const Color surfaceElevated = Color(0xFFFFFFFF);

  // Text colors
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textTertiary = Color(0xFF9CA3AF);
  static const Color textInverse = Color(0xFFFFFFFF);
  static const Color textLink = Color(0xFF2874F0);

  // Border colors
  static const Color border = Color(0xFFE5E7EB);
  static const Color borderFocus = Color(0xFF2874F0);

  // Overlay colors
  static const Color overlayLight = Color(0xFFFFFFFF);
  static const Color overlayDark = Color(0xFF1F2937);
  static const Color backdrop = Color(0x80000000);

  // Shadow colors
  static const Color colorShadowSmall = Color(0x0A000000);
  static const Color colorShadowMedium = Color(0x15000000);
  static const Color colorShadowLarge = Color(0x25000000);

  // ==================== TYPOGRAPHY ====================

  /// Font family - using system fonts for best performance
  static const String fontFamily = 'Roboto';
  static const String fontFamilyMedium = 'Roboto';
  static const String fontFamilyBold = 'Roboto';

  /// Font sizes - following Material 3 scale
  static const double fontSize10 = 10.0;
  static const double fontSize11 = 11.0;
  static const double fontSize12 = 12.0;
  static const double fontSize13 = 13.0;
  static const double fontSize14 = 14.0;
  static const double fontSize15 = 15.0;
  static const double fontSize16 = 16.0;
  static const double fontSize18 = 18.0;
  static const double fontSize20 = 20.0;
  static const double fontSize22 = 22.0;
  static const double fontSize24 = 24.0;
  static const double fontSize28 = 28.0;
  static const double fontSize32 = 32.0;
  static const double fontSize36 = 36.0;

  /// Font weights
  static const FontWeight fontWeightLight = FontWeight.w300;
  static const FontWeight fontWeightRegular = FontWeight.w400;
  static const FontWeight fontWeightMedium = FontWeight.w500;
  static const FontWeight fontWeightSemibold = FontWeight.w600;
  static const FontWeight fontWeightBold = FontWeight.w700;

  /// Letter spacing
  static const double letterSpacingTight = -0.5;
  static const double letterSpacingNormal = 0.0;
  static const double letterSpacingWide = 0.5;

  /// Line heights
  static const double lineHeightTight = 1.2;
  static const double lineHeightNormal = 1.5;
  static const double lineHeightRelaxed = 1.75;

  // ==================== SPACING ====================

  /// Spacing scale (8pt grid system)
  static const double spacing0 = 0.0;
  static const double spacing2 = 2.0;
  static const double spacing4 = 4.0;
  static const double spacing6 = 6.0;
  static const double spacing8 = 8.0;
  static const double spacing12 = 12.0;
  static const double spacing16 = 16.0;
  static const double spacing20 = 20.0;
  static const double spacing24 = 24.0;
  static const double spacing32 = 32.0;
  static const double spacing40 = 40.0;
  static const double spacing48 = 48.0;
  static const double spacing64 = 64.0;

  // ==================== BORDER RADIUS ====================

  /// Border radius scale
  static const double radiusNone = 0.0;
  static const double radiusSmall = 4.0;
  static const double radiusMedium = 8.0;
  static const double radiusLarge = 12.0;
  static const double radiusXL = 16.0;
  static const double radius2XL = 24.0;
  static const double radiusFull = 9999.0;

  // ==================== ELEVATION / SHADOWS ====================

  /// Shadow configurations
  static const BoxShadow shadowNone = BoxShadow(
    color: transparent,
    blurRadius: 0,
    offset: Offset(0, 0),
  );

  static const BoxShadow shadowSmall = BoxShadow(
    color: colorShadowSmall,
    blurRadius: 2,
    offset: Offset(0, 1),
  );

  static const BoxShadow shadowMedium = BoxShadow(
    color: colorShadowMedium,
    blurRadius: 8,
    offset: Offset(0, 2),
  );

  static const BoxShadow shadowLarge = BoxShadow(
    color: colorShadowLarge,
    blurRadius: 16,
    offset: Offset(0, 4),
  );

  static const BoxShadow shadowCard = BoxShadow(
    color: colorShadowSmall,
    blurRadius: 4,
    offset: Offset(0, 2),
  );

  static const BoxShadow shadowAppBar = BoxShadow(
    color: colorShadowMedium,
    blurRadius: 8,
    offset: Offset(0, 1),
  );

  static const BoxShadow shadowFloating = BoxShadow(
    color: colorShadowLarge,
    blurRadius: 16,
    offset: Offset(0, 8),
  );

  // ==================== RESPONSIVE BREAKPOINTS ====================

  /// Breakpoint values
  static const double breakpointMobile = 480.0;
  static const double breakpointTablet = 768.0;
  static const double breakpointDesktop = 1024.0;
  static const double breakpointWide = 1440.0;

  /// Responsive type based on screen width
  static ResponsiveType getResponsiveType(double width) {
    if (width < breakpointMobile) {
      return ResponsiveType.mobile;
    } else if (width < breakpointTablet) {
      return ResponsiveType.tabletPortrait;
    } else if (width < breakpointDesktop) {
      return ResponsiveType.tabletLandscape;
    } else if (width < breakpointWide) {
      return ResponsiveType.desktop;
    } else {
      return ResponsiveType.wide;
    }
  }

  // ==================== ANIMATION DURATION ====================

  static const Duration animationFast = Duration(milliseconds: 150);
  static const Duration animationNormal = Duration(milliseconds: 300);
  static const Duration animationSlow = Duration(milliseconds: 500);
  static const Duration animationSplash = Duration(milliseconds: 800);

  // ==================== OPACITY ====================

  static const double opacityDisabled = 0.38;
  static const double opacityHover = 0.08;
  static const double opacityFocus = 0.12;
  static const double opacityPressed = 0.12;
  static const double opacityDrag = 0.16;
}

/// Responsive type enum
enum ResponsiveType { mobile, tabletPortrait, tabletLandscape, desktop, wide }

/// Screen size utilities
class ScreenUtils {
  static bool isMobile(BuildContext context) =>
      MediaQuery.sizeOf(context).width < DesignSystem.breakpointTablet;

  static bool isTablet(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= DesignSystem.breakpointTablet &&
      MediaQuery.sizeOf(context).width < DesignSystem.breakpointDesktop;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= DesignSystem.breakpointDesktop;

  static double getGridColumns(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= DesignSystem.breakpointDesktop) return 5;
    if (width >= DesignSystem.breakpointTablet) return 4;
    if (width >= DesignSystem.breakpointMobile) return 3;
    return 2;
  }
}
