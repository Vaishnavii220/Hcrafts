import 'package:flutter/widgets.dart';

import '../../theme/hcraft_theme.dart';

/// Online/offline status indicator.
enum HCraftAvatarStatus {
  online,
  offline,
  away,
  busy,
}

/// Avatar size presets.
enum HCraftAvatarSize {
  sm,
  md,
  lg,
  xl,
}

/// A circular avatar with image, initials fallback, status indicator, and group stacking.
class HCraftAvatar extends StatelessWidget {
  final ImageProvider? image;
  final String? initials;
  final HCraftAvatarSize size;
  final HCraftAvatarStatus? status;
  final Color? backgroundColor;

  const HCraftAvatar({
    super.key,
    this.image,
    this.initials,
    this.size = HCraftAvatarSize.md,
    this.status,
    this.backgroundColor,
  });

  double _dimension() {
    switch (size) {
      case HCraftAvatarSize.sm:
        return 28;
      case HCraftAvatarSize.md:
        return 36;
      case HCraftAvatarSize.lg:
        return 48;
      case HCraftAvatarSize.xl:
        return 64;
    }
  }

  double _fontSize() {
    switch (size) {
      case HCraftAvatarSize.sm:
        return 11;
      case HCraftAvatarSize.md:
        return 13;
      case HCraftAvatarSize.lg:
        return 17;
      case HCraftAvatarSize.xl:
        return 22;
    }
  }

  double _statusSize() {
    switch (size) {
      case HCraftAvatarSize.sm:
        return 8;
      case HCraftAvatarSize.md:
        return 10;
      case HCraftAvatarSize.lg:
        return 12;
      case HCraftAvatarSize.xl:
        return 14;
    }
  }

  Color _statusColor(HCraftAvatarStatus s) {
    switch (s) {
      case HCraftAvatarStatus.online:
        return const Color(0xFF22C55E);
      case HCraftAvatarStatus.away:
        return const Color(0xFFF59E0B);
      case HCraftAvatarStatus.busy:
        return const Color(0xFFEF4444);
      case HCraftAvatarStatus.offline:
        return const Color(0xFF9CA3AF);
    }
  }

  Color _initialsBackground(String text) {
    // Deterministic color from initials.
    final colors = const [
      Color(0xFF3B82F6),
      Color(0xFF8B5CF6),
      Color(0xFFEC4899),
      Color(0xFFEF4444),
      Color(0xFFF97316),
      Color(0xFF14B8A6),
      Color(0xFF06B6D4),
      Color(0xFF6366F1),
    ];
    final hash = text.codeUnits.fold<int>(0, (sum, c) => sum + c);
    return colors[hash % colors.length];
  }

  @override
  Widget build(BuildContext context) {
    final theme = HCraftTheme.of(context);
    final dim = _dimension();
    final sSize = _statusSize();

    final bg = backgroundColor ??
        (initials != null
            ? _initialsBackground(initials!)
            : theme.colorScheme.surface);

    Widget avatar = Container(
      width: dim,
      height: dim,
      decoration: BoxDecoration(
        color: bg,
        shape: BoxShape.circle,
        border: Border.all(
          color: theme.colorScheme.background,
          width: 2,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: image != null
          ? Image(
              image: image!,
              width: dim,
              height: dim,
              fit: BoxFit.cover,
            )
          : Center(
              child: Text(
                (initials ?? '?').toUpperCase(),
                style: TextStyle(
                  color: const Color(0xFFFFFFFF),
                  fontSize: _fontSize(),
                  fontWeight: FontWeight.w600,
                  fontFamily: theme.fontFamily,
                  letterSpacing: 0.3,
                  height: 1.0,
                ),
              ),
            ),
    );

    if (status == null) return avatar;

    // Status indicator.
    return SizedBox(
      width: dim,
      height: dim,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          avatar,
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              width: sSize,
              height: sSize,
              decoration: BoxDecoration(
                color: _statusColor(status!),
                shape: BoxShape.circle,
                border: Border.all(
                  color: theme.colorScheme.background,
                  width: 2,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Displays a stack of overlapping avatars with an optional overflow count.
class HCraftAvatarGroup extends StatelessWidget {
  final List<HCraftAvatar> avatars;
  final int maxVisible;
  final HCraftAvatarSize size;

  const HCraftAvatarGroup({
    super.key,
    required this.avatars,
    this.maxVisible = 4,
    this.size = HCraftAvatarSize.md,
  });

  double _dimension() {
    switch (size) {
      case HCraftAvatarSize.sm:
        return 28;
      case HCraftAvatarSize.md:
        return 36;
      case HCraftAvatarSize.lg:
        return 48;
      case HCraftAvatarSize.xl:
        return 64;
    }
  }

  double _fontSize() {
    switch (size) {
      case HCraftAvatarSize.sm:
        return 9;
      case HCraftAvatarSize.md:
        return 11;
      case HCraftAvatarSize.lg:
        return 14;
      case HCraftAvatarSize.xl:
        return 18;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = HCraftTheme.of(context);
    final dim = _dimension();
    final overlap = dim * 0.3;
    final visible = avatars.take(maxVisible).toList();
    final remaining = avatars.length - maxVisible;

    return SizedBox(
      height: dim,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (int i = 0; i < visible.length; i++)
            Padding(
              padding: EdgeInsets.only(left: i == 0 ? 0 : -overlap),
              child: visible[i],
            ),
          if (remaining > 0)
            Padding(
              padding: EdgeInsets.only(left: -overlap),
              child: Container(
                width: dim,
                height: dim,
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: theme.colorScheme.background,
                    width: 2,
                  ),
                ),
                child: Center(
                  child: Text(
                    '+$remaining',
                    style: TextStyle(
                      color: theme.colorScheme.textMuted,
                      fontSize: _fontSize(),
                      fontWeight: FontWeight.w600,
                      fontFamily: theme.fontFamily,
                      height: 1.0,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
