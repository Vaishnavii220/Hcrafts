import 'package:flutter/widgets.dart';

/// Defines the color palette used by all HCraft widgets.
class HCraftColorScheme {
  final Color primary;
  final Color secondary;
  final Color destructive;
  final Color background;
  final Color surface;
  final Color border;
  final Color text;
  final Color textMuted;

  const HCraftColorScheme({
    required this.primary,
    required this.secondary,
    required this.destructive,
    required this.background,
    required this.surface,
    required this.border,
    required this.text,
    required this.textMuted,
  });

  /// Clean, minimal — blue accent, works for most apps.
  static const defaultScheme = HCraftColorScheme(
    primary: Color(0xFF2563EB),
    secondary: Color(0xFF64748B),
    destructive: Color(0xFFEF4444),
    background: Color(0xFFFFFFFF),
    surface: Color(0xFFF9FAFB),
    border: Color(0xFFE5E7EB),
    text: Color(0xFF111827),
    textMuted: Color(0xFF6B7280),
  );

  /// Dark background variant.
  static const dark = HCraftColorScheme(
    primary: Color(0xFF3B82F6),
    secondary: Color(0xFF94A3B8),
    destructive: Color(0xFFF87171),
    background: Color(0xFF0F172A),
    surface: Color(0xFF1E293B),
    border: Color(0xFF334155),
    text: Color(0xFFF8FAFC),
    textMuted: Color(0xFF94A3B8),
  );

  /// Deep blue tones — fintech, productivity.
  static const ocean = HCraftColorScheme(
    primary: Color(0xFF0284C7),
    secondary: Color(0xFF0EA5E9),
    destructive: Color(0xFFEF4444),
    background: Color(0xFF0C1222),
    surface: Color(0xFF162032),
    border: Color(0xFF1E3A5F),
    text: Color(0xFFE0F2FE),
    textMuted: Color(0xFF7DD3FC),
  );

  /// Neutral gray — professional, enterprise.
  static const slate = HCraftColorScheme(
    primary: Color(0xFF475569),
    secondary: Color(0xFF64748B),
    destructive: Color(0xFFDC2626),
    background: Color(0xFFF8FAFC),
    surface: Color(0xFFF1F5F9),
    border: Color(0xFFCBD5E1),
    text: Color(0xFF0F172A),
    textMuted: Color(0xFF64748B),
  );

  /// Warm pink tones — lifestyle, consumer apps.
  static const rose = HCraftColorScheme(
    primary: Color(0xFFE11D48),
    secondary: Color(0xFFFB7185),
    destructive: Color(0xFFBE123C),
    background: Color(0xFFFFF1F2),
    surface: Color(0xFFFFE4E6),
    border: Color(0xFFFECDD3),
    text: Color(0xFF881337),
    textMuted: Color(0xFFF43F5E),
  );

  HCraftColorScheme copyWith({
    Color? primary,
    Color? secondary,
    Color? destructive,
    Color? background,
    Color? surface,
    Color? border,
    Color? text,
    Color? textMuted,
  }) {
    return HCraftColorScheme(
      primary: primary ?? this.primary,
      secondary: secondary ?? this.secondary,
      destructive: destructive ?? this.destructive,
      background: background ?? this.background,
      surface: surface ?? this.surface,
      border: border ?? this.border,
      text: text ?? this.text,
      textMuted: textMuted ?? this.textMuted,
    );
  }
}
