import 'package:flutter/material.dart';
import 'design_system.dart';

/// App Theme - Professional E-commerce UI Theme
/// Using Material 3 design with custom design system
class AppTheme {
  // Expose design system colors for convenience (backward compatibility)
  static const Color primaryColor = DesignSystem.primary;
  static const Color primaryDark = DesignSystem.primaryDark;
  static const Color primaryLight = DesignSystem.primaryLight;
  static const Color secondaryColor = DesignSystem.secondary;
  static const Color secondaryDark = DesignSystem.secondaryDark;
  static const Color backgroundColor = DesignSystem.background;
  static const Color surfaceColor = DesignSystem.surface;
  static const Color textPrimary = DesignSystem.textPrimary;
  static const Color textSecondary = DesignSystem.textSecondary;
  static const Color successColor = DesignSystem.success;
  static const Color errorColor = DesignSystem.error;
  static const Color warningColor = DesignSystem.warning;
  static const Color infoColor = DesignSystem.info;
  static const Color borderColor = DesignSystem.border;

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,

      // Color scheme
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        primary: primaryColor,
        onPrimary: DesignSystem.white,
        primaryContainer: DesignSystem.primarySurface,
        onPrimaryContainer: DesignSystem.primaryDark,
        secondary: secondaryColor,
        onSecondary: DesignSystem.textPrimary,
        secondaryContainer: DesignSystem.secondarySurface,
        onSecondaryContainer: DesignSystem.secondaryDark,
        tertiary: DesignSystem.success,
        onTertiary: DesignSystem.white,
        tertiaryContainer: DesignSystem.successLight,
        onTertiaryContainer: DesignSystem.successDark,
        error: errorColor,
        onError: DesignSystem.white,
        errorContainer: DesignSystem.errorLight,
        onErrorContainer: errorColor,
        surface: surfaceColor,
        onSurface: textPrimary,
        surfaceVariant: DesignSystem.surfaceVariant,
        onSurfaceVariant: textSecondary,
        outline: borderColor,
        outlineVariant: DesignSystem.border,
        background: backgroundColor,
        onBackground: textPrimary,
        brightness: Brightness.light,
      ),

      // Scaffold background
      scaffoldBackgroundColor: backgroundColor,

      // AppBar theme
      appBarTheme: const AppBarTheme(
        backgroundColor: primaryColor,
        foregroundColor: DesignSystem.white,
        elevation: 0,
        centerTitle: false,
        titleSpacing: 0,
        toolbarHeight: 56,
        iconTheme: IconThemeData(color: DesignSystem.white, size: 24),
        actionsIconTheme: IconThemeData(color: DesignSystem.white, size: 24),
      ),

      // Elevated button theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: DesignSystem.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(
            horizontal: DesignSystem.spacing24,
            vertical: DesignSystem.spacing12,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(DesignSystem.radiusMedium),
          ),
          textStyle: const TextStyle(
            fontWeight: DesignSystem.fontWeightMedium,
            fontSize: DesignSystem.fontSize15,
          ),
        ),
      ),

      // Outlined button theme
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primaryColor,
          side: const BorderSide(color: borderColor),
          padding: const EdgeInsets.symmetric(
            horizontal: DesignSystem.spacing24,
            vertical: DesignSystem.spacing12,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(DesignSystem.radiusMedium),
          ),
          textStyle: const TextStyle(
            fontWeight: DesignSystem.fontWeightMedium,
            fontSize: DesignSystem.fontSize15,
          ),
        ),
      ),

      // Text button theme
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primaryColor,
          padding: const EdgeInsets.symmetric(
            horizontal: DesignSystem.spacing12,
            vertical: DesignSystem.spacing8,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(DesignSystem.radiusMedium),
          ),
          textStyle: const TextStyle(
            fontWeight: DesignSystem.fontWeightMedium,
            fontSize: DesignSystem.fontSize14,
          ),
        ),
      ),

      // Input decoration theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: DesignSystem.surface,
        hintStyle: TextStyle(
          color: DesignSystem.textTertiary,
          fontSize: DesignSystem.fontSize14,
        ),
        labelStyle: TextStyle(
          color: DesignSystem.textSecondary,
          fontSize: DesignSystem.fontSize14,
        ),
        errorStyle: const TextStyle(
          color: errorColor,
          fontSize: DesignSystem.fontSize12,
        ),
        prefixIconColor: DesignSystem.textSecondary,
        suffixIconColor: DesignSystem.textSecondary,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DesignSystem.radiusMedium),
          borderSide: const BorderSide(color: borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DesignSystem.radiusMedium),
          borderSide: const BorderSide(color: borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DesignSystem.radiusMedium),
          borderSide: const BorderSide(
            color: DesignSystem.borderFocus,
            width: 2,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DesignSystem.radiusMedium),
          borderSide: const BorderSide(color: errorColor),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DesignSystem.radiusMedium),
          borderSide: const BorderSide(color: errorColor, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: DesignSystem.spacing16,
          vertical: DesignSystem.spacing12,
        ),
      ),

      // Card theme
      cardTheme: CardThemeData(
        color: DesignSystem.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DesignSystem.radiusLarge),
          side: const BorderSide(color: DesignSystem.border),
        ),
      ),

      // Chip theme
      chipTheme: ChipThemeData(
        backgroundColor: DesignSystem.surface,
        selectedColor: primaryColor,
        labelStyle: TextStyle(
          color: textPrimary,
          fontSize: DesignSystem.fontSize13,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DesignSystem.radiusFull),
        ),
      ),

      // Scaffold background
      drawerTheme: const DrawerThemeData(
        backgroundColor: DesignSystem.surface,
        width: 280,
      ),

      // List tile theme
      listTileTheme: const ListTileThemeData(
        contentPadding: EdgeInsets.symmetric(
          horizontal: DesignSystem.spacing16,
          vertical: DesignSystem.spacing8,
        ),
        tileColor: DesignSystem.surface,
      ),

      // Dialog theme
      dialogTheme: DialogThemeData(
        backgroundColor: DesignSystem.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DesignSystem.radiusXL),
        ),
        titleTextStyle: TextStyle(
          color: textPrimary,
          fontSize: DesignSystem.fontSize20,
          fontWeight: DesignSystem.fontWeightSemibold,
        ),
        contentTextStyle: TextStyle(
          color: textSecondary,
          fontSize: DesignSystem.fontSize14,
        ),
      ),

      // Bottom sheet theme
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: DesignSystem.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(DesignSystem.radiusXL),
          ),
        ),
      ),

      // Scrollbar theme
      scrollbarTheme: ScrollbarThemeData(
        thickness: MaterialStateProperty.all(6),
        thumbColor: MaterialStateProperty.all(
          DesignSystem.textSecondary.withOpacity(0.5),
        ),
        radius: const Radius.circular(DesignSystem.radiusFull),
      ),

      // Text selection theme
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: primaryColor,
        selectionColor: DesignSystem.primarySurface,
        selectionHandleColor: primaryColor,
      ),

      // Default text theme
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          color: textPrimary,
          fontSize: DesignSystem.fontSize36,
          fontWeight: DesignSystem.fontWeightBold,
        ),
        displayMedium: TextStyle(
          color: textPrimary,
          fontSize: DesignSystem.fontSize32,
          fontWeight: DesignSystem.fontWeightBold,
        ),
        displaySmall: TextStyle(
          color: textPrimary,
          fontSize: DesignSystem.fontSize28,
          fontWeight: DesignSystem.fontWeightBold,
        ),
        headlineLarge: TextStyle(
          color: textPrimary,
          fontSize: DesignSystem.fontSize24,
          fontWeight: DesignSystem.fontWeightBold,
        ),
        headlineMedium: TextStyle(
          color: textPrimary,
          fontSize: DesignSystem.fontSize20,
          fontWeight: DesignSystem.fontWeightSemibold,
        ),
        headlineSmall: TextStyle(
          color: textPrimary,
          fontSize: DesignSystem.fontSize18,
          fontWeight: DesignSystem.fontWeightSemibold,
        ),
        titleLarge: TextStyle(
          color: textPrimary,
          fontSize: DesignSystem.fontSize18,
          fontWeight: DesignSystem.fontWeightMedium,
        ),
        titleMedium: TextStyle(
          color: textPrimary,
          fontSize: DesignSystem.fontSize16,
          fontWeight: DesignSystem.fontWeightMedium,
        ),
        titleSmall: TextStyle(
          color: textPrimary,
          fontSize: DesignSystem.fontSize14,
          fontWeight: DesignSystem.fontWeightMedium,
        ),
        bodyLarge: TextStyle(
          color: textPrimary,
          fontSize: DesignSystem.fontSize16,
          fontWeight: DesignSystem.fontWeightRegular,
        ),
        bodyMedium: TextStyle(
          color: textPrimary,
          fontSize: DesignSystem.fontSize14,
          fontWeight: DesignSystem.fontWeightRegular,
        ),
        bodySmall: TextStyle(
          color: textSecondary,
          fontSize: DesignSystem.fontSize12,
          fontWeight: DesignSystem.fontWeightRegular,
        ),
        labelLarge: TextStyle(
          color: textPrimary,
          fontSize: DesignSystem.fontSize14,
          fontWeight: DesignSystem.fontWeightMedium,
        ),
        labelMedium: TextStyle(
          color: textSecondary,
          fontSize: DesignSystem.fontSize12,
          fontWeight: DesignSystem.fontWeightMedium,
        ),
        labelSmall: TextStyle(
          color: textSecondary,
          fontSize: DesignSystem.fontSize10,
          fontWeight: DesignSystem.fontWeightMedium,
        ),
      ),
    );
  }

  /// Get status bar brightness based on theme
  static Brightness getStatusBarBrightness() {
    return Brightness.dark;
  }
}
