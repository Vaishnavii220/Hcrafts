import 'package:flutter/widgets.dart';
import 'package:hcraft/hcraft.dart';
import 'preview_scaffold.dart';

class FileInputPreview extends StatelessWidget {
  const FileInputPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return PreviewScaffold(
      title: 'File Input',
      children: [
        const PreviewSection('DEFAULT'),
        HCraftFileInput(
          iconBuilder: (c) => CustomPaint(painter: _UploadIcon(color: c)),
          onBrowse: () {},
        ),
      ],
    );
  }
}

class _UploadIcon extends CustomPainter {
  final Color color;
  _UploadIcon({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final cx = size.width / 2;
    // Arrow up.
    canvas.drawLine(
      Offset(cx, size.height * 0.15),
      Offset(cx, size.height * 0.6),
      paint,
    );
    canvas.drawLine(
      Offset(cx, size.height * 0.15),
      Offset(size.width * 0.32, size.height * 0.35),
      paint,
    );
    canvas.drawLine(
      Offset(cx, size.height * 0.15),
      Offset(size.width * 0.68, size.height * 0.35),
      paint,
    );
    // Tray.
    final tray = Path()
      ..moveTo(size.width * 0.15, size.height * 0.65)
      ..lineTo(size.width * 0.15, size.height * 0.8)
      ..lineTo(size.width * 0.85, size.height * 0.8)
      ..lineTo(size.width * 0.85, size.height * 0.65);
    canvas.drawPath(tray, paint);
  }

  @override
  bool shouldRepaint(_UploadIcon old) => color != old.color;
}
