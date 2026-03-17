import 'package:flutter/widgets.dart';

/// Button variant styles directly derived from perfectly matching the Figma specs.
enum HCraftButtonVariant {
  primary600,
  primary700,
  primary500,
  outline,
  ghost,
}

/// Button size presets from Figma.
enum HCraftButtonSize {
  sm,
  md,
  lg,
}

/// A standard shape-decorated button perfectly matching the Figma design spec.
class HCraftButton extends StatelessWidget {
  /// The text displayed on the button. If null, the button is treated as an icon-only button.
  final String? label;
  
  final HCraftButtonVariant variant;
  final HCraftButtonSize size;
  
  /// Called when the button is pressed. If null, the button is rendered in the disabled state.
  final VoidCallback? onPressed;
  
  /// Forces the disabled visual state.
  final bool disabled;
  
  /// The leading icon, placed before the text. (Matches the left "X" icon in Figma)
  final Widget? prefixIcon;
  
  /// The trailing icon, placed after the text. (Matches the right "X" icon in Figma)
  final Widget? suffixIcon;
  
  /// The single icon for an icon-only button. Must be provided if [label] is null.
  final Widget? icon;

  const HCraftButton({
    super.key,
    this.label,
    this.variant = HCraftButtonVariant.primary600,
    this.size = HCraftButtonSize.md,
    this.onPressed,
    this.disabled = false,
    this.prefixIcon,
    this.suffixIcon,
    this.icon,
  }) : assert(label != null || icon != null, 'Either label or icon must be provided.');

  bool get _isDisabled => disabled || onPressed == null;

  double get _fontSize {
    switch (size) {
      case HCraftButtonSize.sm: return 12;
      case HCraftButtonSize.md: return 14;
      case HCraftButtonSize.lg: return 16;
    }
  }

  double get _lineHeight {
    switch (size) {
      case HCraftButtonSize.sm: return 1.33;
      case HCraftButtonSize.md: return 1.43;
      case HCraftButtonSize.lg: return 1.50;
    }
  }

  // Figma assigns 16x16 to all icons inside labeled buttons regardless of button size.
  double get _iconSizeTextButton => 16;

  // Figma assigns distinct sizes for the single icon inside icon-only buttons.
  double get _iconSizeIconOnly {
    switch (size) {
      case HCraftButtonSize.sm: return 12;
      case HCraftButtonSize.md: return 14;
      case HCraftButtonSize.lg: return 16;
    }
  }

  double get _iconOnlyHeight {
    switch (size) {
      case HCraftButtonSize.sm: return 28;
      case HCraftButtonSize.md: return 32;
      case HCraftButtonSize.lg: return 36;
    }
  }

  Color get _backgroundColor {
    if (_isDisabled) return const Color(0xFFA2A2A6); // grey-300
    switch (variant) {
      case HCraftButtonVariant.primary600: return const Color(0xFF35268B);
      case HCraftButtonVariant.primary700: return const Color(0xFF18104A);
      case HCraftButtonVariant.primary500: return const Color(0xFF5542CA);
      case HCraftButtonVariant.outline: return const Color(0x00000000); // Transparent
      case HCraftButtonVariant.ghost: return const Color(0x00000000);   // Transparent
    }
  }

  Color get _textColor {
    if (_isDisabled) return const Color(0xFFF1F1F1); // grey-100
    switch (variant) {
      case HCraftButtonVariant.outline: return const Color(0xFF83858C);
      case HCraftButtonVariant.ghost: return const Color(0xFF3F4044);
      default: return const Color(0xFFF1F1F1);
    }
  }

  BorderSide get _borderSide {
    if (_isDisabled) return BorderSide.none;
    if (variant == HCraftButtonVariant.outline) {
      return const BorderSide(width: 1, color: Color(0xFF83858C)); // grey-400
    }
    return BorderSide.none;
  }

  @override
  Widget build(BuildContext context) {
    final bool isIconOnly = label == null;

    Widget content;

    if (isIconOnly) {
      content = Container(
        height: _iconOnlyHeight,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: ShapeDecoration(
          color: _backgroundColor,
          shape: RoundedRectangleBorder(
            side: _borderSide,
            borderRadius: BorderRadius.circular(6),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: 10,
          children: [
            SizedBox(
              width: _iconSizeIconOnly,
              height: _iconSizeIconOnly,
              child: _wrapWithIconTheme(icon!, isIconOnly),
            ),
          ],
        ),
      );
    } else {
      content = Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: ShapeDecoration(
          color: _backgroundColor,
          shape: RoundedRectangleBorder(
            side: _borderSide,
            borderRadius: BorderRadius.circular(6),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: 10,
          children: [
            if (prefixIcon != null)
              SizedBox(
                width: _iconSizeTextButton,
                height: _iconSizeTextButton,
                child: _wrapWithIconTheme(prefixIcon!, isIconOnly),
              ),
            Text(
              label!,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: _textColor,
                fontSize: _fontSize,
                fontFamily: 'Inter',
                fontWeight: FontWeight.w500,
                height: _lineHeight,
              ),
            ),
            if (suffixIcon != null)
              SizedBox(
                width: _iconSizeTextButton,
                height: _iconSizeTextButton,
                child: _wrapWithIconTheme(suffixIcon!, isIconOnly),
              ),
          ],
        ),
      );
    }

    return MouseRegion(
      cursor: _isDisabled ? SystemMouseCursors.forbidden : SystemMouseCursors.click,
      child: GestureDetector(
        onTap: _isDisabled ? null : onPressed,
        behavior: HitTestBehavior.opaque,
        child: content,
      ),
    );
  }

  Widget _wrapWithIconTheme(Widget iconWidget, bool isIconOnly) {
    return IconTheme(
      data: IconThemeData(
        color: _textColor,
        size: isIconOnly ? _iconSizeIconOnly : _iconSizeTextButton,
      ),
      child: iconWidget,
    );
  }
}
