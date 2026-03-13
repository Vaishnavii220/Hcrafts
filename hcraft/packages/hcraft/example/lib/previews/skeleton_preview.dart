import 'package:flutter/widgets.dart';
import 'package:hcraft/hcraft.dart';
import 'preview_scaffold.dart';

class SkeletonPreview extends StatelessWidget {
  const SkeletonPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return PreviewScaffold(
      title: 'Skeleton',
      children: [
        const PreviewSection('TEXT'),
        const HCraftSkeleton.text(width: 240),
        const SizedBox(height: 6),
        const HCraftSkeleton.text(width: 180),
        const SizedBox(height: 6),
        const HCraftSkeleton.text(width: 280),
        const PreviewSection('AVATAR'),
        Wrap(
          spacing: 12,
          children: const [
            HCraftSkeleton.avatar(size: 32),
            HCraftSkeleton.avatar(size: 40),
            HCraftSkeleton.avatar(size: 56),
          ],
        ),
        const PreviewSection('CARD'),
        const SizedBox(
          width: 300,
          child: HCraftSkeleton.card(height: 120),
        ),
        const PreviewSection('LIST'),
        const SizedBox(
          width: 360,
          child: HCraftSkeleton.list(lines: 4),
        ),
      ],
    );
  }
}
