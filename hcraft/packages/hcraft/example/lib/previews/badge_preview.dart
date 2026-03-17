import 'package:flutter/widgets.dart';
import 'package:hcraft/hcraft.dart';
import 'preview_scaffold.dart';

class BadgePreview extends StatelessWidget {
  const BadgePreview({super.key});

  @override
  Widget build(BuildContext context) {
    return PreviewScaffold(
      title: 'Badge',
      children: [
        // ── Severity Badges (Solid) ──────────────────────────────
        const PreviewSection('SEVERITY BADGES (SOLID)'),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: const [
            HCraftBadge(label: 'Critical', color: HCraftBadgeColor.red),
            HCraftBadge(label: 'High', color: HCraftBadgeColor.amber),
            HCraftBadge(label: 'Medium', color: HCraftBadgeColor.teal),
            HCraftBadge(label: 'Low', color: HCraftBadgeColor.grey),
          ],
        ),

        // ── Status Badges (Outlined) ─────────────────────────────
        const PreviewSection('STATUS BADGES (OUTLINED)'),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: const [
            HCraftBadge(label: 'Pending Review', color: HCraftBadgeColor.amber, badgeStyle: HCraftBadgeStyle.outlined),
            HCraftBadge(label: 'In Progress', color: HCraftBadgeColor.blue, badgeStyle: HCraftBadgeStyle.outlined),
            HCraftBadge(label: 'Under Review', color: HCraftBadgeColor.purple, badgeStyle: HCraftBadgeStyle.outlined),
            HCraftBadge(label: 'Resolved', color: HCraftBadgeColor.green, badgeStyle: HCraftBadgeStyle.outlined),
          ],
        ),

        // ── Pill Badges (Rounded Full) ───────────────────────────
        const PreviewSection('PILL BADGES (ROUNDED FULL)'),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: const [
            HCraftBadge(label: 'Error', color: HCraftBadgeColor.red, shape: HCraftBadgeShape.pill),
            HCraftBadge(label: 'Warning', color: HCraftBadgeColor.amber, shape: HCraftBadgeShape.pill),
            HCraftBadge(label: 'Success', color: HCraftBadgeColor.green, shape: HCraftBadgeShape.pill),
            HCraftBadge(label: 'Primary', color: HCraftBadgeColor.primary, shape: HCraftBadgeShape.pill),
          ],
        ),

        // ── Designation Badges ────────────────────────────────────
        const PreviewSection('DESIGNATION BADGES'),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: const [
            HCraftBadge(label: 'Admin', badgeStyle: HCraftBadgeStyle.designation),
            HCraftBadge(label: 'Project Lead', badgeStyle: HCraftBadgeStyle.designation),
            HCraftBadge(label: 'QA', badgeStyle: HCraftBadgeStyle.designation),
          ],
        ),

        // ── With Icons ──────────────────────────────────────────
        const PreviewSection('WITH ICONS'),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            HCraftBadge(
              label: 'Warning',
              color: HCraftBadgeColor.amber,
              leading: _WarningIcon(),
            ),
            HCraftBadge(
              label: 'Completed',
              color: HCraftBadgeColor.green,
              leading: _CheckIcon(),
            ),
            HCraftBadge(
              label: 'AI Generated',
              color: HCraftBadgeColor.primary,
              leading: _SparkleIcon(),
            ),
          ],
        ),
      ],
    );
  }
}

/// Simple warning triangle icon (12x12).
class _WarningIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: _WarningPainter());
  }
}

class _WarningPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFFFFFFF)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path()
      ..moveTo(size.width * 0.5, size.height * 0.1)
      ..lineTo(size.width * 0.95, size.height * 0.9)
      ..lineTo(size.width * 0.05, size.height * 0.9)
      ..close();
    canvas.drawPath(path, paint);

    canvas.drawLine(
      Offset(size.width * 0.5, size.height * 0.45),
      Offset(size.width * 0.5, size.height * 0.6),
      paint,
    );
    canvas.drawCircle(
      Offset(size.width * 0.5, size.height * 0.75),
      0.8,
      paint..style = PaintingStyle.fill,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Simple checkmark icon (12x12).
class _CheckIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: _CheckPainter());
  }
}

class _CheckPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFFFFFFF)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path()
      ..moveTo(size.width * 0.15, size.height * 0.5)
      ..lineTo(size.width * 0.4, size.height * 0.75)
      ..lineTo(size.width * 0.85, size.height * 0.25);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Simple sparkle/star icon (12x12).
class _SparkleIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: _SparklePainter());
  }
}

class _SparklePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFFFFFFF)
      ..style = PaintingStyle.fill;

    final cx = size.width * 0.5;
    final cy = size.height * 0.5;
    final r = size.width * 0.45;
    final ri = r * 0.3;

    final path = Path();
    for (var i = 0; i < 4; i++) {
      final angle = i * 1.5707963; // pi/2
      final outerX = cx + r * _cos(angle);
      final outerY = cy + r * _sin(angle);
      final innerAngle = angle + 0.7853982; // pi/4
      final innerX = cx + ri * _cos(innerAngle);
      final innerY = cy + ri * _sin(innerAngle);

      if (i == 0) {
        path.moveTo(outerX, outerY);
      } else {
        path.lineTo(outerX, outerY);
      }
      path.lineTo(innerX, innerY);
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  static double _cos(double a) {
    // Simple cos using dart:math would need import; approximate for 4 angles
    const vals = [1.0, 0.0, -1.0, 0.0, 0.7071, -0.7071, -0.7071, 0.7071];
    if (a < 0.01) return vals[0];
    if ((a - 1.5708).abs() < 0.01) return vals[1];
    if ((a - 3.1416).abs() < 0.01) return vals[2];
    if ((a - 4.7124).abs() < 0.01) return vals[3];
    if ((a - 0.7854).abs() < 0.01) return vals[4];
    if ((a - 2.3562).abs() < 0.01) return vals[5];
    if ((a - 3.927).abs() < 0.01) return vals[6];
    if ((a - 5.4978).abs() < 0.01) return vals[7];
    return 0;
  }

  static double _sin(double a) {
    const vals = [0.0, 1.0, 0.0, -1.0, 0.7071, 0.7071, -0.7071, -0.7071];
    if (a < 0.01) return vals[0];
    if ((a - 1.5708).abs() < 0.01) return vals[1];
    if ((a - 3.1416).abs() < 0.01) return vals[2];
    if ((a - 4.7124).abs() < 0.01) return vals[3];
    if ((a - 0.7854).abs() < 0.01) return vals[4];
    if ((a - 2.3562).abs() < 0.01) return vals[5];
    if ((a - 3.927).abs() < 0.01) return vals[6];
    if ((a - 5.4978).abs() < 0.01) return vals[7];
    return 0;
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
