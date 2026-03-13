import 'package:flutter/widgets.dart';

import '../../theme/hcraft_theme.dart';
import '../../utils/animated_builder.dart';

/// Skeleton shape presets.
enum HCraftSkeletonVariant {
  /// Single line of text.
  text,

  /// Rectangular card placeholder.
  card,

  /// Circular avatar placeholder.
  avatar,

  /// Multiple rows simulating a list.
  list,
}

/// A shimmering placeholder skeleton with shape variants for loading states.
class HCraftSkeleton extends StatefulWidget {
  final HCraftSkeletonVariant variant;
  final double? width;
  final double? height;
  final double? borderRadius;
  final int lines;
  final bool animate;

  const HCraftSkeleton({
    super.key,
    this.variant = HCraftSkeletonVariant.text,
    this.width,
    this.height,
    this.borderRadius,
    this.lines = 3,
    this.animate = true,
  });

  /// Single text line skeleton.
  const HCraftSkeleton.text({
    super.key,
    this.width,
    this.height = 14,
    this.animate = true,
  })  : variant = HCraftSkeletonVariant.text,
        borderRadius = 4,
        lines = 1;

  /// Card-shaped skeleton.
  const HCraftSkeleton.card({
    super.key,
    this.width,
    this.height = 160,
    this.borderRadius,
    this.animate = true,
  })  : variant = HCraftSkeletonVariant.card,
        lines = 1;

  /// Circular avatar skeleton.
  const HCraftSkeleton.avatar({
    super.key,
    double size = 40,
    this.animate = true,
  })  : variant = HCraftSkeletonVariant.avatar,
        width = size,
        height = size,
        borderRadius = null,
        lines = 1;

  /// Multi-line list skeleton.
  const HCraftSkeleton.list({
    super.key,
    this.lines = 3,
    this.width,
    this.animate = true,
  })  : variant = HCraftSkeletonVariant.list,
        height = null,
        borderRadius = 4;

  @override
  State<HCraftSkeleton> createState() => _HCraftSkeletonState();
}

class _HCraftSkeletonState extends State<HCraftSkeleton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _shimmer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _shimmer = Tween<double>(begin: -1.0, end: 2.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
    if (widget.animate) _controller.repeat();
  }

  @override
  void didUpdateWidget(HCraftSkeleton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.animate && !_controller.isAnimating) {
      _controller.repeat();
    } else if (!widget.animate && _controller.isAnimating) {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    switch (widget.variant) {
      case HCraftSkeletonVariant.text:
        return _buildBlock();
      case HCraftSkeletonVariant.card:
        return _buildCard();
      case HCraftSkeletonVariant.avatar:
        return _buildAvatar();
      case HCraftSkeletonVariant.list:
        return _buildList();
    }
  }

  Widget _buildBlock() {
    return _ShimmerBlock(
      shimmer: _shimmer,
      width: widget.width ?? double.infinity,
      height: widget.height ?? 14,
      borderRadius: widget.borderRadius ?? 4,
    );
  }

  Widget _buildCard() {
    final theme = HCraftTheme.of(context);
    final radius = widget.borderRadius ?? theme.borderRadius;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Image area.
        _ShimmerBlock(
          shimmer: _shimmer,
          width: widget.width ?? double.infinity,
          height: widget.height ?? 160,
          borderRadius: radius,
        ),
        const SizedBox(height: 12),
        // Title line.
        _ShimmerBlock(
          shimmer: _shimmer,
          width: (widget.width ?? 300) * 0.6,
          height: 16,
          borderRadius: 4,
        ),
        const SizedBox(height: 8),
        // Subtitle line.
        _ShimmerBlock(
          shimmer: _shimmer,
          width: (widget.width ?? 300) * 0.4,
          height: 12,
          borderRadius: 4,
        ),
      ],
    );
  }

  Widget _buildAvatar() {
    final size = widget.width ?? 40;
    return _ShimmerBlock(
      shimmer: _shimmer,
      width: size,
      height: size,
      borderRadius: size / 2,
    );
  }

  Widget _buildList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: List.generate(widget.lines, (index) {
        // Vary widths for a natural look.
        final widthFactors = [1.0, 0.85, 0.7, 0.9, 0.6];
        final factor = widthFactors[index % widthFactors.length];

        return Padding(
          padding: EdgeInsets.only(bottom: index < widget.lines - 1 ? 10 : 0),
          child: Row(
            children: [
              // Avatar circle on first row.
              if (index == 0) ...[
                _ShimmerBlock(
                  shimmer: _shimmer,
                  width: 32,
                  height: 32,
                  borderRadius: 16,
                ),
                const SizedBox(width: 12),
              ] else
                const SizedBox(width: 44),

              Expanded(
                child: _ShimmerBlock(
                  shimmer: _shimmer,
                  width: double.infinity,
                  height: index == 0 ? 14 : 12,
                  borderRadius: widget.borderRadius ?? 4,
                  widthFactor: factor,
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}

/// A single shimmer-animated block.
class _ShimmerBlock extends StatelessWidget {
  final Animation<double> shimmer;
  final double width;
  final double height;
  final double borderRadius;
  final double widthFactor;

  const _ShimmerBlock({
    required this.shimmer,
    required this.width,
    required this.height,
    required this.borderRadius,
    this.widthFactor = 1.0,
  });

  @override
  Widget build(BuildContext context) {
    final theme = HCraftTheme.of(context);
    final colors = theme.colorScheme;
    final baseColor = colors.surface;
    final highlightColor = colors.border.withValues(alpha: 0.3);

    return HCraftAnimatedBuilder(
      animation: shimmer,
      builder: (context, child) {
        return FractionallySizedBox(
          alignment: Alignment.centerLeft,
          widthFactor: widthFactor,
          child: Container(
            width: width,
            height: height,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(borderRadius),
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  baseColor,
                  highlightColor,
                  baseColor,
                ],
                stops: [
                  (shimmer.value - 0.3).clamp(0.0, 1.0),
                  shimmer.value.clamp(0.0, 1.0),
                  (shimmer.value + 0.3).clamp(0.0, 1.0),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

