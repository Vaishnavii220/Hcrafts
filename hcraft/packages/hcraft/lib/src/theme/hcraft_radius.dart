import 'package:flutter/widgets.dart';

/// Predefined border radius values used across HCraft widgets.
class HCraftRadius {
  HCraftRadius._();

  /// Small radius — 4px.
  static const double sm = 4.0;

  /// Medium radius — 8px.
  static const double md = 8.0;

  /// Large radius — 12px.
  static const double lg = 12.0;

  /// Full radius — 9999px (pill shape).
  static const double full = 9999.0;

  static BorderRadius circular(double radius) => BorderRadius.circular(radius);
}
