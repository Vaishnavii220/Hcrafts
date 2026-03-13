import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../theme/hcraft_theme.dart';
import '../../utils/animated_builder.dart';

/// Progress indicator type.
enum HCraftProgressType {
  linear,
  circular,
}

/// Progress size presets.
enum HCraftProgressSize {
  sm,
  md,
  lg,
}

/// A modern progress indicator — linear bar or circular ring — with smooth
/// animation and indeterminate mode.
class HCraftProgress extends StatefulWidget {
  final double? value;
  final HCraftProgressType type;
  final HCraftProgressSize size;
  final Color? color;
  final Color? trackColor;
  final String? label;
  final bool showPercentage;

  /// When [value] is null, the indicator runs in indeterminate mode.
  const HCraftProgress({
    super.key,
    this.value,
    this.type = HCraftProgressType.linear,
    this.size = HCraftProgressSize.md,
    this.color,
    this.trackColor,
    this.label,
    this.showPercentage = false,
  });

  @override
  State<HCraftProgress> createState() => _HCraftProgressState();
}

class _HCraftProgressState extends State<HCraftProgress>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  bool get _indeterminate => widget.value == null;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    if (_indeterminate) _controller.repeat();
  }

  @override
  void didUpdateWidget(HCraftProgress oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_indeterminate && !_controller.isAnimating) {
      _controller.repeat();
    } else if (!_indeterminate && _controller.isAnimating) {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  double _barHeight() {
    switch (widget.size) {
      case HCraftProgressSize.sm:
        return 4;
      case HCraftProgressSize.md:
        return 6;
      case HCraftProgressSize.lg:
        return 8;
    }
  }

  double _circularSize() {
    switch (widget.size) {
      case HCraftProgressSize.sm:
        return 28;
      case HCraftProgressSize.md:
        return 40;
      case HCraftProgressSize.lg:
        return 56;
    }
  }

  double _strokeWidth() {
    switch (widget.size) {
      case HCraftProgressSize.sm:
        return 3;
      case HCraftProgressSize.md:
        return 4;
      case HCraftProgressSize.lg:
        return 5;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = HCraftTheme.of(context);
    final colors = theme.colorScheme;
    final activeColor = widget.color ?? colors.primary;
    final track = widget.trackColor ?? colors.border.withValues(alpha: 0.4);

    if (widget.type == HCraftProgressType.circular) {
      return _buildCircular(theme, activeColor, track);
    }
    return _buildLinear(theme, activeColor, track);
  }

  Widget _buildLinear(HCraftThemeData theme, Color activeColor, Color track) {
    final colors = theme.colorScheme;
    final height = _barHeight();
    final clampedValue = (widget.value ?? 0).clamp(0.0, 1.0);
    final percentage = (clampedValue * 100).round();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.label != null || widget.showPercentage) ...[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (widget.label != null)
                Text(
                  widget.label!,
                  style: TextStyle(
                    color: colors.text,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    fontFamily: theme.fontFamily,
                    letterSpacing: -0.1,
                    height: 1.2,
                  ),
                ),
              if (widget.showPercentage && !_indeterminate)
                Text(
                  '$percentage%',
                  style: TextStyle(
                    color: colors.textMuted,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    fontFamily: theme.fontFamily,
                    height: 1.2,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
        ],
        ClipRRect(
          borderRadius: BorderRadius.circular(height / 2),
          child: Container(
            height: height,
            color: track,
            child: _indeterminate
                ? HCraftAnimatedBuilder(
                    animation: _controller,
                    builder: (context, _) {
                      return FractionallySizedBox(
                        alignment: Alignment(
                          _controller.value * 3 - 1, // -1 to 2
                          0,
                        ),
                        widthFactor: 0.35,
                        child: Container(
                          decoration: BoxDecoration(
                            color: activeColor,
                            borderRadius: BorderRadius.circular(height / 2),
                          ),
                        ),
                      );
                    },
                  )
                : Align(
                    alignment: Alignment.centerLeft,
                    child: AnimatedFractionallySizedBox(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeOut,
                      widthFactor: clampedValue,
                      child: Container(
                        decoration: BoxDecoration(
                          color: activeColor,
                          borderRadius: BorderRadius.circular(height / 2),
                        ),
                      ),
                    ),
                  ),
          ),
        ),
      ],
    );
  }

  Widget _buildCircular(
      HCraftThemeData theme, Color activeColor, Color track) {
    final dim = _circularSize();
    final stroke = _strokeWidth();
    final clampedValue = (widget.value ?? 0).clamp(0.0, 1.0);
    final percentage = (clampedValue * 100).round();

    Widget ring;

    if (_indeterminate) {
      ring = HCraftAnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          return Transform.rotate(
            angle: _controller.value * 2 * math.pi,
            child: CustomPaint(
              size: Size.square(dim),
              painter: _CircularPainter(
                progress: 0.25,
                activeColor: activeColor,
                trackColor: track,
                strokeWidth: stroke,
              ),
            ),
          );
        },
      );
    } else {
      ring = TweenAnimationBuilder<double>(
        tween: Tween(end: clampedValue),
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
        builder: (context, value, _) {
          return CustomPaint(
            size: Size.square(dim),
            painter: _CircularPainter(
              progress: value,
              activeColor: activeColor,
              trackColor: track,
              strokeWidth: stroke,
            ),
          );
        },
      );
    }

    if (widget.showPercentage && !_indeterminate) {
      return SizedBox(
        width: dim,
        height: dim,
        child: Stack(
          alignment: Alignment.center,
          children: [
            ring,
            Text(
              '$percentage%',
              style: TextStyle(
                color: theme.colorScheme.text,
                fontSize: dim * 0.22,
                fontWeight: FontWeight.w600,
                fontFamily: theme.fontFamily,
                height: 1.0,
              ),
            ),
          ],
        ),
      );
    }

    return ring;
  }
}

/// Draws circular progress arc.
class _CircularPainter extends CustomPainter {
  final double progress;
  final Color activeColor;
  final Color trackColor;
  final double strokeWidth;

  _CircularPainter({
    required this.progress,
    required this.activeColor,
    required this.trackColor,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    // Track.
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = trackColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth,
    );

    // Arc.
    final rect = Rect.fromCircle(center: center, radius: radius);
    canvas.drawArc(
      rect,
      -math.pi / 2,
      progress * 2 * math.pi,
      false,
      Paint()
        ..color = activeColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(_CircularPainter old) =>
      progress != old.progress ||
      activeColor != old.activeColor ||
      trackColor != old.trackColor ||
      strokeWidth != old.strokeWidth;
}

