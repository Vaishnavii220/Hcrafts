import 'package:flutter/widgets.dart';
import 'package:hcraft/hcraft.dart';
import 'preview_scaffold.dart';

class ButtonPreview extends StatelessWidget {
  const ButtonPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return PreviewScaffold(
      title: 'Button',
      children: [
        const PreviewSection('VARIANTS'),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            HCraftButton(label: 'Primary', onPressed: () {}),
            HCraftButton(label: 'Secondary', variant: HCraftButtonVariant.secondary, onPressed: () {}),
            HCraftButton(label: 'Outline', variant: HCraftButtonVariant.outline, onPressed: () {}),
            HCraftButton(label: 'Ghost', variant: HCraftButtonVariant.ghost, onPressed: () {}),
            HCraftButton(label: 'Destructive', variant: HCraftButtonVariant.destructive, onPressed: () {}),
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
        const PreviewSection('STATES'),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            const HCraftButton(label: 'Disabled', disabled: true),
            HCraftButton(label: 'Loading', loading: true, onPressed: () {}),
          ],
        ),
      ],
    );
  }
}
