import 'package:flutter/widgets.dart';

import '../../theme/hcraft_theme.dart';
import '../../theme/hcraft_color_scheme.dart';

/// Input variant styles.
enum HCraftInputVariant {
  /// Standard input.
  defaultInput,

  /// Cannot be edited.
  disabled,

  /// Shows error state with red border.
  error,

  /// Obscures text for passwords.
  password,
}

/// A sleek text input with focus animation, variants, and optional icon support.
class HCraftInput extends StatefulWidget {
  final String? placeholder;
  final String? label;
  final String? errorText;
  final HCraftInputVariant variant;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool obscureText;
  final TextInputType? keyboardType;
  final int maxLines;
  final bool autofocus;
  final FocusNode? focusNode;

  const HCraftInput({
    super.key,
    this.placeholder,
    this.label,
    this.errorText,
    this.variant = HCraftInputVariant.defaultInput,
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
  bool _hovering = false;
  bool _obscured = true;

  bool get _isPassword =>
      widget.variant == HCraftInputVariant.password || widget.obscureText;
  bool get _isDisabled => widget.variant == HCraftInputVariant.disabled;
  bool get _isError =>
      widget.variant == HCraftInputVariant.error || widget.errorText != null;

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

  Color _borderColor(HCraftColorScheme colors) {
    if (_isError) return colors.destructive;
    if (_focused) return colors.primary;
    if (_hovering && !_isDisabled) return _darken(colors.border, 0.06);
    return colors.border;
  }

  Color _darken(Color color, double amount) {
    final hsl = HSLColor.fromColor(color);
    return hsl
        .withLightness((hsl.lightness - amount).clamp(0.0, 1.0))
        .toColor();
  }

  @override
  Widget build(BuildContext context) {
    final theme = HCraftTheme.of(context);
    final colors = theme.colorScheme;
    final radius = BorderRadius.circular(theme.borderRadius);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Label.
        if (widget.label != null) ...[
          Text(
            widget.label!,
            style: TextStyle(
              color: _isError ? colors.destructive : colors.text,
              fontSize: 13,
              fontWeight: FontWeight.w500,
              fontFamily: theme.fontFamily,
              letterSpacing: -0.1,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 6),
        ],

        // Input field.
        MouseRegion(
          cursor: _isDisabled
              ? SystemMouseCursors.forbidden
              : SystemMouseCursors.text,
          onEnter: (_) => setState(() => _hovering = true),
          onExit: (_) => setState(() => _hovering = false),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            curve: Curves.easeOut,
            decoration: BoxDecoration(
              color: _isDisabled
                  ? colors.surface
                  : colors.background,
              borderRadius: radius,
              border: Border.all(
                color: _borderColor(colors),
                width: _focused ? 1.5 : 1.0,
              ),
              boxShadow: _focused && !_isError
                  ? [
                      BoxShadow(
                        color: colors.primary.withValues(alpha: 0.1),
                        blurRadius: 0,
                        spreadRadius: 3,
                      ),
                    ]
                  : _focused && _isError
                      ? [
                          BoxShadow(
                            color: colors.destructive.withValues(alpha: 0.1),
                            blurRadius: 0,
                            spreadRadius: 3,
                          ),
                        ]
                      : null,
            ),
            child: Row(
              children: [
                // Prefix icon.
                if (widget.prefixIcon != null)
                  Padding(
                    padding: const EdgeInsets.only(left: 12),
                    child: _IconWrapper(
                      color: colors.textMuted,
                      size: 16,
                      child: widget.prefixIcon!,
                    ),
                  ),

                // Text field.
                Expanded(
                  child: EditableText(
                    controller:
                        widget.controller ?? TextEditingController(),
                    focusNode: _focusNode,
                    style: TextStyle(
                      color: _isDisabled ? colors.textMuted : colors.text,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      fontFamily: theme.fontFamily,
                      letterSpacing: -0.1,
                      height: 1.5,
                    ),
                    cursorColor: _isError ? colors.destructive : colors.primary,
                    backgroundCursorColor: colors.border,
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
                    selectionColor: colors.primary.withValues(alpha: 0.2),
                  ),
                ),

                // Password toggle or suffix icon.
                if (_isPassword)
                  GestureDetector(
                    onTap: () => setState(() => _obscured = !_obscured),
                    child: Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: MouseRegion(
                        cursor: SystemMouseCursors.click,
                        child: _IconWrapper(
                          color: colors.textMuted,
                          size: 16,
                          child: _EyeIcon(visible: !_obscured),
                        ),
                      ),
                    ),
                  )
                else if (widget.suffixIcon != null)
                  Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: _IconWrapper(
                      color: colors.textMuted,
                      size: 16,
                      child: widget.suffixIcon!,
                    ),
                  ),
              ],
            ),
          ),
        ),

        // Error text.
        if (widget.errorText != null) ...[
          const SizedBox(height: 6),
          Text(
            widget.errorText!,
            style: TextStyle(
              color: colors.destructive,
              fontSize: 12,
              fontWeight: FontWeight.w400,
              fontFamily: theme.fontFamily,
              height: 1.3,
            ),
          ),
        ],
      ],
    );
  }
}

/// Wraps an icon widget with color and size.
class _IconWrapper extends StatelessWidget {
  final Color color;
  final double size;
  final Widget child;

  const _IconWrapper({
    required this.color,
    required this.size,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: child,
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
        color: const Color(0xFF6B7280),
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
