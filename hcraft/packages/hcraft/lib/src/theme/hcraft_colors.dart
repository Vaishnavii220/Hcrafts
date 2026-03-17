import 'package:flutter/widgets.dart';

/// HCraft color palette — brand swatches, status colors, and semantic tokens.
///
/// ```dart
/// Container(color: HCraftColors.primary[500]);
/// Container(color: HCraftColors.status.red);
/// Text('Hello', style: TextStyle(color: HCraftColors.text.primary));
/// ```
abstract final class HCraftColors {
  // ─── Brand: Primary (Indigo / Violet) ───────────────────────────

  static const Map<int, Color> primary = {
    100: Color(0xFFF0F0FB),
    200: Color(0xFFC8C4F1),
    300: Color(0xFFA099E7),
    400: Color(0xFF7A6EDB),
    500: Color(0xFF5542CA),
    600: Color(0xFF35268B),
    700: Color(0xFF18104A),
  };

  // ─── Brand: Secondary (Warm Amber / Gold) ───────────────────────

  static const Map<int, Color> secondary = {
    100: Color(0xFFFBDBB4),
    200: Color(0xFFE7AF45),
    300: Color(0xFFB88B35),
    400: Color(0xFF8B6826),
    500: Color(0xFF614718),
    600: Color(0xFF39290A),
    700: Color(0xFF180F02),
  };

  // ─── Brand: Tertiary (Green) ────────────────────────────────────

  static const Map<int, Color> tertiary = {
    100: Color(0xFFCCFDBC),
    200: Color(0xFF79DF43),
    300: Color(0xFF60B434),
    400: Color(0xFF498B26),
    500: Color(0xFF336419),
    600: Color(0xFF1E3F0C),
    700: Color(0xFF0B1E03),
  };

  // ─── Brand: Grey ────────────────────────────────────────────────

  static const Map<int, Color> grey = {
    100: Color(0xFFF1F1F1),
    200: Color(0xFFC9C9CB),
    300: Color(0xFFA2A2A6),
    400: Color(0xFF7C7C83),
    500: Color(0xFF595961),
    600: Color(0xFF38383E),
    700: Color(0xFF1A1A1E),
  };

  // ─── Status Colors ──────────────────────────────────────────────
  //
  // Each status color has a solid (main), light (background tint),
  // a foreground (text on light bg), and a border variant.

  static const status = _HCraftStatusColors();

  // ─── Semantic Tokens ────────────────────────────────────────────

  static const text = _HCraftTextColors();
  static const border = _HCraftBorderColors();
  static const surface = _HCraftSurfaceColors();

  // ─── Primitives ─────────────────────────────────────────────────

  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color transparent = Color(0x00000000);
  static const Color shadow = Color(0x0C000000);
}

// ═══════════════════════════════════════════════════════════════════
// Status colors
// ═══════════════════════════════════════════════════════════════════

class _HCraftStatusColors {
  const _HCraftStatusColors();

  _HCraftStatusSwatch get red => const _HCraftStatusSwatch(
    solid: Color(0xFFDC2626),
    light: Color(0xFFFEE2E2),
    foreground: Color(0xFFDC2626),
    border: Color(0xFFDC2626),
  );

  _HCraftStatusSwatch get amber => const _HCraftStatusSwatch(
    solid: Color(0xFFF59E0B),
    light: Color(0xFFFEF3C7),
    foreground: Color(0xFFF6A922),
    border: Color(0xFFF9C869),
  );

  _HCraftStatusSwatch get teal => const _HCraftStatusSwatch(
    solid: Color(0xFF14B8A6),
    light: Color(0xFFCCFBF1),
    foreground: Color(0xFF14B8A6),
    border: Color(0xFF14B8A6),
  );

  _HCraftStatusSwatch get green => const _HCraftStatusSwatch(
    solid: Color(0xFF22C55E),
    light: Color(0xFFD1FAE5),
    foreground: Color(0xFF59D386),
    border: Color(0xFF38CC6F),
  );

  _HCraftStatusSwatch get blue => const _HCraftStatusSwatch(
    solid: Color(0xFF4589F7),
    light: Color(0xFFDBEAFE),
    foreground: Color(0xFF4589F7),
    border: Color(0xFF4F8FF7),
  );

  _HCraftStatusSwatch get purple => const _HCraftStatusSwatch(
    solid: Color(0xFF9333EA),
    light: Color(0xFFF3E8FF),
    foreground: Color(0xFF9333EA),
    border: Color(0xFF9F49EC),
  );

  _HCraftStatusSwatch get neutral => const _HCraftStatusSwatch(
    solid: Color(0xFF6B7280),
    light: Color(0xFFF3F4F6),
    foreground: Color(0xFF6B7280),
    border: Color(0xFF9CA3AF),
  );

  _HCraftStatusSwatch get designation => const _HCraftStatusSwatch(
    solid: Color(0xFFEEF0FD),
    light: Color(0xFFEEF0FD),
    foreground: Color(0xFF1D378D),
    border: Color(0xFFEEF0FD),
  );
}

/// A single status color with solid, light, foreground, and border variants.
class _HCraftStatusSwatch {
  /// Main solid color (used as background in solid badges, etc).
  final Color solid;

  /// Light tinted background for outlined/soft variants.
  final Color light;

  /// Text color on the light background.
  final Color foreground;

  /// Border color for outlined variants.
  final Color border;

  const _HCraftStatusSwatch({
    required this.solid,
    required this.light,
    required this.foreground,
    required this.border,
  });
}

// ═══════════════════════════════════════════════════════════════════
// Semantic tokens
// ═══════════════════════════════════════════════════════════════════

class _HCraftTextColors {
  const _HCraftTextColors();

  /// Default text — headings, body, labels.
  Color get primary => const Color(0xFF1E1E1E);

  /// Dark text — used in page info, high-contrast labels.
  Color get dark => const Color(0xFF111827);

  /// Near-black text — highest contrast (tabs, nav items).
  Color get ink => const Color(0xFF0E0E0E);

  /// Body text — toasts, notifications, secondary content.
  Color get body => const Color(0xFF3D3D3D);

  /// Subtle label text — card titles, meta info.
  Color get subtle => const Color(0xFF475569);

  /// Navigation/header text — dashboard titles, roles.
  Color get nav => const Color(0xFF475170);

  /// Table header text — column labels.
  Color get tableHeader => const Color(0xFF474747);

  /// Muted/secondary text.
  Color get muted => const Color(0xFF6B7280);

  /// Disabled/placeholder text.
  Color get disabled => const Color(0xFFA2A2A2);
}

class _HCraftBorderColors {
  const _HCraftBorderColors();

  /// Default border (cards, accordion, dividers).
  Color get primary => const Color(0xFFDFDFDF);

  /// Subtle border (checkbox, input fields).
  Color get subtle => const Color(0xFFE6E8F0);
}

class _HCraftSurfaceColors {
  const _HCraftSurfaceColors();

  /// Disabled background.
  Color get disabled => const Color(0xFFF3F3F3);

  /// Disabled checked/active.
  Color get disabledActive => const Color(0xFFAEAEAE);

  /// Disabled input field background.
  Color get disabledInput => const Color(0xFFDADADA);

  /// Hover/light neutral background (pagination, buttons).
  Color get hover => const Color(0xFFEEEEEE);

  /// Active hover — darker variant of primary (pagination active hover).
  Color get activeHover => const Color(0xFF2B1F73);

  /// Muted surface — tab bar background, segmented controls.
  Color get muted => const Color(0xFFECECF0);

  /// Input/search field background.
  Color get input => const Color(0xFFF7F7F7);

  /// Avatar background — dark blue for initials.
  Color get avatar => const Color(0xFF1E3B8A);

  /// Avatar border ring.
  Color get avatarBorder => const Color(0xFF9BAADB);
}
