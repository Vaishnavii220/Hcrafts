import 'package:flutter/widgets.dart';
import 'package:hcraft/hcraft.dart';
import 'preview_scaffold.dart';

class TabsPreview extends StatefulWidget {
  const TabsPreview({super.key});

  @override
  State<TabsPreview> createState() => _TabsPreviewState();
}

class _TabsPreviewState extends State<TabsPreview> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return PreviewScaffold(
      title: 'Tabs',
      children: [
        const PreviewSection('DEFAULT'),
        HCraftTabs(
          tabs: [
            HCraftTab(
              label: 'profile',
              iconBuilder: (c) => CustomPaint(painter: _PersonIcon(color: c)),
            ),
            HCraftTab(
              label: 'notification',
              iconBuilder: (c) => CustomPaint(painter: _BellIcon(color: c)),
            ),
            HCraftTab(
              label: 'theme',
              iconBuilder: (c) =>
                  CustomPaint(painter: _CheckCircleIcon(color: c)),
            ),
            HCraftTab(
              label: 'help',
              iconBuilder: (c) =>
                  CustomPaint(painter: _InfoCircleIcon(color: c)),
            ),
          ],
          selectedIndex: _index,
          onChanged: (i) => setState(() => _index = i),
        ),
      ],
    );
  }
}

// ─── Preview icons ──────────────────────────────────────────────────

class _PersonIcon extends CustomPainter {
  final Color color;
  _PersonIcon({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final cx = size.width / 2;
    canvas.drawCircle(Offset(cx, size.height * 0.3), size.width * 0.18, paint);
    final bodyPath = Path()
      ..moveTo(size.width * 0.18, size.height * 0.85)
      ..quadraticBezierTo(
          cx, size.height * 0.55, size.width * 0.82, size.height * 0.85);
    canvas.drawPath(bodyPath, paint);
  }

  @override
  bool shouldRepaint(_PersonIcon old) => color != old.color;
}

class _BellIcon extends CustomPainter {
  final Color color;
  _BellIcon({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final cx = size.width / 2;
    final path = Path()
      ..moveTo(size.width * 0.2, size.height * 0.65)
      ..lineTo(size.width * 0.2, size.height * 0.4)
      ..quadraticBezierTo(
          size.width * 0.2, size.height * 0.12, cx, size.height * 0.12)
      ..quadraticBezierTo(size.width * 0.8, size.height * 0.12,
          size.width * 0.8, size.height * 0.4)
      ..lineTo(size.width * 0.8, size.height * 0.65)
      ..lineTo(size.width * 0.15, size.height * 0.65);
    canvas.drawPath(path, paint);
    canvas.drawLine(
      Offset(cx - size.width * 0.08, size.height * 0.78),
      Offset(cx + size.width * 0.08, size.height * 0.78),
      paint,
    );
  }

  @override
  bool shouldRepaint(_BellIcon old) => color != old.color;
}

class _CheckCircleIcon extends CustomPainter {
  final Color color;
  _CheckCircleIcon({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final cx = size.width / 2;
    final cy = size.height / 2;
    canvas.drawCircle(Offset(cx, cy), size.width * 0.4, paint);
    final check = Path()
      ..moveTo(size.width * 0.3, cy)
      ..lineTo(size.width * 0.45, size.height * 0.62)
      ..lineTo(size.width * 0.7, size.height * 0.38);
    canvas.drawPath(check, paint);
  }

  @override
  bool shouldRepaint(_CheckCircleIcon old) => color != old.color;
}

class _InfoCircleIcon extends CustomPainter {
  final Color color;
  _InfoCircleIcon({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final cx = size.width / 2;
    final cy = size.height / 2;
    canvas.drawCircle(Offset(cx, cy), size.width * 0.4, paint);
    final dotPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(cx, size.height * 0.33), 1.2, dotPaint);
    canvas.drawLine(
      Offset(cx, size.height * 0.45),
      Offset(cx, size.height * 0.68),
      paint,
    );
  }

  @override
  bool shouldRepaint(_InfoCircleIcon old) => color != old.color;
}
