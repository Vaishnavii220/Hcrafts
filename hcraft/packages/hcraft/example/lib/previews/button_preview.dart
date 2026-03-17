import 'package:flutter/widgets.dart';
import 'package:hcraft/hcraft.dart';
import 'preview_scaffold.dart';

class ButtonPreview extends StatelessWidget {
  const ButtonPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return PreviewScaffold(
      title: 'Figma Button Designs',
      children: [
        const PreviewSection('VARIANTS (Exact Figma Colors)'),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            HCraftButton(label: 'Primary 600', variant: HCraftButtonVariant.primary600, onPressed: () {}),
            HCraftButton(label: 'Primary 700', variant: HCraftButtonVariant.primary700, onPressed: () {}),
            HCraftButton(label: 'Primary 500', variant: HCraftButtonVariant.primary500, onPressed: () {}),
            HCraftButton(label: 'Disabled', disabled: true, onPressed: () {}),
            HCraftButton(label: 'Outline', variant: HCraftButtonVariant.outline, onPressed: () {}),
            HCraftButton(label: 'Ghost', variant: HCraftButtonVariant.ghost, onPressed: () {}),
          ],
        ),

        const PreviewSection('SIZES'),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            HCraftButton(label: 'Small', size: HCraftButtonSize.sm, onPressed: () {}),
            HCraftButton(label: 'Medium', size: HCraftButtonSize.md, onPressed: () {}),
            HCraftButton(label: 'Large', size: HCraftButtonSize.lg, onPressed: () {}),
          ],
        ),

        const PreviewSection('WITH ICONS (Not in normal buttons by default)'),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            HCraftButton(
              label: 'Button',
              prefixIcon: const _PlaceholderIcon(),
              onPressed: () {},
            ),
            HCraftButton(
              label: 'Button',
              suffixIcon: const _PlaceholderIcon(),
              onPressed: () {},
            ),
            HCraftButton(
              label: 'Button',
              prefixIcon: const _PlaceholderIcon(),
              suffixIcon: const _PlaceholderIcon(),
              onPressed: () {},
            ),
          ],
        ),

        const PreviewSection('ICON ONLY (Like Figma explicit columns)'),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            HCraftButton(
              icon: const _PlaceholderIcon(),
              size: HCraftButtonSize.sm,
              onPressed: () {},
            ),
            HCraftButton(
              icon: const _PlaceholderIcon(),
              size: HCraftButtonSize.md,
              onPressed: () {},
            ),
            HCraftButton(
              icon: const _PlaceholderIcon(),
              size: HCraftButtonSize.lg,
              onPressed: () {},
            ),
          ],
        ),
      ],
    );
  }
}

class _PlaceholderIcon extends StatelessWidget {
  const _PlaceholderIcon();

  @override
  Widget build(BuildContext context) {
    // In HCraftButton, we wrap the icon with an IconTheme to supply the correct color & size
    final IconThemeData iconTheme = IconTheme.of(context);
    return CustomPaint(
      painter: _XPainter(iconTheme.color ?? const Color(0xFFF1F1F1)),
    );
  }
}

class _XPainter extends CustomPainter {
  final Color color;
  _XPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    canvas.drawLine(const Offset(0, 0), Offset(size.width, size.height), paint);
    canvas.drawLine(Offset(size.width, 0), Offset(0, size.height), paint);
  }

  @override
  bool shouldRepaint(_XPainter oldDelegate) => color != oldDelegate.color;
}
