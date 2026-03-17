import 'package:flutter/widgets.dart';
import 'package:hcraft/hcraft.dart';
import 'preview_scaffold.dart';

class CardPreview extends StatelessWidget {
  const CardPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return PreviewScaffold(
      title: 'Card',
      children: [
        const PreviewSection('KPI CARD'),
        HCraftKpiCard(
          label: 'Total Meetings',
          value: '124',
          iconBuilder: (c) => CustomPaint(painter: _CalendarIcon(color: c)),
        ),
      ],
    );
  }
}

class _CalendarIcon extends CustomPainter {
  final Color color;
  _CalendarIcon({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final rect = RRect.fromRectAndRadius(
      Rect.fromLTWH(
          size.width * 0.1, size.height * 0.2, size.width * 0.8, size.height * 0.7),
      const Radius.circular(3),
    );
    canvas.drawRRect(rect, paint);
    canvas.drawLine(
      Offset(size.width * 0.33, size.height * 0.1),
      Offset(size.width * 0.33, size.height * 0.3),
      paint,
    );
    canvas.drawLine(
      Offset(size.width * 0.67, size.height * 0.1),
      Offset(size.width * 0.67, size.height * 0.3),
      paint,
    );
    canvas.drawLine(
      Offset(size.width * 0.1, size.height * 0.45),
      Offset(size.width * 0.9, size.height * 0.45),
      paint,
    );
  }

  @override
  bool shouldRepaint(_CalendarIcon old) => color != old.color;
}
