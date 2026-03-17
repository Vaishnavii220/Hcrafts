//designation badges are not added yet

import 'package:flutter/widgets.dart';

import '../../theme/hcraft_colors.dart';
import '../../theme/hcraft_theme.dart';

/// Badge color presets.
enum HCraftBadgeColor {
  /// Red — critical, error.
  red,

  /// Amber — warning, high priority, pending.
  amber,

  /// Teal — medium priority.
  teal,

  /// Green — success, resolved.
  green,

  /// Grey — low priority, info.
  grey,

  /// Primary indigo — branded, AI.
  primary,

  /// Blue — in progress, active.
  blue,

  /// Purple — under review, special.
  purple,
}

/// Badge visual style.
enum HCraftBadgeStyle {
  /// Filled background, white text.
  solid,

  /// Tinted background, colored border and text.
  outlined,

  /// Light role/designation badge — no border, regular weight.
  designation,
}

/// Badge shape.
enum HCraftBadgeShape {
  /// Rounded corners (6px radius).
  rounded,

  /// Fully rounded pill shape.
  pill,
}

/// A compact label for severity, status, or tags.
///
/// ```dart
/// HCraftBadge(label: 'Critical', color: HCraftBadgeColor.red);
/// HCraftBadge(label: 'In Progress', color: HCraftBadgeColor.blue, badgeStyle: HCraftBadgeStyle.outlined);
/// HCraftBadge(label: 'Admin', badgeStyle: HCraftBadgeStyle.designation);
/// ```
class HCraftBadge extends StatelessWidget {
  final String label;
  final HCraftBadgeColor color;
  final HCraftBadgeStyle badgeStyle;
  final HCraftBadgeShape shape;
  final Widget? leading;

  const HCraftBadge({
    super.key,
    required this.label,
    this.color = HCraftBadgeColor.grey,
    this.badgeStyle = HCraftBadgeStyle.solid,
    this.shape = HCraftBadgeShape.rounded,
    this.leading,
  });

  _BadgeColors _resolveColors() {
    if (badgeStyle == HCraftBadgeStyle.designation) {
      final d = HCraftColors.status.designation;
      return _BadgeColors(
        background: d.light,
        foreground: d.foreground,
        border: HCraftColors.transparent,
      );
    }

    final swatch = _statusForColor(color);

    switch (badgeStyle) {
      case HCraftBadgeStyle.solid:
        return _BadgeColors(
          background: swatch.solid,
          foreground: HCraftColors.white,
          border: HCraftColors.transparent,
        );
      case HCraftBadgeStyle.outlined:
        return _BadgeColors(
          background: swatch.light,
          foreground: swatch.foreground,
          border: swatch.border,
        );
      case HCraftBadgeStyle.designation:
        // Handled above, won't reach here.
        return _BadgeColors(
          background: HCraftColors.transparent,
          foreground: HCraftColors.transparent,
          border: HCraftColors.transparent,
        );
    }
  }

  static dynamic _statusForColor(HCraftBadgeColor color) {
    switch (color) {
      case HCraftBadgeColor.red:
        return HCraftColors.status.red;
      case HCraftBadgeColor.amber:
        return HCraftColors.status.amber;
      case HCraftBadgeColor.teal:
        return HCraftColors.status.teal;
      case HCraftBadgeColor.green:
        return HCraftColors.status.green;
      case HCraftBadgeColor.grey:
        return HCraftColors.status.neutral;
      case HCraftBadgeColor.primary:
        return _primarySwatch;
      case HCraftBadgeColor.blue:
        return HCraftColors.status.blue;
      case HCraftBadgeColor.purple:
        return HCraftColors.status.purple;
    }
  }

  // Primary uses brand color, not a status swatch.
  static final _primarySwatch = _SimpleSwatch(
    solid: HCraftColors.primary[600]!,
    light: HCraftColors.primary[100]!,
    foreground: HCraftColors.primary[600]!,
    border: HCraftColors.primary[500]!,
  );

  @override
  Widget build(BuildContext context) {
    final theme = HCraftTheme.of(context);
    final typo = theme.typography;
    final colors = _resolveColors();
    final radius = shape == HCraftBadgeShape.pill ? 9999.0 : 6.0;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      clipBehavior: Clip.antiAlias,
      decoration: ShapeDecoration(
        color: colors.background,
        shape: RoundedRectangleBorder(
          side: BorderSide(
            width: 1.07,
            color: colors.border,
          ),
          borderRadius: BorderRadius.circular(radius),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (leading != null) ...[
            SizedBox(width: 12, height: 12, child: leading),
            const SizedBox(width: 6),
          ],
          Text(
            label,
            style: (badgeStyle == HCraftBadgeStyle.designation
                    ? typo.caption.regular
                    : typo.caption.medium)
                .copyWith(
              color: colors.foreground,
              height: 1.33,
            ),
          ),
        ],
      ),
    );
  }
}

class _BadgeColors {
  final Color background;
  final Color foreground;
  final Color border;

  const _BadgeColors({
    required this.background,
    required this.foreground,
    required this.border,
  });
}

/// Lightweight swatch for non-status colors (e.g. brand primary).
class _SimpleSwatch {
  final Color solid;
  final Color light;
  final Color foreground;
  final Color border;

  const _SimpleSwatch({
    required this.solid,
    required this.light,
    required this.foreground,
    required this.border,
  });
}
