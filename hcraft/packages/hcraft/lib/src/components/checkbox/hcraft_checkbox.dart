import 'package:flutter/widgets.dart';

import '../../theme/hcraft_theme.dart';
import '../../utils/animated_builder.dart';

/// Checkbox state.
enum HCraftCheckboxState {
  unchecked,
  checked,
  indeterminate,
}

/// A sleek checkbox with smooth animation, label support, and indeterminate state.
class HCraftCheckbox extends StatefulWidget {
  final HCraftCheckboxState value;
  final ValueChanged<HCraftCheckboxState>? onChanged;
  final String? label;
  final String? description;
  final bool disabled;

  const HCraftCheckbox({
    super.key,
    this.value = HCraftCheckboxState.unchecked,
    this.onChanged,
    this.label,
    this.description,
    this.disabled = false,
  });

  @override
  State<HCraftCheckbox> createState() => _HCraftCheckboxState();
}

class _HCraftCheckboxState extends State<HCraftCheckbox>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  bool _hovering = false;

  bool get _enabled => !widget.disabled && widget.onChanged != null;
  bool get _active => widget.value != HCraftCheckboxState.unchecked;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
      value: _active ? 1.0 : 0.0,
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
      if (_active) {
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
    final next = widget.value == HCraftCheckboxState.checked
        ? HCraftCheckboxState.unchecked
        : HCraftCheckboxState.checked;
    widget.onChanged!(next);
  }

  @override
  Widget build(BuildContext context) {
    final theme = HCraftTheme.of(context);
    final colors = theme.colorScheme;
    final opacity = _enabled ? 1.0 : 0.5;

    final box = HCraftAnimatedBuilder(
      animation: _animation,
      builder: (context, _) {
        final active = _animation.value > 0.5;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          width: 18,
          height: 18,
          decoration: BoxDecoration(
            color: active ? colors.primary : colors.background,
            borderRadius: BorderRadius.circular(4),
            border: Border.all(
              color: active
                  ? colors.primary
                  : _hovering && _enabled
                      ? colors.primary.withValues(alpha: 0.5)
                      : colors.border,
              width: 1.5,
            ),
            boxShadow: _hovering && _enabled
                ? [
                    BoxShadow(
                      color: colors.primary.withValues(alpha: 0.1),
                      blurRadius: 0,
                      spreadRadius: 2,
                    ),
                  ]
                : null,
          ),
          child: CustomPaint(
            painter: _CheckPainter(
              progress: _animation.value,
              color: const Color(0xFFFFFFFF),
              isIndeterminate:
                  widget.value == HCraftCheckboxState.indeterminate,
            ),
          ),
        );
      },
    );

    Widget result = MouseRegion(
      cursor:
          _enabled ? SystemMouseCursors.click : SystemMouseCursors.forbidden,
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: GestureDetector(
        onTap: _toggle,
        behavior: HitTestBehavior.opaque,
        child: AnimatedOpacity(
          opacity: opacity,
          duration: const Duration(milliseconds: 150),
          child: widget.label != null || widget.description != null
              ? Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 1),
                      child: box,
                    ),
                    const SizedBox(width: 10),
                    Flexible(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (widget.label != null)
                            Text(
                              widget.label!,
                              style: TextStyle(
                                color: colors.text,
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                fontFamily: theme.fontFamily,
                                letterSpacing: -0.1,
                                height: 1.3,
                              ),
                            ),
                          if (widget.description != null) ...[
                            const SizedBox(height: 2),
                            Text(
                              widget.description!,
                              style: TextStyle(
                                color: colors.textMuted,
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                fontFamily: theme.fontFamily,
                                height: 1.35,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                )
              : box,
        ),
      ),
    );

    return result;
  }
}

/// Draws animated checkmark or indeterminate dash.
class _CheckPainter extends CustomPainter {
  final double progress;
  final Color color;
  final bool isIndeterminate;

  _CheckPainter({
    required this.progress,
    required this.color,
    required this.isIndeterminate,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (progress < 0.01) return;

    final paint = Paint()
      ..color = color.withValues(alpha: progress)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final cx = size.width / 2;
    final cy = size.height / 2;

    if (isIndeterminate) {
      // Horizontal dash.
      final w = size.width * 0.35 * progress;
      canvas.drawLine(
        Offset(cx - w, cy),
        Offset(cx + w, cy),
        paint,
      );
    } else {
      // Checkmark.
      final path = Path();
      final p1 = Offset(size.width * 0.22, cy);
      final p2 = Offset(size.width * 0.42, size.height * 0.65);
      final p3 = Offset(size.width * 0.78, size.height * 0.3);

      if (progress <= 0.5) {
        // First stroke: p1 -> p2.
        final t = progress * 2;
        path.moveTo(p1.dx, p1.dy);
        path.lineTo(
          p1.dx + (p2.dx - p1.dx) * t,
          p1.dy + (p2.dy - p1.dy) * t,
        );
      } else {
        // Full first stroke + partial second stroke.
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
  }

  @override
  bool shouldRepaint(_CheckPainter old) =>
      progress != old.progress ||
      color != old.color ||
      isIndeterminate != old.isIndeterminate;
}

