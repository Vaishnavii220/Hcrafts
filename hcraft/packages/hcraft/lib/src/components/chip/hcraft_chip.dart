import 'package:flutter/widgets.dart';

import '../../theme/hcraft_theme.dart';

/// Chip variant styles.
enum HCraftChipVariant {
  /// Static label chip.
  defaultChip,

  /// Shows an X button to remove.
  removable,

  /// Toggleable selection state.
  selectable,

  /// Chip with a leading icon.
  icon,
}

/// Chip size presets.
enum HCraftChipSize {
  sm,
  md,
  lg,
}

/// A compact, interactive tag element with remove, select, and icon support.
class HCraftChip extends StatefulWidget {
  final String label;
  final HCraftChipVariant variant;
  final HCraftChipSize size;
  final bool selected;
  final VoidCallback? onTap;
  final VoidCallback? onRemove;
  final Widget? icon;
  final bool disabled;

  const HCraftChip({
    super.key,
    required this.label,
    this.variant = HCraftChipVariant.defaultChip,
    this.size = HCraftChipSize.md,
    this.selected = false,
    this.onTap,
    this.onRemove,
    this.icon,
    this.disabled = false,
  });

  @override
  State<HCraftChip> createState() => _HCraftChipState();
}

class _HCraftChipState extends State<HCraftChip> {
  bool _hovering = false;
  bool _pressing = false;
  bool _removeHover = false;

  bool get _enabled => !widget.disabled;
  bool get _interactive =>
      _enabled &&
      (widget.onTap != null ||
          widget.variant == HCraftChipVariant.selectable);

  EdgeInsets _padding() {
    switch (widget.size) {
      case HCraftChipSize.sm:
        return const EdgeInsets.symmetric(horizontal: 8, vertical: 3);
      case HCraftChipSize.md:
        return const EdgeInsets.symmetric(horizontal: 10, vertical: 5);
      case HCraftChipSize.lg:
        return const EdgeInsets.symmetric(horizontal: 12, vertical: 6);
    }
  }

  double _fontSize() {
    switch (widget.size) {
      case HCraftChipSize.sm:
        return 11;
      case HCraftChipSize.md:
        return 12;
      case HCraftChipSize.lg:
        return 13;
    }
  }

  double _iconSize() {
    switch (widget.size) {
      case HCraftChipSize.sm:
        return 12;
      case HCraftChipSize.md:
        return 14;
      case HCraftChipSize.lg:
        return 16;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = HCraftTheme.of(context);
    final colors = theme.colorScheme;
    final isSelectable = widget.variant == HCraftChipVariant.selectable;
    final isRemovable = widget.variant == HCraftChipVariant.removable;
    final isSelected = isSelectable && widget.selected;

    final bg = isSelected
        ? colors.primary
        : _hovering && _interactive
            ? colors.surface
            : colors.surface.withValues(alpha: 0.7);

    final fg = isSelected ? const Color(0xFFFFFFFF) : colors.text;

    final borderColor = isSelected
        ? colors.primary
        : _hovering && _interactive
            ? colors.border
            : colors.border.withValues(alpha: 0.6);

    final opacity = _enabled ? 1.0 : 0.5;

    Widget chip = AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      curve: Curves.easeOut,
      padding: _padding(),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(9999),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Leading icon.
          if (widget.icon != null &&
              widget.variant == HCraftChipVariant.icon) ...[
            SizedBox(
              width: _iconSize(),
              height: _iconSize(),
              child: widget.icon,
            ),
            SizedBox(width: _fontSize() * 0.4),
          ],

          // Selectable check.
          if (isSelectable && isSelected) ...[
            SizedBox(
              width: _iconSize(),
              height: _iconSize(),
              child: CustomPaint(
                painter: _ChipCheckPainter(color: fg),
              ),
            ),
            SizedBox(width: _fontSize() * 0.35),
          ],

          // Label.
          Text(
            widget.label,
            style: TextStyle(
              color: fg,
              fontSize: _fontSize(),
              fontWeight: FontWeight.w500,
              fontFamily: theme.fontFamily,
              letterSpacing: -0.1,
              height: 1.2,
            ),
          ),

          // Remove button.
          if (isRemovable && widget.onRemove != null) ...[
            SizedBox(width: _fontSize() * 0.4),
            MouseRegion(
              cursor: SystemMouseCursors.click,
              onEnter: (_) => setState(() => _removeHover = true),
              onExit: (_) => setState(() => _removeHover = false),
              child: GestureDetector(
                onTap: _enabled ? widget.onRemove : null,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 100),
                  padding: const EdgeInsets.all(1),
                  decoration: BoxDecoration(
                    color: _removeHover
                        ? colors.text.withValues(alpha: 0.1)
                        : const Color(0x00000000),
                    shape: BoxShape.circle,
                  ),
                  child: SizedBox(
                    width: _iconSize() - 2,
                    height: _iconSize() - 2,
                    child: CustomPaint(
                      painter: _ChipClosePainter(color: fg),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );

    if (!_interactive && !isRemovable) {
      return AnimatedOpacity(
        opacity: opacity,
        duration: const Duration(milliseconds: 150),
        child: chip,
      );
    }

    return MouseRegion(
      cursor:
          _interactive ? SystemMouseCursors.click : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: GestureDetector(
        onTapDown: (_) => setState(() => _pressing = true),
        onTapUp: (_) => setState(() => _pressing = false),
        onTapCancel: () => setState(() => _pressing = false),
        onTap: _interactive ? widget.onTap : null,
        child: AnimatedOpacity(
          opacity: opacity,
          duration: const Duration(milliseconds: 150),
          child: AnimatedScale(
            scale: _pressing && _interactive ? 0.96 : 1.0,
            duration: const Duration(milliseconds: 100),
            curve: Curves.easeInOut,
            child: chip,
          ),
        ),
      ),
    );
  }
}

/// Draws a small checkmark for selected state.
class _ChipCheckPainter extends CustomPainter {
  final Color color;

  _ChipCheckPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path()
      ..moveTo(size.width * 0.15, size.height * 0.5)
      ..lineTo(size.width * 0.4, size.height * 0.72)
      ..lineTo(size.width * 0.85, size.height * 0.25);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_ChipCheckPainter old) => color != old.color;
}

/// Draws a small X for removable chips.
class _ChipClosePainter extends CustomPainter {
  final Color color;

  _ChipClosePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.3
      ..strokeCap = StrokeCap.round;

    final m = size.width * 0.2;
    canvas.drawLine(
        Offset(m, m), Offset(size.width - m, size.height - m), paint);
    canvas.drawLine(
        Offset(size.width - m, m), Offset(m, size.height - m), paint);
  }

  @override
  bool shouldRepaint(_ChipClosePainter old) => color != old.color;
}
