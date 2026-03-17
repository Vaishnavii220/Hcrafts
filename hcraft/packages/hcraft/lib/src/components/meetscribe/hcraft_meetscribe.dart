import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Size presets for the Meetscribe logo.
enum HCraftMeetscribeSize {
  sm,
  md,
  lg,
}

/// A branded heading widget that renders the exact Meetscribe project logo
/// from Figma.
///
/// ```dart
/// HCraftMeetscribe()
/// HCraftMeetscribe(size: HCraftMeetscribeSize.lg)
/// ```
class HCraftMeetscribe extends StatelessWidget {
  /// Logo size preset.
  final HCraftMeetscribeSize size;
  
  /// Explicit width override.
  final double? width;
  
  /// Explicit height override.
  final double? height;

  const HCraftMeetscribe({
    super.key,
    this.size = HCraftMeetscribeSize.md,
    this.width,
    this.height,
  });

  double _iconHeight() {
    switch (size) {
      case HCraftMeetscribeSize.sm:
        return 24;
      case HCraftMeetscribeSize.md:
        return 34;
      case HCraftMeetscribeSize.lg:
        return 44;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      'assets/meetscribe_logo.svg',
      package: 'hcraft',
      width: width,
      height: height ?? _iconHeight(),
      fit: BoxFit.contain,
    );
  }
}
