import 'package:flutter/widgets.dart';

import '../../theme/hcraft_theme.dart';
import '../../theme/hcraft_color_scheme.dart';

/// Badge variant styles.
enum HCraftBadgeVariant {
  /// Default neutral badge.
  defaultBadge,

  /// Green success indicator.
  success,

  /// Amber warning indicator.
  warning,

  /// Red danger indicator.
  danger,

  /// Bordered outline style.
  outline,
}

/// Badge size presets.
enum HCraftBadgeSize {
  sm,
  md,
  lg,
}

/// A compact, pill-shaped label for status, counts, or tags.
class HCraftBadge extends StatelessWidget {
  final String label;
  final HCraftBadgeVariant variant;
  final HCraftBadgeSize size;
  final Widget? icon;
  final bool dot;

  const HCraftBadge({
    super.key,
    required this.label,
    this.variant = HCraftBadgeVariant.defaultBadge,
    this.size = HCraftBadgeSize.md,
    this.icon,
    this.dot = false,
  });

  EdgeInsets _padding() {
    switch (size) {
      case HCraftBadgeSize.sm:
        return const EdgeInsets.symmetric(horizontal: 6, vertical: 2);
      case HCraftBadgeSize.md:
        return const EdgeInsets.symmetric(horizontal: 8, vertical: 3);
      case HCraftBadgeSize.lg:
        return const EdgeInsets.symmetric(horizontal: 10, vertical: 4);
    }
  }

  double _fontSize() {
    switch (size) {
      case HCraftBadgeSize.sm:
        return 10;
      case HCraftBadgeSize.md:
        return 11;
      case HCraftBadgeSize.lg:
        return 12;
    }
  }

  double _iconSize() {
    switch (size) {
      case HCraftBadgeSize.sm:
        return 10;
      case HCraftBadgeSize.md:
        return 12;
      case HCraftBadgeSize.lg:
        return 14;
    }
  }

  _BadgeStyle _resolveStyle(HCraftColorScheme colors) {
    switch (variant) {
      case HCraftBadgeVariant.defaultBadge:
        return _BadgeStyle(
          background: colors.surface,
          foreground: colors.text,
          border: colors.border,
        );
      case HCraftBadgeVariant.success:
        return const _BadgeStyle(
          background: Color(0xFFECFDF5),
          foreground: Color(0xFF065F46),
          border: Color(0xFFA7F3D0),
        );
      case HCraftBadgeVariant.warning:
        return const _BadgeStyle(
          background: Color(0xFFFFFBEB),
          foreground: Color(0xFF92400E),
          border: Color(0xFFFDE68A),
        );
      case HCraftBadgeVariant.danger:
        return _BadgeStyle(
          background: const Color(0xFFFEF2F2),
          foreground: colors.destructive,
          border: const Color(0xFFFECACA),
        );
      case HCraftBadgeVariant.outline:
        return _BadgeStyle(
          background: const Color(0x00000000),
          foreground: colors.text,
          border: colors.border,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = HCraftTheme.of(context);
    final style = _resolveStyle(theme.colorScheme);
    final isOutline = variant == HCraftBadgeVariant.outline;

    return Container(
      padding: _padding(),
      decoration: BoxDecoration(
        color: style.background,
        borderRadius: BorderRadius.circular(9999),
        border: Border.all(
          color: style.border,
          width: isOutline ? 1.0 : 0.5,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Status dot.
          if (dot) ...[
            Container(
              width: _iconSize() * 0.5,
              height: _iconSize() * 0.5,
              decoration: BoxDecoration(
                color: style.foreground,
                shape: BoxShape.circle,
              ),
            ),
            SizedBox(width: _fontSize() * 0.4),
          ]
          // Leading icon.
          else if (icon != null) ...[
            SizedBox(
              width: _iconSize(),
              height: _iconSize(),
              child: icon,
            ),
            SizedBox(width: _fontSize() * 0.35),
          ],

          Text(
            label,
            style: TextStyle(
              color: style.foreground,
              fontSize: _fontSize(),
              fontWeight: FontWeight.w500,
              fontFamily: theme.fontFamily,
              letterSpacing: 0.1,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}

class _BadgeStyle {
  final Color background;
  final Color foreground;
  final Color border;

  const _BadgeStyle({
    required this.background,
    required this.foreground,
    required this.border,
  });
}
