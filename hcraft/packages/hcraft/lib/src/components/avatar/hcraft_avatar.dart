import 'package:flutter/widgets.dart';

import '../../theme/hcraft_colors.dart';

/// Avatar size presets matching Figma spec.
enum HCraftAvatarSize {
  /// 42x42, font 16px.
  sm,

  /// 52x52, font 20px.
  md,
}

/// A circular avatar with initials or image, matching the HCraft Figma spec.
///
/// ```dart
/// HCraftAvatar(initial: 'A')
/// HCraftAvatar(initial: 'A', size: HCraftAvatarSize.sm)
/// ```
class HCraftAvatar extends StatelessWidget {
  /// Single character initial displayed in the avatar.
  final String? initial;

  /// Optional image to display instead of initials.
  final ImageProvider? image;

  /// Size of the avatar.
  final HCraftAvatarSize size;

  /// Background color. Defaults to `surface.avatar` (`0xFF1E3B8A`).
  final Color? backgroundColor;

  /// Border color. Defaults to `surface.avatarBorder` (`0xFF9BAADB`).
  final Color? borderColor;

  const HCraftAvatar({
    super.key,
    this.initial,
    this.image,
    this.size = HCraftAvatarSize.md,
    this.backgroundColor,
    this.borderColor,
  });

  double get _dimension {
    switch (size) {
      case HCraftAvatarSize.sm:
        return 42;
      case HCraftAvatarSize.md:
        return 52;
    }
  }

  double get _fontSize {
    switch (size) {
      case HCraftAvatarSize.sm:
        return 16;
      case HCraftAvatarSize.md:
        return 20;
    }
  }

  double get _lineHeight {
    switch (size) {
      case HCraftAvatarSize.sm:
        return 1.50;
      case HCraftAvatarSize.md:
        return 1.40;
    }
  }

  @override
  Widget build(BuildContext context) {
    final dim = _dimension;
    final bg = backgroundColor ?? HCraftColors.surface.avatar;
    final border = borderColor ?? HCraftColors.surface.avatarBorder;

    return Container(
      width: dim,
      height: dim,
      clipBehavior: Clip.antiAlias,
      decoration: ShapeDecoration(
        color: bg,
        shape: RoundedRectangleBorder(
          side: BorderSide(
            width: 2,
            color: border,
          ),
          borderRadius: BorderRadius.circular(52),
        ),
      ),
      alignment: Alignment.center,
      child: image != null
          ? Image(
              image: image!,
              width: dim,
              height: dim,
              fit: BoxFit.cover,
            )
          : Text(
              (initial ?? '?').toUpperCase(),
              textAlign: TextAlign.center,
              style: TextStyle(
                color: HCraftColors.white,
                fontSize: _fontSize,
                fontFamily: 'Inter',
                fontWeight: FontWeight.w600,
                height: _lineHeight,
              ),
            ),
    );
  }
}
