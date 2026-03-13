import 'package:flutter/widgets.dart';

import '../../theme/hcraft_theme.dart';
import '../../theme/hcraft_color_scheme.dart';
import '../../utils/animated_builder.dart';

/// Button variant styles.
enum HCraftButtonVariant {
  primary,
  secondary,
  outline,
  ghost,
  destructive,
}

/// Button size presets.
enum HCraftButtonSize {
  sm,
  md,
  lg,
}

/// A sleek, modern button with variant support and smooth press animation.
class HCraftButton extends StatefulWidget {
  final String label;
  final HCraftButtonVariant variant;
  final HCraftButtonSize size;
  final VoidCallback? onPressed;
  final bool loading;
  final bool disabled;
  final Widget? icon;
  final double? width;

  const HCraftButton({
    super.key,
    required this.label,
    this.variant = HCraftButtonVariant.primary,
    this.size = HCraftButtonSize.md,
    this.onPressed,
    this.loading = false,
    this.disabled = false,
    this.icon,
    this.width,
  });

  @override
  State<HCraftButton> createState() => _HCraftButtonState();
}

class _HCraftButtonState extends State<HCraftButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  bool _hovering = false;
  bool _pressing = false;

  bool get _enabled => !widget.disabled && !widget.loading;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.97).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTapDown(TapDownDetails _) {
    if (!_enabled) return;
    setState(() => _pressing = true);
    _controller.forward();
  }

  void _handleTapUp(TapUpDetails _) {
    if (!_enabled) return;
    setState(() => _pressing = false);
    _controller.reverse();
  }

  void _handleTapCancel() {
    if (!_enabled) return;
    setState(() => _pressing = false);
    _controller.reverse();
  }

  EdgeInsets _padding() {
    switch (widget.size) {
      case HCraftButtonSize.sm:
        return const EdgeInsets.symmetric(horizontal: 14, vertical: 8);
      case HCraftButtonSize.md:
        return const EdgeInsets.symmetric(horizontal: 20, vertical: 12);
      case HCraftButtonSize.lg:
        return const EdgeInsets.symmetric(horizontal: 28, vertical: 16);
    }
  }

  double _fontSize() {
    switch (widget.size) {
      case HCraftButtonSize.sm:
        return 13;
      case HCraftButtonSize.md:
        return 14;
      case HCraftButtonSize.lg:
        return 16;
    }
  }

  double _iconSize() {
    switch (widget.size) {
      case HCraftButtonSize.sm:
        return 14;
      case HCraftButtonSize.md:
        return 16;
      case HCraftButtonSize.lg:
        return 18;
    }
  }

  _ButtonStyle _resolveStyle(HCraftColorScheme colors) {
    switch (widget.variant) {
      case HCraftButtonVariant.primary:
        return _ButtonStyle(
          background: colors.primary,
          foreground: const Color(0xFFFFFFFF),
          border: colors.primary,
          hoverBackground: _darken(colors.primary, 0.08),
        );
      case HCraftButtonVariant.secondary:
        return _ButtonStyle(
          background: colors.surface,
          foreground: colors.text,
          border: colors.border,
          hoverBackground: _darken(colors.surface, 0.04),
        );
      case HCraftButtonVariant.outline:
        return _ButtonStyle(
          background: const Color(0x00000000),
          foreground: colors.text,
          border: colors.border,
          hoverBackground: colors.surface,
        );
      case HCraftButtonVariant.ghost:
        return _ButtonStyle(
          background: const Color(0x00000000),
          foreground: colors.text,
          border: const Color(0x00000000),
          hoverBackground: colors.surface,
        );
      case HCraftButtonVariant.destructive:
        return _ButtonStyle(
          background: colors.destructive,
          foreground: const Color(0xFFFFFFFF),
          border: colors.destructive,
          hoverBackground: _darken(colors.destructive, 0.08),
        );
    }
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
    final style = _resolveStyle(theme.colorScheme);
    final radius = BorderRadius.circular(theme.borderRadius);
    final opacity = _enabled ? 1.0 : 0.5;

    final bg = _hovering && _enabled ? style.hoverBackground : style.background;
    final showBorder = widget.variant == HCraftButtonVariant.outline ||
        widget.variant == HCraftButtonVariant.secondary;

    return HCraftAnimatedBuilder(
      animation: _scaleAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: child,
        );
      },
      child: MouseRegion(
        cursor:
            _enabled ? SystemMouseCursors.click : SystemMouseCursors.forbidden,
        onEnter: (_) => setState(() => _hovering = true),
        onExit: (_) => setState(() => _hovering = false),
        child: GestureDetector(
          onTapDown: _handleTapDown,
          onTapUp: _handleTapUp,
          onTapCancel: _handleTapCancel,
          onTap: _enabled ? widget.onPressed : null,
          child: AnimatedOpacity(
            opacity: opacity,
            duration: const Duration(milliseconds: 150),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              curve: Curves.easeOut,
              width: widget.width,
              padding: _padding(),
              decoration: BoxDecoration(
                color: bg,
                borderRadius: radius,
                border: showBorder
                    ? Border.all(color: style.border, width: 1.0)
                    : null,
                boxShadow: (widget.variant == HCraftButtonVariant.primary ||
                            widget.variant ==
                                HCraftButtonVariant.destructive) &&
                        _enabled
                    ? [
                        BoxShadow(
                          color: bg.withValues(alpha: 0.25),
                          blurRadius: _pressing ? 4 : 8,
                          offset: Offset(0, _pressing ? 1 : 2),
                        ),
                      ]
                    : null,
              ),
              child: Row(
                mainAxisSize:
                    widget.width != null ? MainAxisSize.max : MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (widget.loading) ...[
                    _LoadingSpinner(
                      color: style.foreground,
                      size: _iconSize(),
                    ),
                    const SizedBox(width: 8),
                  ] else if (widget.icon != null) ...[
                    IconTheme(
                      data: IconThemeData(
                        color: style.foreground,
                        size: _iconSize(),
                      ),
                      child: widget.icon!,
                    ),
                    const SizedBox(width: 8),
                  ],
                  Text(
                    widget.loading ? 'Loading...' : widget.label,
                    style: TextStyle(
                      color: style.foreground,
                      fontSize: _fontSize(),
                      fontWeight: FontWeight.w500,
                      fontFamily: theme.fontFamily,
                      letterSpacing: -0.1,
                      height: 1.2,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ButtonStyle {
  final Color background;
  final Color foreground;
  final Color border;
  final Color hoverBackground;

  const _ButtonStyle({
    required this.background,
    required this.foreground,
    required this.border,
    required this.hoverBackground,
  });
}

/// Minimal animated loading spinner.
class _LoadingSpinner extends StatefulWidget {
  final Color color;
  final double size;

  const _LoadingSpinner({required this.color, required this.size});

  @override
  State<_LoadingSpinner> createState() => _LoadingSpinnerState();
}

class _LoadingSpinnerState extends State<_LoadingSpinner>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return HCraftAnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return Transform.rotate(
          angle: _controller.value * 2 * 3.14159265,
          child: CustomPaint(
            size: Size.square(widget.size),
            painter: _SpinnerPainter(color: widget.color),
          ),
        );
      },
    );
  }
}

class _SpinnerPainter extends CustomPainter {
  final Color color;

  _SpinnerPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final strokeWidth = size.width * 0.15;
    final radius = (size.width - strokeWidth) / 2;
    final center = Offset(size.width / 2, size.height / 2);

    // Track (faint).
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = color.withValues(alpha: 0.2)
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth,
    );

    // Arc (visible).
    final rect = Rect.fromCircle(center: center, radius: radius);
    canvas.drawArc(
      rect,
      -1.5708, // -pi/2
      2.0944, // 2*pi/3 (120 degrees)
      false,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(_SpinnerPainter oldDelegate) =>
      color != oldDelegate.color;
}

/// Provides icon theme to subtree (minimal, no material dependency).
class IconTheme extends InheritedWidget {
  final IconThemeData data;

  const IconTheme({
    super.key,
    required this.data,
    required super.child,
  });

  static IconThemeData of(BuildContext context) {
    final theme = context.dependOnInheritedWidgetOfExactType<IconTheme>();
    return theme?.data ?? const IconThemeData();
  }

  @override
  bool updateShouldNotify(IconTheme oldWidget) => data != oldWidget.data;
}

class IconThemeData {
  final Color? color;
  final double? size;

  const IconThemeData({this.color, this.size});
}
