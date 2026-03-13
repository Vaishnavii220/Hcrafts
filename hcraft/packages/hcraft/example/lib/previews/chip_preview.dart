import 'package:flutter/widgets.dart';
import 'package:hcraft/hcraft.dart';
import 'preview_scaffold.dart';

class ChipPreview extends StatefulWidget {
  const ChipPreview({super.key});

  @override
  State<ChipPreview> createState() => _ChipPreviewState();
}

class _ChipPreviewState extends State<ChipPreview> {
  bool _sel1 = true;
  bool _sel2 = false;

  @override
  Widget build(BuildContext context) {
    return PreviewScaffold(
      title: 'Chip',
      children: [
        const PreviewSection('DEFAULT'),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: const [
            HCraftChip(label: 'Flutter'),
            HCraftChip(label: 'Dart'),
            HCraftChip(label: 'Firebase'),
          ],
        ),
        const PreviewSection('REMOVABLE'),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            HCraftChip(label: 'Tag 1', variant: HCraftChipVariant.removable, onRemove: () {}),
            HCraftChip(label: 'Tag 2', variant: HCraftChipVariant.removable, onRemove: () {}),
          ],
        ),
        const PreviewSection('SELECTABLE'),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            HCraftChip(
              label: 'Dark mode',
              variant: HCraftChipVariant.selectable,
              selected: _sel1,
              onTap: () => setState(() => _sel1 = !_sel1),
            ),
            HCraftChip(
              label: 'Compact',
              variant: HCraftChipVariant.selectable,
              selected: _sel2,
              onTap: () => setState(() => _sel2 = !_sel2),
            ),
          ],
        ),
        const PreviewSection('SIZES'),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: const [
            HCraftChip(label: 'Small', size: HCraftChipSize.sm),
            HCraftChip(label: 'Medium', size: HCraftChipSize.md),
            HCraftChip(label: 'Large', size: HCraftChipSize.lg),
          ],
        ),
      ],
    );
  }
}
