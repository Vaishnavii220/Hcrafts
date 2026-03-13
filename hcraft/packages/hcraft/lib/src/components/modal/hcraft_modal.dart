import 'package:flutter/widgets.dart';

import '../../theme/hcraft_theme.dart';

/// Modal variant styles.
enum HCraftModalVariant {
  /// Standard centered dialog.
  defaultModal,

  /// Confirmation dialog with two actions.
  confirmation,

  /// Fullscreen modal overlay.
  fullscreen,
}

/// A modern modal dialog with backdrop, smooth scale/fade animation, and variant support.
///
/// Use [HCraftModal.show] to display the modal as an overlay.
class HCraftModal extends StatefulWidget {
  final Widget? title;
  final Widget? child;
  final Widget? footer;
  final HCraftModalVariant variant;
  final VoidCallback? onClose;
  final bool barrierDismissible;
  final double? maxWidth;

  const HCraftModal({
    super.key,
    this.title,
    this.child,
    this.footer,
    this.variant = HCraftModalVariant.defaultModal,
    this.onClose,
    this.barrierDismissible = true,
    this.maxWidth,
  });

  /// Shows the modal as an overlay route.
  static void show(
    BuildContext context, {
    Widget? title,
    Widget? child,
    Widget? footer,
    HCraftModalVariant variant = HCraftModalVariant.defaultModal,
    bool barrierDismissible = true,
    double? maxWidth,
  }) {
    Navigator.of(context).push(
      _HCraftModalRoute(
        title: title,
        child: child,
        footer: footer,
        variant: variant,
        barrierDismissible: barrierDismissible,
        maxWidth: maxWidth,
      ),
    );
  }

  @override
  State<HCraftModal> createState() => _HCraftModalState();
}

class _HCraftModalState extends State<HCraftModal> {
  bool _closeHover = false;

  void _dismiss() {
    if (widget.onClose != null) {
      widget.onClose!();
    } else {
      Navigator.of(context).maybePop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = HCraftTheme.of(context);
    final colors = theme.colorScheme;
    final radius = BorderRadius.circular(
      widget.variant == HCraftModalVariant.fullscreen ? 0 : theme.borderRadius,
    );
    final isFullscreen = widget.variant == HCraftModalVariant.fullscreen;
    final modalWidth = isFullscreen
        ? double.infinity
        : (widget.maxWidth ?? 480.0);

    return Container(
      width: isFullscreen ? double.infinity : null,
      height: isFullscreen ? double.infinity : null,
      constraints: isFullscreen
          ? null
          : BoxConstraints(maxWidth: modalWidth),
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: radius,
        boxShadow: isFullscreen
            ? null
            : [
                BoxShadow(
                  color: colors.text.withValues(alpha: 0.12),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
                ),
              ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisSize: isFullscreen ? MainAxisSize.max : MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header.
          if (widget.title != null)
            Container(
              padding: EdgeInsets.fromLTRB(
                theme.spacing.lg,
                theme.spacing.lg,
                theme.spacing.md,
                theme.spacing.md,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: DefaultTextStyle(
                      style: TextStyle(
                        color: colors.text,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        fontFamily: theme.fontFamily,
                        letterSpacing: -0.2,
                        height: 1.3,
                      ),
                      child: widget.title!,
                    ),
                  ),
                  const SizedBox(width: 12),
                  MouseRegion(
                    cursor: SystemMouseCursors.click,
                    onEnter: (_) => setState(() => _closeHover = true),
                    onExit: (_) => setState(() => _closeHover = false),
                    child: GestureDetector(
                      onTap: _dismiss,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 120),
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: _closeHover
                              ? colors.surface
                              : const Color(0x00000000),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: SizedBox(
                          width: 16,
                          height: 16,
                          child: CustomPaint(
                            painter: _ClosePainter(color: colors.textMuted),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

          // Divider.
          if (widget.title != null)
            Container(
              height: 1,
              color: colors.border.withValues(alpha: 0.5),
            ),

          // Body.
          if (widget.child != null)
            isFullscreen
                ? Expanded(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.all(theme.spacing.lg),
                      child: widget.child,
                    ),
                  )
                : Padding(
                    padding: EdgeInsets.all(theme.spacing.lg),
                    child: widget.child,
                  ),

          // Footer.
          if (widget.footer != null) ...[
            Container(
              height: 1,
              color: colors.border.withValues(alpha: 0.5),
            ),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: theme.spacing.lg,
                vertical: theme.spacing.md,
              ),
              color: colors.surface.withValues(alpha: 0.4),
              child: widget.footer,
            ),
          ],
        ],
      ),
    );
  }
}

/// Custom route that renders a modal with backdrop fade + content scale/fade.
class _HCraftModalRoute extends ModalRoute<void> {
  final Widget? title;
  final Widget? child;
  final Widget? footer;
  final HCraftModalVariant variant;
  final double? maxWidth;

  _HCraftModalRoute({
    this.title,
    this.child,
    this.footer,
    this.variant = HCraftModalVariant.defaultModal,
    bool barrierDismissible = true,
    this.maxWidth,
  }) : _barrierDismissible = barrierDismissible;

  final bool _barrierDismissible;

  @override
  bool get barrierDismissible => _barrierDismissible;

  @override
  Color? get barrierColor => const Color(0x00000000);

  @override
  String? get barrierLabel => 'Dismiss';

  @override
  bool get opaque => false;

  @override
  bool get maintainState => true;

  @override
  Duration get transitionDuration => const Duration(milliseconds: 250);

  @override
  Duration get reverseTransitionDuration => const Duration(milliseconds: 200);

  @override
  Widget buildPage(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
  ) {
    return const SizedBox.shrink();
  }

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    final curvedAnimation = CurvedAnimation(
      parent: animation,
      curve: Curves.easeOut,
      reverseCurve: Curves.easeIn,
    );

    final isFullscreen = variant == HCraftModalVariant.fullscreen;

    return FadeTransition(
      opacity: curvedAnimation,
      child: GestureDetector(
        onTap: barrierDismissible ? () => Navigator.of(context).pop() : null,
        child: Container(
          color: const Color(0xFF000000).withValues(alpha: 0.4),
          alignment: isFullscreen ? Alignment.topLeft : Alignment.center,
          padding: isFullscreen
              ? EdgeInsets.zero
              : const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
          child: GestureDetector(
            onTap: () {}, // Absorb taps on modal body.
            child: isFullscreen
                ? HCraftModal(
                    title: title,
                    footer: footer,
                    variant: variant,
                    maxWidth: maxWidth,
                    child: this.child,
                  )
                : ScaleTransition(
                    scale: Tween<double>(begin: 0.95, end: 1.0)
                        .animate(curvedAnimation),
                    child: HCraftModal(
                      title: title,
                      footer: footer,
                      variant: variant,
                      maxWidth: maxWidth,
                      child: this.child,
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}

/// Draws X close icon.
class _ClosePainter extends CustomPainter {
  final Color color;

  _ClosePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;

    final m = size.width * 0.15;
    canvas.drawLine(
        Offset(m, m), Offset(size.width - m, size.height - m), paint);
    canvas.drawLine(
        Offset(size.width - m, m), Offset(m, size.height - m), paint);
  }

  @override
  bool shouldRepaint(_ClosePainter old) => color != old.color;
}
