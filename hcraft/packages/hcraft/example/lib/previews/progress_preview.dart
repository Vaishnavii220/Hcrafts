import 'package:flutter/widgets.dart';
import 'package:hcraft/hcraft.dart';
import 'preview_scaffold.dart';

class ProgressPreview extends StatelessWidget {
  const ProgressPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return PreviewScaffold(
      title: 'Progress',
      children: [
        const PreviewSection('LINEAR — DETERMINATE'),
        const SizedBox(
          width: 320,
          child: HCraftProgress(value: 0.65, label: 'Uploading...', showPercentage: true),
        ),
        const PreviewSection('LINEAR — INDETERMINATE'),
        const SizedBox(
          width: 320,
          child: HCraftProgress(),
        ),
        const PreviewSection('CIRCULAR — DETERMINATE'),
        Wrap(
          spacing: 16,
          runSpacing: 16,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: const [
            HCraftProgress(type: HCraftProgressType.circular, value: 0.25, size: HCraftProgressSize.sm),
            HCraftProgress(type: HCraftProgressType.circular, value: 0.5, showPercentage: true),
            HCraftProgress(type: HCraftProgressType.circular, value: 0.8, size: HCraftProgressSize.lg, showPercentage: true),
          ],
        ),
        const PreviewSection('CIRCULAR — INDETERMINATE'),
        Wrap(
          spacing: 16,
          children: const [
            HCraftProgress(type: HCraftProgressType.circular, size: HCraftProgressSize.sm),
            HCraftProgress(type: HCraftProgressType.circular),
            HCraftProgress(type: HCraftProgressType.circular, size: HCraftProgressSize.lg),
          ],
        ),
      ],
    );
  }
}
