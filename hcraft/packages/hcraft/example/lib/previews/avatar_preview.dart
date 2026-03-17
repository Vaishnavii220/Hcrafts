import 'package:flutter/widgets.dart';
import 'package:hcraft/hcraft.dart';
import 'preview_scaffold.dart';

class AvatarPreview extends StatelessWidget {
  const AvatarPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return PreviewScaffold(
      title: 'Avatar',
      children: [
        const PreviewSection('SIZES'),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: const [
            HCraftAvatar(initial: 'A', size: HCraftAvatarSize.sm),
            SizedBox(width: 16),
            HCraftAvatar(initial: 'A', size: HCraftAvatarSize.md),
          ],
        ),
      ],
    );
  }
}
