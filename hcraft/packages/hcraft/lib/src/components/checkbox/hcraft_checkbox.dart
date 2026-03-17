import 'package:flutter/widgets.dart';

import '../../theme/hcraft_colors.dart';
import '../../theme/hcraft_theme.dart';

/// A checkbox with label, matching the HCraft design system.
///
/// ```dart
/// HCraftCheckbox(
///   value: true,
///   label: 'Accept terms',
///   onChanged: (v) => setState(() => _accepted = v),
/// )
/// ```
class HCraftCheckbox extends StatefulWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;
  final String? label;
  final bool disabled;

  const HCraftCheckbox({
    super.key,
    this.value = false,
    this.onChanged,
    this.label,
    this.disabled = false,
  });

  @override
  State<HCraftCheckbox> createState() => _HCraftCheckboxState();
}

class _HCraftCheckboxState extends State<HCraftCheckbox>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  bool get _enabled => !widget.disabled && widget.onChanged != null;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
      value: widget.value ? 1.0 : 0.0,
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );
  }

  @override
  void didUpdateWidget(HCraftCheckbox oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != oldWidget.value) {
      if (widget.value) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    if (!_enabled) return;
    widget.onChanged!(!widget.value);
  }

  @override
  Widget build(BuildContext context) {
    final theme = HCraftTheme.of(context);
    final typo = theme.typography;

    return MouseRegion(
      cursor: _enabled
          ? SystemMouseCursors.click
          : SystemMouseCursors.basic,
      child: GestureDetector(
        onTap: _toggle,
        behavior: HitTestBehavior.opaque,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            // ── Checkbox box ──────────────────────────────────────
            ListenableBuilder(
              listenable: _animation,
              builder: (context, _) {
                final checked = _animation.value > 0.5;
                final Color bgColor;
                final Color borderColor;
                final bool showBorder;

                if (widget.disabled && checked) {
                  bgColor = HCraftColors.surface.disabledActive;
                  borderColor = HCraftColors.border.subtle;
                  showBorder = true;
                } else if (widget.disabled) {
                  bgColor = HCraftColors.surface.disabled;
                  borderColor = HCraftColors.border.subtle;
                  showBorder = true;
                } else if (checked) {
                  bgColor = HCraftColors.primary[600]!;
                  borderColor = HCraftColors.primary[600]!;
                  showBorder = false;
                } else {
                  bgColor = HCraftColors.white;
                  borderColor = HCraftColors.border.subtle;
                  showBorder = true;
                }

                return AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    color: bgColor,
                    borderRadius: BorderRadius.circular(4),
                    border: showBorder
                        ? Border.all(
                            width: 1.07,
                            color: borderColor,
                          )
                        : null,
                    boxShadow: !widget.disabled && !checked
                        ? const [
                            BoxShadow(
                              color: HCraftColors.shadow,
                              blurRadius: 2,
                              offset: Offset(0, 1),
                            ),
                          ]
                        : null,
                  ),
                  child: checked
                      ? CustomPaint(
                          painter: _CheckmarkPainter(
                            progress: _animation.value,
                            color: HCraftColors.white,
                          ),
                        )
                      : null,
                );
              },
            ),

            if (widget.label != null) ...[
              const SizedBox(width: 8),
              Text(
                widget.label!,
                style: typo.small.medium.copyWith(
                  color: HCraftColors.text.primary,
                  height: 1.0,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Draws an animated checkmark.
class _CheckmarkPainter extends CustomPainter {
  final double progress;
  final Color color;

  _CheckmarkPainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    if (progress < 0.01) return;

    final paint = Paint()
      ..color = color.withValues(alpha: progress.clamp(0.0, 1.0))
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final p1 = Offset(size.width * 0.2, size.height * 0.5);
    final p2 = Offset(size.width * 0.4, size.height * 0.7);
    final p3 = Offset(size.width * 0.8, size.height * 0.28);

    final path = Path();
    if (progress <= 0.5) {
      final t = progress * 2;
      path.moveTo(p1.dx, p1.dy);
      path.lineTo(
        p1.dx + (p2.dx - p1.dx) * t,
        p1.dy + (p2.dy - p1.dy) * t,
      );
    } else {
      final t = (progress - 0.5) * 2;
      path.moveTo(p1.dx, p1.dy);
      path.lineTo(p2.dx, p2.dy);
      path.lineTo(
        p2.dx + (p3.dx - p2.dx) * t,
        p2.dy + (p3.dy - p2.dy) * t,
      );
    }
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_CheckmarkPainter old) =>
      progress != old.progress || color != old.color;
}
