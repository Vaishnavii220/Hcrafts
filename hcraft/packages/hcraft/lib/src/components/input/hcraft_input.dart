import 'package:flutter/widgets.dart';

import '../../theme/hcraft_colors.dart';
import '../../theme/hcraft_theme.dart';

/// A text input component matching the Figma design spec.
///
/// The visual state is determined automatically by the properties you set:
/// - **Default**: Normal input with white background, no border.
/// - **Disabled**: Set [enabled] to `false` → grey background (#DADADA).
/// - **Error**: Set [errorText] → red border (#DC2626) and red helper text.
/// - **Success**: Set [successText] → green border (#22C55E) and green helper text.
///
/// ```dart
/// HCraftInput(
///   label: 'Email',
///   hintText: 'Enter your email',
///   errorText: isInvalid ? 'Invalid email' : null,
///   successText: isValid ? 'Looks good!' : null,
///   enabled: true,
/// )
/// ```
class HCraftInput extends StatefulWidget {
  /// Label text displayed above the input field.
  final String? label;

  /// Hint/helper text displayed below the input field (grey).
  final String? hintText;

  /// Error text — when set, shows error state (red border + red helper text).
  /// Takes priority over [hintText] and [successText].
  final String? errorText;

  /// Success text — when set, shows success state (green border + green helper text).
  /// Takes priority over [hintText]. Ignored if [errorText] is set.
  final String? successText;

  /// Whether the input is interactive. When false, shows disabled styling.
  final bool enabled;

  /// Optional controller for the text field.
  final TextEditingController? controller;

  /// Called when the text changes.
  final ValueChanged<String>? onChanged;

  /// Called when the user submits (e.g. presses Enter).
  final ValueChanged<String>? onSubmitted;

  /// Optional leading icon widget.
  final Widget? prefixIcon;

  /// Optional trailing icon widget (16×16 from Figma).
  final Widget? suffixIcon;

  /// Whether to obscure the input text (for passwords).
  final bool obscureText;

  /// Keyboard type for the input.
  final TextInputType? keyboardType;

  /// Maximum number of lines.
  final int maxLines;

  /// Whether to autofocus this input.
  final bool autofocus;

  /// Optional focus node.
  final FocusNode? focusNode;

  const HCraftInput({
    super.key,
    this.label,
    this.hintText,
    this.errorText,
    this.successText,
    this.enabled = true,
    this.controller,
    this.onChanged,
    this.onSubmitted,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText = false,
    this.keyboardType,
    this.maxLines = 1,
    this.autofocus = false,
    this.focusNode,
  });

  @override
  State<HCraftInput> createState() => _HCraftInputState();
}

class _HCraftInputState extends State<HCraftInput> {
  late FocusNode _focusNode;
  bool _focused = false;
  bool _obscured = true;

  // ── Computed state helpers ──────────────────────────────────────
  bool get _isDisabled => !widget.enabled;
  bool get _isError => widget.errorText != null;
  bool get _isSuccess => !_isError && widget.successText != null;
  bool get _isPassword => widget.obscureText;

  @override
  void initState() {
    super.initState();
    _focusNode = widget.focusNode ?? FocusNode();
    _focusNode.addListener(_onFocusChange);
  }

  @override
  void didUpdateWidget(HCraftInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.focusNode != oldWidget.focusNode) {
      _focusNode.removeListener(_onFocusChange);
      _focusNode = widget.focusNode ?? FocusNode();
      _focusNode.addListener(_onFocusChange);
    }
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    if (widget.focusNode == null) _focusNode.dispose();
    super.dispose();
  }

  void _onFocusChange() {
    setState(() => _focused = _focusNode.hasFocus);
  }

  // ── Style resolution (Figma spec) ──────────────────────────────

  /// Input field background.
  Color get _background {
    if (_isDisabled) return HCraftColors.surface.disabledInput; // #DADADA
    return HCraftColors.white;
  }

  /// Input field border (null = no border).
  Border? get _border {
    if (_isError) {
      return Border.all(width: 1, color: HCraftColors.status.red.solid);   // #DC2626
    }
    if (_isSuccess) {
      return Border.all(width: 1, color: HCraftColors.status.green.solid); // #22C55E
    }
    // Default & disabled: no border
    return null;
  }

  /// Label text color.
  Color get _labelColor {
    if (_isDisabled) return HCraftColors.grey[300]!; // #A2A2A6
    return HCraftColors.grey[700]!;                  // #1A1A1E
  }

  /// Input text color.
  Color get _textColor {
    if (_isDisabled) return HCraftColors.grey[300]!; // #A2A2A6
    return HCraftColors.grey[700]!;                  // #1A1A1E
  }

  /// Helper text below the input — picks the right text and color.
  String? get _helperText => widget.errorText ?? widget.successText ?? widget.hintText;

  Color get _helperColor {
    if (_isError) return HCraftColors.status.red.solid;    // #DC2626
    if (_isSuccess) return HCraftColors.status.green.solid; // #22C55E
    return HCraftColors.grey[300]!;                         // #A2A2A6
  }

  @override
  Widget build(BuildContext context) {
    final theme = HCraftTheme.of(context);
    final typo = theme.typography;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Label ───────────────────────────────────────────────
        // Figma: Inter 16px w400 h1.50, grey-700 / grey-300 (disabled)
        if (widget.label != null) ...[
          SizedBox(
            width: double.infinity,
            child: Text(
              widget.label!,
              style: typo.body.regular.copyWith(
                color: _labelColor,
                height: 1.50,
              ),
            ),
          ),
          const SizedBox(height: 6), // spacing: 6 from Figma
        ],

        // ── Input field + helper text ───────────────────────────
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Input field
            // Figma: padding h16 v10, borderRadius 6, white/#DADADA bg
            MouseRegion(
              cursor: _isDisabled
                  ? SystemMouseCursors.forbidden
                  : SystemMouseCursors.text,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                curve: Curves.easeOut,
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: _background,
                  borderRadius: BorderRadius.circular(6),
                  border: _border,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Prefix icon (16×16)
                    if (widget.prefixIcon != null) ...[
                      SizedBox(
                        width: 16,
                        height: 16,
                        child: widget.prefixIcon!,
                      ),
                      const SizedBox(width: 8),
                    ],

                    // Text field
                    // Figma: Inter 16px w500 h1.50, grey-700 / grey-300
                    Expanded(
                      child: EditableText(
                        controller:
                            widget.controller ?? TextEditingController(),
                        focusNode: _focusNode,
                        style: typo.body.medium.copyWith(
                          color: _textColor,
                          height: 1.50,
                        ),
                        cursorColor: _isError
                            ? HCraftColors.status.red.solid
                            : HCraftColors.primary[500]!,
                        backgroundCursorColor: HCraftColors.grey[300]!,
                        keyboardType: widget.keyboardType,
                        obscureText: _isPassword && _obscured,
                        maxLines: widget.maxLines,
                        autofocus: widget.autofocus,
                        readOnly: _isDisabled,
                        onChanged: widget.onChanged,
                        onSubmitted: widget.onSubmitted,
                        cursorWidth: 1.5,
                        cursorRadius: const Radius.circular(1),
                        paintCursorAboveText: false,
                        selectionColor:
                            HCraftColors.primary[500]!.withValues(alpha: 0.2),
                      ),
                    ),

                    // Password toggle (16×16)
                    if (_isPassword) ...[
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: () => setState(() => _obscured = !_obscured),
                        child: MouseRegion(
                          cursor: SystemMouseCursors.click,
                          child: SizedBox(
                            width: 16,
                            height: 16,
                            child: _EyeIcon(visible: !_obscured),
                          ),
                        ),
                      ),
                    ]
                    // Suffix icon (16×16)
                    else if (widget.suffixIcon != null) ...[
                      const SizedBox(width: 8),
                      SizedBox(
                        width: 16,
                        height: 16,
                        child: widget.suffixIcon!,
                      ),
                    ],
                  ],
                ),
              ),
            ),

            // Helper text (hint / error / success)
            // Figma: Inter 12px w400 h1.33, padding 4
            if (_helperText != null)
              Padding(
                padding: const EdgeInsets.all(4),
                child: SizedBox(
                  width: double.infinity,
                  child: Text(
                    _helperText!,
                    style: typo.caption.regular.copyWith(
                      color: _helperColor,
                      height: 1.33,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

/// Simple eye icon drawn with CustomPaint (no material dependency).
class _EyeIcon extends StatelessWidget {
  final bool visible;

  const _EyeIcon({required this.visible});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _EyePainter(
        color: HCraftColors.grey[300]!,
        visible: visible,
      ),
    );
  }
}

class _EyePainter extends CustomPainter {
  final Color color;
  final bool visible;

  _EyePainter({required this.color, required this.visible});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.3
      ..strokeCap = StrokeCap.round;

    final cx = size.width / 2;
    final cy = size.height / 2;
    final w = size.width * 0.85;
    final h = size.height * 0.35;

    // Eye outline.
    final path = Path()
      ..moveTo(cx - w / 2, cy)
      ..quadraticBezierTo(cx, cy - h, cx + w / 2, cy)
      ..quadraticBezierTo(cx, cy + h, cx - w / 2, cy);
    canvas.drawPath(path, paint);

    // Pupil.
    canvas.drawCircle(
      Offset(cx, cy),
      size.width * 0.12,
      Paint()
        ..color = color
        ..style = PaintingStyle.fill,
    );

    // Slash line when hidden.
    if (!visible) {
      canvas.drawLine(
        Offset(cx - w * 0.3, cy + h * 0.8),
        Offset(cx + w * 0.3, cy - h * 0.8),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_EyePainter old) =>
      color != old.color || visible != old.visible;
}
