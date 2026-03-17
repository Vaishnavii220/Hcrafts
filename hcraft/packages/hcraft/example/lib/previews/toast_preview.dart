import 'package:flutter/widgets.dart';
import 'package:hcraft/hcraft.dart';
import 'preview_scaffold.dart';

class ToastPreview extends StatelessWidget {
  const ToastPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return PreviewScaffold(
      title: 'Toast',
      children: [
        const PreviewSection('TOASTS'),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            HCraftButton(
              label: 'Simple',
              size: HCraftButtonSize.sm,
              onPressed: () => HCraftToast.show(
                context,
                message: 'Your email has been sent',
                actionLabel: 'Undo',
                iconBuilder: (c) =>
                    CustomPaint(painter: _MailIcon(color: c)),
              ),
            ),
            HCraftButton(
              label: 'With Description',
              variant: HCraftButtonVariant.outline,
              size: HCraftButtonSize.sm,
              onPressed: () => HCraftToast.show(
                context,
                message: 'Update is available',
                description:
                    'We\'ve added some new components and sections download it now',
              ),
            ),
            HCraftButton(
              label: 'With Actions',
              variant: HCraftButtonVariant.primary500,
              size: HCraftButtonSize.sm,
              onPressed: () => HCraftToast.show(
                context,
                message: 'Update is available',
                description:
                    'We\'ve added some new components and sections download it now',
                secondaryActionLabel: 'Remind later',
                primaryActionLabel: 'Download now',
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _MailIcon extends CustomPainter {
  final Color color;
  _MailIcon({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final rect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, size.height * 0.15, size.width, size.height * 0.7),
      const Radius.circular(2),
    );
    canvas.drawRRect(rect, paint);
    canvas.drawLine(
      Offset(0, size.height * 0.15),
      Offset(size.width / 2, size.height * 0.55),
      paint,
    );
    canvas.drawLine(
      Offset(size.width, size.height * 0.15),
      Offset(size.width / 2, size.height * 0.55),
      paint,
    );
  }

  @override
  bool shouldRepaint(_MailIcon old) => color != old.color;
}
