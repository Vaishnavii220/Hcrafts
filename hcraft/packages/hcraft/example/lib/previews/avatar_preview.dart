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
        Wrap(
          spacing: 12,
          runSpacing: 12,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: const [
            HCraftAvatar(initials: 'SM', size: HCraftAvatarSize.sm),
            HCraftAvatar(initials: 'MD', size: HCraftAvatarSize.md),
            HCraftAvatar(initials: 'LG', size: HCraftAvatarSize.lg),
            HCraftAvatar(initials: 'XL', size: HCraftAvatarSize.xl),
          ],
        ),
        const PreviewSection('WITH STATUS'),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: const [
            HCraftAvatar(initials: 'ON', status: HCraftAvatarStatus.online),
            HCraftAvatar(initials: 'AW', status: HCraftAvatarStatus.away),
            HCraftAvatar(initials: 'BS', status: HCraftAvatarStatus.busy),
            HCraftAvatar(initials: 'OF', status: HCraftAvatarStatus.offline),
          ],
        ),
        const PreviewSection('GROUP'),
        HCraftAvatarGroup(
          avatars: const [
            HCraftAvatar(initials: 'AB'),
            HCraftAvatar(initials: 'CD'),
            HCraftAvatar(initials: 'EF'),
            HCraftAvatar(initials: 'GH'),
            HCraftAvatar(initials: 'IJ'),
          ],
          maxVisible: 3,
        ),
      ],
    );
  }
}
