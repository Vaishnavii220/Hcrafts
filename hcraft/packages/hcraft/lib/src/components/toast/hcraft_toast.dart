import 'package:flutter/widgets.dart';

import '../../theme/hcraft_theme.dart';

/// Toast variant styles.
enum HCraftToastVariant {
  success,
  error,
  info,
  warning,
}

/// Position where the toast appears.
enum HCraftToastPosition {
  topRight,
  topCenter,
  topLeft,
  bottomRight,
  bottomCenter,
  bottomLeft,
}

/// Configuration for a single toast notification.
class HCraftToastData {
  final String message;
  final String? description;
  final HCraftToastVariant variant;
  final Duration duration;
  final Widget? action;

  const HCraftToastData({
    required this.message,
    this.description,
    this.variant = HCraftToastVariant.info,
    this.duration = const Duration(seconds: 4),
    this.action,
  });
}

/// Global toast manager. Wrap your app with [HCraftToastOverlay] and use
/// [HCraftToast.show] to display toasts.
class HCraftToast {
  static final _key = GlobalKey<_HCraftToastOverlayState>();

  /// Shows a toast notification.
  static void show(
    BuildContext context, {
    required String message,
    String? description,
    HCraftToastVariant variant = HCraftToastVariant.info,
    Duration duration = const Duration(seconds: 4),
    Widget? action,
  }) {
    _key.currentState?._addToast(HCraftToastData(
      message: message,
      description: description,
      variant: variant,
      duration: duration,
      action: action,
    ));
  }

  /// The global key used by [HCraftToastOverlay].
  static GlobalKey<State<HCraftToastOverlay>> get overlayKey =>
      _key as GlobalKey<State<HCraftToastOverlay>>;
}

/// Overlay widget that renders toast notifications. Place at the root of your app.
///
/// ```dart
/// HCraftToastOverlay(
///   key: HCraftToast.overlayKey,
///   child: MyApp(),
/// )
/// ```
class HCraftToastOverlay extends StatefulWidget {
  final Widget child;
  final HCraftToastPosition position;

  const HCraftToastOverlay({
    super.key,
    required this.child,
    this.position = HCraftToastPosition.topRight,
  });

  @override
  State<HCraftToastOverlay> createState() => _HCraftToastOverlayState();
}

class _HCraftToastOverlayState extends State<HCraftToastOverlay> {
  final List<_ToastEntry> _toasts = [];
  int _idCounter = 0;

  void _addToast(HCraftToastData data) {
    final id = _idCounter++;
    final entry = _ToastEntry(id: id, data: data);
    setState(() => _toasts.add(entry));

    Future.delayed(data.duration, () {
      _removeToast(id);
    });
  }

  void _removeToast(int id) {
    setState(() {
      _toasts.removeWhere((t) => t.id == id);
    });
  }

  Alignment _resolveAlignment() {
    switch (widget.position) {
      case HCraftToastPosition.topRight:
        return Alignment.topRight;
      case HCraftToastPosition.topCenter:
        return Alignment.topCenter;
      case HCraftToastPosition.topLeft:
        return Alignment.topLeft;
      case HCraftToastPosition.bottomRight:
        return Alignment.bottomRight;
      case HCraftToastPosition.bottomCenter:
        return Alignment.bottomCenter;
      case HCraftToastPosition.bottomLeft:
        return Alignment.bottomLeft;
    }
  }

  bool get _isBottom =>
      widget.position == HCraftToastPosition.bottomRight ||
      widget.position == HCraftToastPosition.bottomCenter ||
      widget.position == HCraftToastPosition.bottomLeft;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Stack(
        children: [
          widget.child,
          // Toast stack.
          Positioned.fill(
            child: IgnorePointer(
              ignoring: _toasts.isEmpty,
              child: Align(
                alignment: _resolveAlignment(),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    verticalDirection:
                        _isBottom ? VerticalDirection.up : VerticalDirection.down,
                    children: _toasts.map((entry) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: _HCraftToastWidget(
                          key: ValueKey(entry.id),
                          data: entry.data,
                          onDismiss: () => _removeToast(entry.id),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ToastEntry {
  final int id;
  final HCraftToastData data;

  _ToastEntry({required this.id, required this.data});
}

/// Individual toast widget with enter/exit animation.
class _HCraftToastWidget extends StatefulWidget {
  final HCraftToastData data;
  final VoidCallback onDismiss;

  const _HCraftToastWidget({
    super.key,
    required this.data,
    required this.onDismiss,
  });

  @override
  State<_HCraftToastWidget> createState() => _HCraftToastWidgetState();
}

class _HCraftToastWidgetState extends State<_HCraftToastWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  bool _dismissHover = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0.3, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _dismiss() async {
    await _controller.reverse();
    widget.onDismiss();
  }

  _ToastStyle _resolveStyle() {
    switch (widget.data.variant) {
      case HCraftToastVariant.success:
        return const _ToastStyle(
          accent: Color(0xFF22C55E),
          background: Color(0xFFFFFFFF),
          icon: _ToastIconType.success,
        );
      case HCraftToastVariant.error:
        return const _ToastStyle(
          accent: Color(0xFFEF4444),
          background: Color(0xFFFFFFFF),
          icon: _ToastIconType.error,
        );
      case HCraftToastVariant.info:
        return const _ToastStyle(
          accent: Color(0xFF3B82F6),
          background: Color(0xFFFFFFFF),
          icon: _ToastIconType.info,
        );
      case HCraftToastVariant.warning:
        return const _ToastStyle(
          accent: Color(0xFFF59E0B),
          background: Color(0xFFFFFFFF),
          icon: _ToastIconType.warning,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = HCraftTheme.of(context);
    final colors = theme.colorScheme;
    final style = _resolveStyle();
    final radius = BorderRadius.circular(theme.borderRadius);

    return SlideTransition(
      position: _slideAnimation,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: Container(
          width: 360,
          decoration: BoxDecoration(
            color: style.background,
            borderRadius: radius,
            border: Border.all(
              color: colors.border.withValues(alpha: 0.6),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: colors.text.withValues(alpha: 0.08),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Accent bar.
              Container(
                width: 4,
                constraints: const BoxConstraints(minHeight: 56),
                color: style.accent,
              ),

              // Icon.
              Padding(
                padding: const EdgeInsets.only(left: 12, top: 14),
                child: SizedBox(
                  width: 18,
                  height: 18,
                  child: CustomPaint(
                    painter: _ToastIconPainter(
                      type: style.icon,
                      color: style.accent,
                    ),
                  ),
                ),
              ),

              // Content.
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(10, 12, 8, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        widget.data.message,
                        style: TextStyle(
                          color: colors.text,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          fontFamily: theme.fontFamily,
                          letterSpacing: -0.1,
                          height: 1.3,
                        ),
                      ),
                      if (widget.data.description != null) ...[
                        const SizedBox(height: 2),
                        Text(
                          widget.data.description!,
                          style: TextStyle(
                            color: colors.textMuted,
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            fontFamily: theme.fontFamily,
                            height: 1.35,
                          ),
                        ),
                      ],
                      if (widget.data.action != null) ...[
                        const SizedBox(height: 8),
                        widget.data.action!,
                      ],
                    ],
                  ),
                ),
              ),

              // Close button.
              Padding(
                padding: const EdgeInsets.only(top: 8, right: 8),
                child: MouseRegion(
                  cursor: SystemMouseCursors.click,
                  onEnter: (_) => setState(() => _dismissHover = true),
                  onExit: (_) => setState(() => _dismissHover = false),
                  child: GestureDetector(
                    onTap: _dismiss,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 120),
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: _dismissHover
                            ? colors.surface
                            : const Color(0x00000000),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: SizedBox(
                        width: 12,
                        height: 12,
                        child: CustomPaint(
                          painter: _CloseIconPainter(
                            color: colors.textMuted,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ToastStyle {
  final Color accent;
  final Color background;
  final _ToastIconType icon;

  const _ToastStyle({
    required this.accent,
    required this.background,
    required this.icon,
  });
}

enum _ToastIconType { success, error, info, warning }

/// Draws toast variant icons.
class _ToastIconPainter extends CustomPainter {
  final _ToastIconType type;
  final Color color;

  _ToastIconPainter({required this.type, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;

    final cx = size.width / 2;
    final cy = size.height / 2;
    final r = size.width * 0.45;

    canvas.drawCircle(Offset(cx, cy), r, paint);

    final fill = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    switch (type) {
      case _ToastIconType.success:
        final path = Path()
          ..moveTo(cx - r * 0.35, cy)
          ..lineTo(cx - r * 0.05, cy + r * 0.35)
          ..lineTo(cx + r * 0.4, cy - r * 0.25);
        canvas.drawPath(path, paint);
        break;
      case _ToastIconType.error:
        final d = r * 0.3;
        canvas.drawLine(Offset(cx - d, cy - d), Offset(cx + d, cy + d), paint);
        canvas.drawLine(Offset(cx + d, cy - d), Offset(cx - d, cy + d), paint);
        break;
      case _ToastIconType.info:
        canvas.drawCircle(Offset(cx, cy - r * 0.35), 1.2, fill);
        canvas.drawLine(
          Offset(cx, cy - r * 0.05),
          Offset(cx, cy + r * 0.5),
          paint,
        );
        break;
      case _ToastIconType.warning:
        canvas.drawLine(
          Offset(cx, cy - r * 0.4),
          Offset(cx, cy + r * 0.1),
          paint,
        );
        canvas.drawCircle(Offset(cx, cy + r * 0.4), 1.2, fill);
        break;
    }
  }

  @override
  bool shouldRepaint(_ToastIconPainter old) =>
      type != old.type || color != old.color;
}

/// Draws X close icon.
class _CloseIconPainter extends CustomPainter {
  final Color color;

  _CloseIconPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.3
      ..strokeCap = StrokeCap.round;

    final m = size.width * 0.15;
    canvas.drawLine(
        Offset(m, m), Offset(size.width - m, size.height - m), paint);
    canvas.drawLine(
        Offset(size.width - m, m), Offset(m, size.height - m), paint);
  }

  @override
  bool shouldRepaint(_CloseIconPainter old) => color != old.color;
}
