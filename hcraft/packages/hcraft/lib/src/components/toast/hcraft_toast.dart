import 'package:flutter/widgets.dart';

import '../../theme/hcraft_colors.dart';
import '../../theme/hcraft_theme.dart';
import '../../theme/hcraft_typography.dart';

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
  /// The title/message text.
  final String message;

  /// Optional description below the title.
  final String? description;

  /// Optional action label (e.g. "Undo"). Tapping calls [onAction].
  final String? actionLabel;

  /// Called when [actionLabel] is tapped.
  final VoidCallback? onAction;

  /// Optional primary action label (e.g. "Download now").
  final String? primaryActionLabel;

  /// Called when [primaryActionLabel] is tapped.
  final VoidCallback? onPrimaryAction;

  /// Optional secondary action label (e.g. "Remind later").
  final String? secondaryActionLabel;

  /// Called when [secondaryActionLabel] is tapped.
  final VoidCallback? onSecondaryAction;

  /// Builds a leading icon (18x16). Receives a color for tinting.
  final Widget Function(Color color)? iconBuilder;

  /// Auto-dismiss duration.
  final Duration duration;

  const HCraftToastData({
    required this.message,
    this.description,
    this.actionLabel,
    this.onAction,
    this.primaryActionLabel,
    this.onPrimaryAction,
    this.secondaryActionLabel,
    this.onSecondaryAction,
    this.iconBuilder,
    this.duration = const Duration(seconds: 4),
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
    String? actionLabel,
    VoidCallback? onAction,
    String? primaryActionLabel,
    VoidCallback? onPrimaryAction,
    String? secondaryActionLabel,
    VoidCallback? onSecondaryAction,
    Widget Function(Color color)? iconBuilder,
    Duration duration = const Duration(seconds: 4),
  }) {
    _key.currentState?._addToast(HCraftToastData(
      message: message,
      description: description,
      actionLabel: actionLabel,
      onAction: onAction,
      primaryActionLabel: primaryActionLabel,
      onPrimaryAction: onPrimaryAction,
      secondaryActionLabel: secondaryActionLabel,
      onSecondaryAction: onSecondaryAction,
      iconBuilder: iconBuilder,
      duration: duration,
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
                    verticalDirection: _isBottom
                        ? VerticalDirection.up
                        : VerticalDirection.down,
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

  bool get _hasDescription => widget.data.description != null;
  bool get _hasActions =>
      widget.data.primaryActionLabel != null ||
      widget.data.secondaryActionLabel != null;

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

  Widget _buildCloseButton() {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _dismissHover = true),
      onExit: (_) => setState(() => _dismissHover = false),
      child: GestureDetector(
        onTap: _dismiss,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          width: 19,
          height: 16,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: _dismissHover
                ? HCraftColors.surface.hover
                : HCraftColors.transparent,
            borderRadius: BorderRadius.circular(6),
          ),
          child: SizedBox(
            width: 14,
            height: 14,
            child: CustomPaint(
              painter: _CloseIconPainter(color: HCraftColors.text.body),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLeadingIcon() {
    if (widget.data.iconBuilder == null) return const SizedBox.shrink();
    return SizedBox(
      width: 19,
      height: 16,
      child: Center(
        child: SizedBox(
          width: 18,
          height: 16,
          child: widget.data.iconBuilder!(HCraftColors.text.body),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = HCraftTheme.of(context);
    final typo = theme.typography;

    // Simple toast (no description): compact row layout.
    // With description: column layout with more padding.
    final isCompact = !_hasDescription && !_hasActions;

    return SlideTransition(
      position: _slideAnimation,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: Container(
          constraints: BoxConstraints(
            maxWidth: isCompact ? 400 : 344,
          ),
          padding: EdgeInsets.all(isCompact ? 12 : 22),
          decoration: ShapeDecoration(
            color: HCraftColors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
            ),
          ),
          child: isCompact ? _buildCompact(typo) : _buildFull(typo),
        ),
      ),
    );
  }

  /// Compact single-row toast: icon + title (236w) + action + close.
  /// Spacing: 6px between all items.
  Widget _buildCompact(HCraftTypography typo) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Leading icon.
        if (widget.data.iconBuilder != null) ...[
          _buildLeadingIcon(),
          const SizedBox(width: 6),
        ],

        // Title.
        SizedBox(
          width: 236,
          child: Text(
            widget.data.message,
            style: typo.small.medium.copyWith(
              color: HCraftColors.text.body,
              height: 1.71,
            ),
          ),
        ),

        // Action link (e.g. "Undo").
        if (widget.data.actionLabel != null) ...[
          const SizedBox(width: 6),
          _ActionLink(
            label: widget.data.actionLabel!,
            color: HCraftColors.primary[600]!,
            typography: typo,
            onTap: widget.data.onAction,
          ),
        ],

        const SizedBox(width: 6),
        _buildCloseButton(),
      ],
    );
  }

  /// Full toast with description and/or action buttons.
  Widget _buildFull(HCraftTypography typo) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Content column.
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title.
              Text(
                widget.data.message,
                style: typo.small.medium.copyWith(
                  color: HCraftColors.text.body,
                  height: 1.71,
                ),
              ),

              // Description.
              if (widget.data.description != null) ...[
                const SizedBox(height: 3),
                Text(
                  widget.data.description!,
                  style: typo.caption.regular.copyWith(
                    color: HCraftColors.text.body,
                    height: 1.50,
                  ),
                ),
              ],

              // Action buttons.
              if (_hasActions) ...[
                const SizedBox(height: 13),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (widget.data.secondaryActionLabel != null)
                      _ActionLink(
                        label: widget.data.secondaryActionLabel!,
                        color: HCraftColors.grey[700]!,
                        typography: typo,
                        onTap: widget.data.onSecondaryAction,
                      ),
                    if (widget.data.secondaryActionLabel != null &&
                        widget.data.primaryActionLabel != null)
                      const SizedBox(width: 20),
                    if (widget.data.primaryActionLabel != null)
                      _ActionLink(
                        label: widget.data.primaryActionLabel!,
                        color: HCraftColors.primary[600]!,
                        typography: typo,
                        onTap: widget.data.onPrimaryAction,
                      ),
                  ],
                ),
              ],
            ],
          ),
        ),

        const SizedBox(width: 8),
        _buildCloseButton(),
      ],
    );
  }
}

/// Tappable action link inside a toast.
class _ActionLink extends StatefulWidget {
  final String label;
  final Color color;
  final HCraftTypography typography;
  final VoidCallback? onTap;

  const _ActionLink({
    required this.label,
    required this.color,
    required this.typography,
    this.onTap,
  });

  @override
  State<_ActionLink> createState() => _ActionLinkState();
}

class _ActionLinkState extends State<_ActionLink> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Text(
          widget.label,
          style: widget.typography.small.medium.copyWith(
            color: widget.color,
            height: 1.29,
            decoration:
                _hovering ? TextDecoration.underline : TextDecoration.none,
          ),
        ),
      ),
    );
  }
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
