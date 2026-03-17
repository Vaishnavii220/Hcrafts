import 'package:flutter/widgets.dart';
import 'hcraft_color_scheme.dart';
import 'hcraft_radius.dart';
import 'hcraft_spacing.dart';
import 'hcraft_typography.dart';

/// Theme data that configures all HCraft widgets.
class HCraftThemeData {
  final HCraftColorScheme colorScheme;
  final double borderRadius;
  final String? fontFamily;
  final String? secondaryFontFamily;
  final HCraftSpacing spacing;
  final HCraftTypography typography;

  HCraftThemeData({
    this.colorScheme = HCraftColorScheme.defaultScheme,
    this.borderRadius = HCraftRadius.md,
    this.fontFamily,
    this.secondaryFontFamily,
    this.spacing = HCraftSpacing.comfortable,
    HCraftTypography? typography,
  }) : typography = typography ?? HCraftTypography(fontFamily: fontFamily, secondaryFontFamily: secondaryFontFamily);

  /// Clean, minimal — blue accent, works for most apps.
  static final defaultTheme = HCraftThemeData();

  /// Dark background variant.
  static final dark = HCraftThemeData(
    colorScheme: HCraftColorScheme.dark,
  );

  /// Deep blue tones — fintech, productivity.
  static final ocean = HCraftThemeData(
    colorScheme: HCraftColorScheme.ocean,
  );

  /// Neutral gray — professional, enterprise.
  static final slate = HCraftThemeData(
    colorScheme: HCraftColorScheme.slate,
  );

  /// Warm pink tones — lifestyle, consumer apps.
  static final rose = HCraftThemeData(
    colorScheme: HCraftColorScheme.rose,
  );

  HCraftThemeData copyWith({
    HCraftColorScheme? colorScheme,
    double? borderRadius,
    String? fontFamily,
    String? secondaryFontFamily,
    HCraftSpacing? spacing,
    HCraftTypography? typography,
  }) {
    return HCraftThemeData(
      colorScheme: colorScheme ?? this.colorScheme,
      borderRadius: borderRadius ?? this.borderRadius,
      fontFamily: fontFamily ?? this.fontFamily,
      secondaryFontFamily: secondaryFontFamily ?? this.secondaryFontFamily,
      spacing: spacing ?? this.spacing,
      typography: typography ?? this.typography,
    );
  }
}

/// Provides [HCraftThemeData] to all descendant HCraft widgets.
///
/// Wrap your app with this widget to configure the theme:
/// ```dart
/// HCraftTheme(
///   colorScheme: HCraftColorScheme(...),
///   child: MyApp(),
/// )
/// ```
class HCraftTheme extends StatelessWidget {
  final HCraftColorScheme? colorScheme;
  final double? borderRadius;
  final String? fontFamily;
  final String? secondaryFontFamily;
  final HCraftSpacing? spacing;
  final HCraftThemeData? data;
  final Widget child;

  const HCraftTheme({
    super.key,
    this.colorScheme,
    this.borderRadius,
    this.fontFamily,
    this.secondaryFontFamily,
    this.spacing,
    this.data,
    required this.child,
  });

  /// Creates an HCraftTheme with the default theme.
  HCraftTheme.defaultTheme({super.key, required this.child})
      : colorScheme = null,
        borderRadius = null,
        fontFamily = null,
        secondaryFontFamily = null,
        spacing = null,
        data = HCraftThemeData.defaultTheme;

  /// Creates an HCraftTheme with the dark theme.
  HCraftTheme.dark({super.key, required this.child})
      : colorScheme = null,
        borderRadius = null,
        fontFamily = null,
        secondaryFontFamily = null,
        spacing = null,
        data = HCraftThemeData.dark;

  /// Creates an HCraftTheme with the ocean theme.
  HCraftTheme.ocean({super.key, required this.child})
      : colorScheme = null,
        borderRadius = null,
        fontFamily = null,
        secondaryFontFamily = null,
        spacing = null,
        data = HCraftThemeData.ocean;

  /// Creates an HCraftTheme with the slate theme.
  HCraftTheme.slate({super.key, required this.child})
      : colorScheme = null,
        borderRadius = null,
        fontFamily = null,
        secondaryFontFamily = null,
        spacing = null,
        data = HCraftThemeData.slate;

  /// Creates an HCraftTheme with the rose theme.
  HCraftTheme.rose({super.key, required this.child})
      : colorScheme = null,
        borderRadius = null,
        fontFamily = null,
        secondaryFontFamily = null,
        spacing = null,
        data = HCraftThemeData.rose;

  /// Retrieves the nearest [HCraftThemeData] from the widget tree.
  static HCraftThemeData of(BuildContext context) {
    final inherited =
        context.dependOnInheritedWidgetOfExactType<_HCraftInheritedTheme>();
    return inherited?.themeData ?? HCraftThemeData();
  }

  HCraftThemeData get _resolvedData {
    if (data != null) return data!;
    return HCraftThemeData(
      colorScheme: colorScheme ?? HCraftColorScheme.defaultScheme,
      borderRadius: borderRadius ?? HCraftRadius.md,
      fontFamily: fontFamily,
      secondaryFontFamily: secondaryFontFamily,
      spacing: spacing ?? HCraftSpacing.comfortable,
    );
  }

  @override
  Widget build(BuildContext context) {
    return _HCraftInheritedTheme(
      themeData: _resolvedData,
      child: child,
    );
  }
}

class _HCraftInheritedTheme extends InheritedWidget {
  final HCraftThemeData themeData;

  const _HCraftInheritedTheme({
    required this.themeData,
    required super.child,
  });

  @override
  bool updateShouldNotify(_HCraftInheritedTheme oldWidget) {
    return themeData != oldWidget.themeData;
  }
}
