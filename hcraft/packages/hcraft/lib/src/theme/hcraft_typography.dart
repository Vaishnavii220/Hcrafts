
import 'package:flutter/widgets.dart';

/// Typography scale for HCraft.
///
/// 7 size levels (h1–caption) x 6 weights (extraBold–light).
/// Default font family is Inter. Line heights match the design spec exactly.
/// ```
class HCraftTypography {
  final String? fontFamily;
  final String? secondaryFontFamily;

  const HCraftTypography({this.fontFamily, this.secondaryFontFamily});

  String? get _family => fontFamily ?? 'Inter';
  String? get _secondaryFamily => secondaryFontFamily ?? 'Open Sans';

  // ─── Size levels ────────────────────────────────────────────────

  /// 36px / line-height 40px
  HCraftTypeScale get h1 => HCraftTypeScale._(fontSize: 36, height: 40, fontFamily: _family);

  /// 30px / line-height 36px
  HCraftTypeScale get h2 => HCraftTypeScale._(fontSize: 30, height: 36, fontFamily: _family);

  /// 24px / line-height 32px
  HCraftTypeScale get h3 => HCraftTypeScale._(fontSize: 24, height: 32, fontFamily: _family);

  /// 20px / line-height 28px
  HCraftTypeScale get h4 => HCraftTypeScale._(fontSize: 20, height: 28, fontFamily: _family);

  /// 16px / line-height 24px
  HCraftTypeScale get body => HCraftTypeScale._(fontSize: 16, height: 24, fontFamily: _family);

  /// 14px / line-height 20px
  HCraftTypeScale get small => HCraftTypeScale._(fontSize: 14, height: 20, fontFamily: _family);

  /// 12px / line-height 16px
  HCraftTypeScale get caption => HCraftTypeScale._(fontSize: 12, height: 16, fontFamily: _family);

  // ─── Secondary Size levels (Open Sans) ─────────────────────────

  /// 16px / line-height 24px (Secondary font)
  HCraftTypeScale get secondaryBody => HCraftTypeScale._(fontSize: 16, height: 20, fontFamily: _secondaryFamily);
}

/// A single size level that provides all weight variants as [TextStyle]s.
class HCraftTypeScale {
  final double fontSize;
  final double height;
  final String? fontFamily;

  const HCraftTypeScale._({
    required this.fontSize,
    required this.height,
    this.fontFamily,
  });

  double get _lineHeight => height / fontSize;

  /// Weight 800
  TextStyle get extraBold => TextStyle(
        fontSize: fontSize,
        height: _lineHeight,
        fontFamily: fontFamily,
        fontWeight: FontWeight.w800,
      );

  /// Weight 700
  TextStyle get bold => TextStyle(
        fontSize: fontSize,
        height: _lineHeight,
        fontFamily: fontFamily,
        fontWeight: FontWeight.w700,
      );

  /// Weight 600
  TextStyle get semiBold => TextStyle(
        fontSize: fontSize,
        height: _lineHeight,
        fontFamily: fontFamily,
        fontWeight: FontWeight.w600,
      );

  /// Weight 500
  TextStyle get medium => TextStyle(
        fontSize: fontSize,
        height: _lineHeight,
        fontFamily: fontFamily,
        fontWeight: FontWeight.w500,
      );

  /// Weight 400
  TextStyle get regular => TextStyle(
        fontSize: fontSize,
        height: _lineHeight,
        fontFamily: fontFamily,
        fontWeight: FontWeight.w400,
      );

  /// Weight 300
  TextStyle get light => TextStyle(
        fontSize: fontSize,
        height: _lineHeight,
        fontFamily: fontFamily,
        fontWeight: FontWeight.w300,
      );
}
