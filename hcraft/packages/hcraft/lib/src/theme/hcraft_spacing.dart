/// Predefined spacing scales used across HCraft widgets.
class HCraftSpacing {
  /// Internal padding and gap multiplier.
  final double scale;

  const HCraftSpacing._(this.scale);

  /// Tight spacing — scale 0.75x.
  static const compact = HCraftSpacing._(0.75);

  /// Default spacing — scale 1.0x.
  static const comfortable = HCraftSpacing._(1.0);

  /// Generous spacing — scale 1.5x.
  static const spacious = HCraftSpacing._(1.5);

  /// Extra small — 4px * scale.
  double get xs => 4.0 * scale;

  /// Small — 8px * scale.
  double get sm => 8.0 * scale;

  /// Medium — 12px * scale.
  double get md => 12.0 * scale;

  /// Large — 16px * scale.
  double get lg => 16.0 * scale;

  /// Extra large — 24px * scale.
  double get xl => 24.0 * scale;

  /// 2x extra large — 32px * scale.
  double get xxl => 32.0 * scale;
}
