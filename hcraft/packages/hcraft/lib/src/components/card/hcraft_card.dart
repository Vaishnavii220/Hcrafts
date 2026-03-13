import 'package:flutter/widgets.dart';

import '../../theme/hcraft_theme.dart';
import '../../theme/hcraft_color_scheme.dart';

/// Card variant styles.
enum HCraftCardVariant {
  /// Clean flat card with subtle border.
  defaultCard,

  /// Prominent border, no shadow.
  bordered,

  /// Floating card with shadow.
  elevated,

  /// Interactive card with hover/press feedback.
  clickable,
}

/// A versatile container with variant styles, optional header/footer, and smooth interactions.
class HCraftCard extends StatefulWidget {
  final HCraftCardVariant variant;
  final Widget? child;
  final Widget? header;
  final Widget? footer;
  final VoidCallback? onTap;
  final EdgeInsets? padding;
  final double? width;
  final double? height;

  const HCraftCard({
    super.key,
    this.variant = HCraftCardVariant.defaultCard,
    this.child,
    this.header,
    this.footer,
    this.onTap,
    this.padding,
    this.width,
    this.height,
  });

  @override
  State<HCraftCard> createState() => _HCraftCardState();
}

class _HCraftCardState extends State<HCraftCard> {
  bool _hovering = false;
  bool _pressing = false;

  bool get _isClickable =>
      widget.variant == HCraftCardVariant.clickable || widget.onTap != null;

  BoxShadow _shadow(HCraftColorScheme colors, {bool hover = false}) {
    if (widget.variant == HCraftCardVariant.bordered) {
      return const BoxShadow(color: Color(0x00000000));
    }
    if (hover && _isClickable) {
      return BoxShadow(
        color: colors.text.withValues(alpha: 0.08),
        blurRadius: 16,
        offset: const Offset(0, 4),
      );
    }
    if (widget.variant == HCraftCardVariant.elevated) {
      return BoxShadow(
        color: colors.text.withValues(alpha: 0.06),
        blurRadius: 12,
        offset: const Offset(0, 3),
      );
    }
    // Default: very subtle shadow.
    return BoxShadow(
      color: colors.text.withValues(alpha: 0.03),
      blurRadius: 6,
      offset: const Offset(0, 1),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = HCraftTheme.of(context);
    final colors = theme.colorScheme;
    final radius = BorderRadius.circular(theme.borderRadius);
    final defaultPadding = EdgeInsets.all(theme.spacing.lg);

    final borderColor = widget.variant == HCraftCardVariant.bordered
        ? colors.border
        : colors.border.withValues(alpha: 0.6);
    final borderWidth =
        widget.variant == HCraftCardVariant.bordered ? 1.5 : 1.0;

    Widget card = AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      curve: Curves.easeOut,
      width: widget.width,
      height: widget.height,
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: radius,
        border: Border.all(color: borderColor, width: borderWidth),
        boxShadow: [_shadow(colors, hover: _hovering)],
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: widget.height != null ? MainAxisSize.max : MainAxisSize.min,
          children: [
            // Header.
            if (widget.header != null)
              Container(
                padding: defaultPadding,
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: colors.border.withValues(alpha: 0.5),
                      width: 1,
                    ),
                  ),
                ),
                child: widget.header,
              ),

            // Body.
            if (widget.child != null)
              Padding(
                padding: widget.padding ?? defaultPadding,
                child: widget.child,
              ),

            // Footer.
            if (widget.footer != null)
              Container(
                padding: defaultPadding,
                decoration: BoxDecoration(
                  color: colors.surface.withValues(alpha: 0.5),
                  border: Border(
                    top: BorderSide(
                      color: colors.border.withValues(alpha: 0.5),
                      width: 1,
                    ),
                  ),
                ),
                child: widget.footer,
              ),
          ],
        ),
      ),
    );

    if (!_isClickable) return card;

    // Wrap with interaction handlers for clickable variant.
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: GestureDetector(
        onTapDown: (_) => setState(() => _pressing = true),
        onTapUp: (_) => setState(() => _pressing = false),
        onTapCancel: () => setState(() => _pressing = false),
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: _pressing ? 0.985 : 1.0,
          duration: const Duration(milliseconds: 100),
          curve: Curves.easeInOut,
          child: card,
        ),
      ),
    );
  }
}
