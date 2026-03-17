import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../theme/hcraft_colors.dart';
import '../../theme/hcraft_theme.dart';

/// A single expandable/collapsible accordion item.
///
/// ```dart
/// HCraftAccordion(
///   title: 'What is your refund policy?',
///   child: Text('We offer a 30-day money-back guarantee.'),
/// )
/// ```
class HCraftAccordion extends StatefulWidget {
  final String title;
  final Widget child;
  final bool initiallyExpanded;
  final ValueChanged<bool>? onExpansionChanged;

  const HCraftAccordion({
    super.key,
    required this.title,
    required this.child,
    this.initiallyExpanded = false,
    this.onExpansionChanged,
  });

  @override
  State<HCraftAccordion> createState() => _HCraftAccordionState();
}

class _HCraftAccordionState extends State<HCraftAccordion>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _expandAnimation;
  late Animation<double> _rotateAnimation;
  late bool _expanded;

  @override
  void initState() {
    super.initState();
    _expanded = widget.initiallyExpanded;
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _expandAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
    _rotateAnimation = Tween<double>(begin: 0, end: math.pi).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
    if (_expanded) _controller.value = 1.0;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() {
      _expanded = !_expanded;
      if (_expanded) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
      widget.onExpansionChanged?.call(_expanded);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = HCraftTheme.of(context);
    final typo = theme.typography;

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: HCraftColors.white,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          width: 1,
          color: HCraftColors.border.primary,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // ── Header ──────────────────────────────────────────────
          GestureDetector(
            onTap: _toggle,
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        widget.title,
                        style: typo.body.semiBold.copyWith(
                          color: HCraftColors.text.primary,
                          height: 1.40,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    _AnimatedBuilder(
                      animation: _rotateAnimation,
                      builder: (context, child) {
                        return Transform.rotate(
                          angle: _rotateAnimation.value,
                          child: child,
                        );
                      },
                      child: SizedBox(
                        width: 20,
                        height: 20,
                        child: CustomPaint(
                          painter: _ChevronDownPainter(
                            color: HCraftColors.text.primary,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // ── Content ─────────────────────────────────────────────
          SizeTransition(
            sizeFactor: _expandAnimation,
            axisAlignment: -1.0,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: double.infinity,
                  height: 1,
                  color: HCraftColors.border.primary,
                ),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.only(
                    top: 12,
                    left: 16,
                    right: 16,
                    bottom: 16,
                  ),
                  child: DefaultTextStyle(
                    style: typo.body.regular.copyWith(
                      color: HCraftColors.text.primary,
                      height: 1.40,
                    ),
                    child: widget.child,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// A group of accordions stacked together.
///
/// ```dart
/// HCraftAccordionGroup(
///   children: [
///     HCraftAccordion(title: 'Question 1', child: Text('Answer 1')),
///     HCraftAccordion(title: 'Question 2', child: Text('Answer 2')),
///   ],
/// )
/// ```
class HCraftAccordionGroup extends StatelessWidget {
  final List<HCraftAccordion> children;
  final double spacing;

  const HCraftAccordionGroup({
    super.key,
    required this.children,
    this.spacing = 8,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < children.length; i++) ...[
          children[i],
          if (i < children.length - 1)
            SizedBox(height: spacing),
        ],
      ],
    );
  }
}

/// Downward chevron icon (▾).
class _ChevronDownPainter extends CustomPainter {
  final Color color;

  _ChevronDownPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path()
      ..moveTo(size.width * 0.25, size.height * 0.35)
      ..lineTo(size.width * 0.5, size.height * 0.65)
      ..lineTo(size.width * 0.75, size.height * 0.35);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _ChevronDownPainter oldDelegate) =>
      color != oldDelegate.color;
}

/// Internal animated builder helper.
class _AnimatedBuilder extends StatelessWidget {
  final Animation<double> animation;
  final Widget Function(BuildContext, Widget?) builder;
  final Widget? child;

  const _AnimatedBuilder({
    required this.animation,
    required this.builder,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: animation,
      builder: (context, child) => builder(context, child),
      child: child,
    );
  }
}
