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
        const PreviewSection('VARIANTS'),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: const [
            HCraftBadge(label: 'Default'),
            HCraftBadge(label: 'Success', variant: HCraftBadgeVariant.success),
            HCraftBadge(label: 'Warning', variant: HCraftBadgeVariant.warning),
            HCraftBadge(label: 'Danger', variant: HCraftBadgeVariant.danger),
            HCraftBadge(label: 'Outline', variant: HCraftBadgeVariant.outline),
          ],
        ),
        const PreviewSection('WITH DOT'),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: const [
            HCraftBadge(label: 'Active', variant: HCraftBadgeVariant.success, dot: true),
            HCraftBadge(label: 'Pending', variant: HCraftBadgeVariant.warning, dot: true),
            HCraftBadge(label: 'Offline', variant: HCraftBadgeVariant.danger, dot: true),
          ],
        ),
        const PreviewSection('SIZES'),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: const [
            HCraftBadge(label: 'Small', size: HCraftBadgeSize.sm),
            HCraftBadge(label: 'Medium', size: HCraftBadgeSize.md),
            HCraftBadge(label: 'Large', size: HCraftBadgeSize.lg),
          ],
        ),
      ],
    );
  }
}
