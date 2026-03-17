import 'package:flutter/widgets.dart';
import 'package:hcraft/hcraft.dart';
import 'preview_scaffold.dart';

class HeaderPreview extends StatelessWidget {
  const HeaderPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return PreviewScaffold(
      title: 'Header',
      children: [
        const PreviewSection('DASHBOARD HEADER'),
        HCraftDashHeader(
          title: 'Dashboard',
          userName: 'Avni patil',
          userRole: 'Admin',
          userInitial: 'A',
          searchIconBuilder: (c) =>
              CustomPaint(painter: _SearchIcon(color: c)),
          notificationIconBuilder: (c) =>
              CustomPaint(painter: _BellIcon(color: c)),
        ),
        const SizedBox(height: 24),
        const PreviewSection('TABLE HEADER'),
        HCraftTableHeader(
          columns: ['Invoice', 'Date', 'Amount', 'Status', 'Actions'],
        ),
      ],
    );
  }
}

class _SearchIcon extends CustomPainter {
  final Color color;
  _SearchIcon({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..strokeCap = StrokeCap.round;

    final r = size.width * 0.32;
    final cx = size.width * 0.42;
    final cy = size.height * 0.42;
    canvas.drawCircle(Offset(cx, cy), r, paint);
    canvas.drawLine(
      Offset(cx + r * 0.7, cy + r * 0.7),
      Offset(size.width * 0.88, size.height * 0.88),
      paint,
    );
  }

  @override
  bool shouldRepaint(_SearchIcon old) => color != old.color;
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
