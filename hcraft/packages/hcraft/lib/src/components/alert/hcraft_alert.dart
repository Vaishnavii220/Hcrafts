import 'package:flutter/widgets.dart';

import '../../theme/hcraft_theme.dart';

/// Alert variant styles.
enum HCraftAlertVariant {
  /// Blue informational alert.
  info,

  /// Green success alert.
  success,

  /// Amber warning alert.
  warning,

  /// Red error alert.
  error,
}

/// A themed alert banner with icon, title, description, optional action, and dismiss.
class HCraftAlert extends StatefulWidget {
  final String? title;
  final String description;
  final HCraftAlertVariant variant;
  final Widget? action;
  final bool dismissible;
  final VoidCallback? onDismiss;

  const HCraftAlert({
    super.key,
    this.title,
    required this.description,
    this.variant = HCraftAlertVariant.info,
    this.action,
    this.dismissible = false,
    this.onDismiss,
  });

  @override
  State<HCraftAlert> createState() => _HCraftAlertState();
}

class _HCraftAlertState extends State<HCraftAlert>
    with SingleTickerProviderStateMixin {
  bool _dismissed = false;
  bool _dismissHover = false;

  _AlertStyle _resolveStyle() {
    switch (widget.variant) {
      case HCraftAlertVariant.info:
        return const _AlertStyle(
          background: Color(0xFFEFF6FF),
          border: Color(0xFFBFDBFE),
          foreground: Color(0xFF1E40AF),
          iconColor: Color(0xFF3B82F6),
        );
      case HCraftAlertVariant.success:
        return const _AlertStyle(
          background: Color(0xFFECFDF5),
          border: Color(0xFFA7F3D0),
          foreground: Color(0xFF065F46),
          iconColor: Color(0xFF10B981),
        );
      case HCraftAlertVariant.warning:
        return const _AlertStyle(
          background: Color(0xFFFFFBEB),
          border: Color(0xFFFDE68A),
          foreground: Color(0xFF92400E),
          iconColor: Color(0xFFF59E0B),
        );
      case HCraftAlertVariant.error:
        return const _AlertStyle(
          background: Color(0xFFFEF2F2),
          border: Color(0xFFFECACA),
          foreground: Color(0xFF991B1B),
          iconColor: Color(0xFFEF4444),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_dismissed) return const SizedBox.shrink();

    final theme = HCraftTheme.of(context);
    final style = _resolveStyle();
    final radius = BorderRadius.circular(theme.borderRadius);

    return AnimatedOpacity(
      opacity: _dismissed ? 0.0 : 1.0,
      duration: const Duration(milliseconds: 200),
      child: Container(
        padding: EdgeInsets.all(theme.spacing.md),
        decoration: BoxDecoration(
          color: style.background,
          borderRadius: radius,
          border: Border.all(color: style.border, width: 1),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon.
            Padding(
              padding: const EdgeInsets.only(top: 1),
              child: SizedBox(
                width: 18,
                height: 18,
                child: CustomPaint(
                  painter: _AlertIconPainter(
                    variant: widget.variant,
                    color: style.iconColor,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),

            // Content.
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (widget.title != null)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 3),
                      child: Text(
                        widget.title!,
                        style: TextStyle(
                          color: style.foreground,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          fontFamily: theme.fontFamily,
                          letterSpacing: -0.1,
                          height: 1.3,
                        ),
                      ),
                    ),
                  Text(
                    widget.description,
                    style: TextStyle(
                      color: style.foreground.withValues(alpha: 0.85),
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      fontFamily: theme.fontFamily,
                      height: 1.45,
                    ),
                  ),
                  if (widget.action != null) ...[
                    const SizedBox(height: 10),
                    widget.action!,
                  ],
                ],
              ),
            ),

            // Dismiss button.
            if (widget.dismissible) ...[
              const SizedBox(width: 8),
              MouseRegion(
                cursor: SystemMouseCursors.click,
                onEnter: (_) => setState(() => _dismissHover = true),
                onExit: (_) => setState(() => _dismissHover = false),
                child: GestureDetector(
                  onTap: () {
                    setState(() => _dismissed = true);
                    widget.onDismiss?.call();
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 120),
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: _dismissHover
                          ? style.foreground.withValues(alpha: 0.08)
                          : const Color(0x00000000),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: SizedBox(
                      width: 14,
                      height: 14,
                      child: CustomPaint(
                        painter: _ClosePainter(
                          color: style.foreground.withValues(alpha: 0.6),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _AlertStyle {
  final Color background;
  final Color border;
  final Color foreground;
  final Color iconColor;

  const _AlertStyle({
    required this.background,
    required this.border,
    required this.foreground,
    required this.iconColor,
  });
}

/// Draws variant-specific icons: info (i), success (check), warning (!), error (x).
class _AlertIconPainter extends CustomPainter {
  final HCraftAlertVariant variant;
  final Color color;

  _AlertIconPainter({required this.variant, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;

    final cx = size.width / 2;
    final cy = size.height / 2;
    final r = size.width * 0.45;

    // Circle for all variants.
    canvas.drawCircle(Offset(cx, cy), r, paint);

    final fillPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    switch (variant) {
      case HCraftAlertVariant.info:
        // Dot at top.
        canvas.drawCircle(Offset(cx, cy - r * 0.35), 1.2, fillPaint);
        // Line below.
        canvas.drawLine(
          Offset(cx, cy - r * 0.05),
          Offset(cx, cy + r * 0.5),
          paint,
        );
        break;

      case HCraftAlertVariant.success:
        // Checkmark.
        final path = Path()
          ..moveTo(cx - r * 0.35, cy + r * 0.0)
          ..lineTo(cx - r * 0.05, cy + r * 0.35)
          ..lineTo(cx + r * 0.4, cy - r * 0.25);
        canvas.drawPath(path, paint);
        break;

      case HCraftAlertVariant.warning:
        // Exclamation mark.
        canvas.drawLine(
          Offset(cx, cy - r * 0.4),
          Offset(cx, cy + r * 0.1),
          paint,
        );
        canvas.drawCircle(Offset(cx, cy + r * 0.4), 1.2, fillPaint);
        break;

      case HCraftAlertVariant.error:
        // X mark.
        final d = r * 0.3;
        canvas.drawLine(Offset(cx - d, cy - d), Offset(cx + d, cy + d), paint);
        canvas.drawLine(Offset(cx + d, cy - d), Offset(cx - d, cy + d), paint);
        break;
    }
  }

  @override
  bool shouldRepaint(_AlertIconPainter old) =>
      variant != old.variant || color != old.color;
}

/// Draws a small X close icon.
class _ClosePainter extends CustomPainter {
  final Color color;

  _ClosePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..strokeCap = StrokeCap.round;

    final m = size.width * 0.2;
    canvas.drawLine(Offset(m, m), Offset(size.width - m, size.height - m), paint);
    canvas.drawLine(Offset(size.width - m, m), Offset(m, size.height - m), paint);
  }

  @override
  bool shouldRepaint(_ClosePainter old) => color != old.color;
}
