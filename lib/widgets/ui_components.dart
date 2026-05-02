import 'package:flutter/material.dart';
import '../../config/theme/app_theme.dart';
import '../../config/theme/design_system.dart';

/// Reusable UI Components Library
/// Professional e-commerce UI components

// ==================== BUTTONS ====================

/// Primary Button - Main call-to-action
class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isFullWidth;
  final IconData? leadingIcon;
  final IconData? trailingIcon;
  final Size minimumSize;

  const PrimaryButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.isFullWidth = true,
    this.leadingIcon,
    this.trailingIcon,
    this.minimumSize = const Size(88, 48),
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: isFullWidth ? double.infinity : null,
      height: 48,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          minimumSize: minimumSize,
          padding: leadingIcon != null || trailingIcon != null
              ? const EdgeInsets.symmetric(horizontal: 16, vertical: 12)
              : null,
        ),
        child: isLoading
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: DesignSystem.white,
                ),
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (leadingIcon != null) ...[
                    Icon(leadingIcon, size: 20),
                    const SizedBox(width: 8),
                  ],
                  Text(
                    text,
                    style: const TextStyle(
                      fontWeight: DesignSystem.fontWeightMedium,
                      fontSize: DesignSystem.fontSize15,
                    ),
                  ),
                  if (trailingIcon != null) ...[
                    const SizedBox(width: 8),
                    Icon(trailingIcon, size: 20),
                  ],
                ],
              ),
      ),
    );
  }
}

/// Secondary Button - Alternative action
class SecondaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isFullWidth;
  final IconData? icon;

  const SecondaryButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isFullWidth = true,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: isFullWidth ? double.infinity : null,
      height: 48,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          padding: icon != null
              ? const EdgeInsets.symmetric(horizontal: 16, vertical: 12)
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 20),
              const SizedBox(width: 8),
            ],
            Text(
              text,
              style: const TextStyle(
                fontWeight: DesignSystem.fontWeightMedium,
                fontSize: DesignSystem.fontSize15,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Text Link Button - For tertiary actions
class TextLinkButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final Color? color;

  const TextLinkButton({
    super.key,
    required this.text,
    this.onPressed,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(
          horizontal: DesignSystem.spacing8,
          vertical: DesignSystem.spacing4,
        ),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color ?? DesignSystem.textLink,
          fontWeight: DesignSystem.fontWeightMedium,
          fontSize: DesignSystem.fontSize14,
        ),
      ),
    );
  }
}

/// Icon Button with badge
class BadgeIconButton extends StatelessWidget {
  final int badgeCount;
  final VoidCallback onPressed;
  final IconData icon;
  final Color? badgeColor;
  final Color iconColor;

  const BadgeIconButton({
    super.key,
    required this.badgeCount,
    required this.onPressed,
    required this.icon,
    this.badgeColor,
    this.iconColor = DesignSystem.white,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        IconButton(
          onPressed: onPressed,
          icon: Icon(icon, color: iconColor),
        ),
        if (badgeCount > 0)
          Positioned(
            right: 0,
            top: 4,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: badgeColor ?? DesignSystem.error,
                borderRadius: BorderRadius.circular(DesignSystem.radiusFull),
              ),
              constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
              child: Text(
                badgeCount > 99 ? '99+' : badgeCount.toString(),
                style: const TextStyle(
                  color: DesignSystem.white,
                  fontSize: 10,
                  fontWeight: DesignSystem.fontWeightBold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
      ],
    );
  }
}

// ==================== INPUT FIELDS ====================

/// Styled Text Field
class AppTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String? hint;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final VoidCallback? suffixIconOnTap;
  final bool obscureText;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final int? maxLines;
  final int? maxLength;
  final bool readOnly;
  final VoidCallback? onTap;

  const AppTextField({
    super.key,
    required this.controller,
    required this.label,
    this.hint,
    this.prefixIcon,
    this.suffixIcon,
    this.suffixIconOnTap,
    this.obscureText = false,
    this.keyboardType,
    this.validator,
    this.maxLines = 1,
    this.maxLength,
    this.readOnly = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      validator: validator,
      maxLines: maxLines,
      maxLength: maxLength,
      readOnly: readOnly,
      onTap: onTap,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: prefixIcon != null ? Icon(prefixIcon) : null,
        suffixIcon: suffixIcon != null
            ? IconButton(icon: Icon(suffixIcon), onPressed: suffixIconOnTap)
            : null,
      ),
    );
  }
}

// ==================== CARDS ====================

/// Section Card - Container with title
class SectionCard extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget? action;
  final List<Widget> children;
  final bool showDivider;

  const SectionCard({
    super.key,
    required this.title,
    this.subtitle,
    this.action,
    required this.children,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(DesignSystem.spacing16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(
                              fontWeight: DesignSystem.fontWeightSemibold,
                            ),
                      ),
                      if (subtitle != null)
                        Text(
                          subtitle!,
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: AppTheme.textSecondary),
                        ),
                    ],
                  ),
                ),
                if (action != null) action!,
              ],
            ),
            if (showDivider)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: DesignSystem.spacing16),
                child: Divider(height: 1),
              ),
            ...children,
          ],
        ),
      ),
    );
  }
}

/// Stat Card - For dashboards
class StatCard extends StatelessWidget {
  final String value;
  final String label;
  final IconData icon;
  final Color iconColor;
  final VoidCallback? onTap;

  const StatCard({
    super.key,
    required this.value,
    required this.label,
    required this.icon,
    required this.iconColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(DesignSystem.radiusLarge),
        child: Padding(
          padding: const EdgeInsets.all(DesignSystem.spacing16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(icon, size: 28, color: iconColor),
                  Icon(
                    Icons.chevron_right,
                    size: 20,
                    color: AppTheme.textSecondary,
                  ),
                ],
              ),
              const SizedBox(height: DesignSystem.spacing12),
              Text(
                value,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: DesignSystem.fontWeightBold,
                ),
              ),
              Text(
                label,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: AppTheme.textSecondary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==================== EMPTY STATES ====================

/// Empty State Widget
class EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? message;
  final String? actionText;
  final VoidCallback? onAction;
  final double iconSize;
  final Color? iconColor;

  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    this.message,
    this.actionText,
    this.onAction,
    this.iconSize = 64,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(DesignSystem.spacing32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: iconSize,
              color: iconColor ?? AppTheme.textSecondary,
            ),
            const SizedBox(height: DesignSystem.spacing16),
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: DesignSystem.fontWeightMedium,
              ),
              textAlign: TextAlign.center,
            ),
            if (message != null) ...[
              const SizedBox(height: DesignSystem.spacing8),
              Text(
                message!,
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(color: AppTheme.textSecondary),
                textAlign: TextAlign.center,
              ),
            ],
            if (actionText != null && onAction != null) ...[
              const SizedBox(height: DesignSystem.spacing24),
              PrimaryButton(
                text: actionText!,
                onPressed: onAction,
                isFullWidth: false,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ==================== LOADING STATES ====================

/// Loading Overlay
class LoadingOverlay extends StatelessWidget {
  final bool isLoading;
  final Widget child;
  final String? message;

  const LoadingOverlay({
    super.key,
    required this.isLoading,
    required this.child,
    this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        if (isLoading)
          Container(
            color: DesignSystem.backdrop,
            child: Center(
              child: Container(
                padding: const EdgeInsets.all(DesignSystem.spacing24),
                decoration: BoxDecoration(
                  color: DesignSystem.surface,
                  borderRadius: BorderRadius.circular(DesignSystem.radiusLarge),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const CircularProgressIndicator(),
                    if (message != null) ...[
                      const SizedBox(height: DesignSystem.spacing16),
                      Text(
                        message!,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// Skeleton Loading
class SkeletonBox extends StatelessWidget {
  final double width;
  final double height;
  final BorderRadius? borderRadius;

  const SkeletonBox({
    super.key,
    required this.width,
    required this.height,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppTheme.textSecondary.withOpacity(0.2),
        borderRadius:
            borderRadius ?? BorderRadius.circular(DesignSystem.radiusMedium),
      ),
    );
  }
}

/// Skeleton Card for product loading
class SkeletonCard extends StatelessWidget {
  const SkeletonCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(DesignSystem.spacing12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SkeletonBox(
              width: double.infinity,
              height: 140,
              borderRadius: BorderRadius.circular(DesignSystem.radiusMedium),
            ),
            const SizedBox(height: DesignSystem.spacing12),
            SkeletonBox(
              width: double.infinity,
              height: 16,
              borderRadius: BorderRadius.circular(DesignSystem.radiusSmall),
            ),
            const SizedBox(height: DesignSystem.spacing8),
            SkeletonBox(
              width: 100,
              height: 16,
              borderRadius: BorderRadius.circular(DesignSystem.radiusSmall),
            ),
            const SizedBox(height: DesignSystem.spacing8),
            Row(
              children: [
                SkeletonBox(
                  width: 60,
                  height: 20,
                  borderRadius: BorderRadius.circular(DesignSystem.radiusSmall),
                ),
                const SizedBox(width: DesignSystem.spacing8),
                SkeletonBox(
                  width: 40,
                  height: 16,
                  borderRadius: BorderRadius.circular(DesignSystem.radiusSmall),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ==================== SECTION HEADERS ====================

/// Section Header with optional action
class SectionHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String? actionText;
  final VoidCallback? onAction;
  final bool showDivider;

  const SectionHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.actionText,
    this.onAction,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: DesignSystem.fontWeightSemibold,
                    ),
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle!,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppTheme.textSecondary,
                      ),
                    ),
                ],
              ),
            ),
            if (actionText != null && onAction != null)
              TextLinkButton(text: actionText!, onPressed: onAction),
          ],
        ),
        if (showDivider)
          const Padding(
            padding: EdgeInsets.only(top: DesignSystem.spacing16),
            child: Divider(height: 1),
          ),
      ],
    );
  }
}

// ==================== INFO BANNERS ====================

/// Info Banner
class InfoBanner extends StatelessWidget {
  final String message;
  final InfoBannerType type;
  final VoidCallback? onDismiss;

  const InfoBanner({
    super.key,
    required this.message,
    this.type = InfoBannerType.info,
    this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    final (icon, backgroundColor, iconColor) = switch (type) {
      InfoBannerType.success => (
        Icons.check_circle_outline,
        DesignSystem.successLight,
        DesignSystem.success,
      ),
      InfoBannerType.error => (
        Icons.error_outline,
        DesignSystem.errorLight,
        DesignSystem.error,
      ),
      InfoBannerType.warning => (
        Icons.warning_amber_outlined,
        DesignSystem.warningLight,
        DesignSystem.warning,
      ),
      InfoBannerType.info => (
        Icons.info_outline,
        DesignSystem.infoLight,
        DesignSystem.info,
      ),
    };

    return Container(
      padding: const EdgeInsets.all(DesignSystem.spacing12),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(DesignSystem.radiusMedium),
      ),
      child: Row(
        children: [
          Icon(icon, color: iconColor, size: 20),
          const SizedBox(width: DesignSystem.spacing12),
          Expanded(
            child: Text(
              message,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: iconColor),
            ),
          ),
          if (onDismiss != null)
            IconButton(
              onPressed: onDismiss,
              icon: const Icon(Icons.close, size: 18),
              color: iconColor,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
        ],
      ),
    );
  }
}

enum InfoBannerType { success, error, warning, info }

// ==================== AVATAR ====================

/// User Avatar
class UserAvatar extends StatelessWidget {
  final String? name;
  final String? imageUrl;
  final double size;
  final VoidCallback? onTap;

  const UserAvatar({
    super.key,
    this.name,
    this.imageUrl,
    this.size = 40,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(size),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: DesignSystem.primarySurface,
          borderRadius: BorderRadius.circular(size),
        ),
        child: imageUrl != null
            ? ClipRRect(
                borderRadius: BorderRadius.circular(size),
                child: Image.network(
                  imageUrl!,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => _buildInitial(),
                ),
              )
            : _buildInitial(),
      ),
    );
  }

  Widget _buildInitial() {
    final initial = name != null && name!.isNotEmpty
        ? name![0].toUpperCase()
        : '?';
    return Center(
      child: Text(
        initial,
        style: TextStyle(
          color: DesignSystem.primary,
          fontSize: size * 0.4,
          fontWeight: DesignSystem.fontWeightMedium,
        ),
      ),
    );
  }
}
