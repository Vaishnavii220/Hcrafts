import 'package:flutter/widgets.dart';

import '../../theme/hcraft_theme.dart';

/// A modern toggle switch with smooth thumb animation and optional label.
class HCraftSwitch extends StatefulWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;
  final String? label;
  final String? description;
  final bool disabled;

  const HCraftSwitch({
    super.key,
    required this.value,
    this.onChanged,
    this.label,
    this.description,
    this.disabled = false,
  });

  @override
  State<HCraftSwitch> createState() => _HCraftSwitchState();
}

class _HCraftSwitchState extends State<HCraftSwitch>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _position;
  late Animation<Color?> _trackColor;
  bool _hovering = false;

  bool get _enabled => !widget.disabled && widget.onChanged != null;

  static const _trackWidth = 44.0;
  static const _trackHeight = 24.0;
  static const _thumbSize = 18.0;
  static const _thumbPadding = 3.0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
      value: widget.value ? 1.0 : 0.0,
    );
    _position = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
    _trackColor = ColorTween().animate(_controller);
  }

  @override
  void didUpdateWidget(HCraftSwitch oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != oldWidget.value) {
      if (widget.value) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    if (!_enabled) return;
    widget.onChanged!(!widget.value);
  }

  @override
  Widget build(BuildContext context) {
    final theme = HCraftTheme.of(context);
    final colors = theme.colorScheme;
    final opacity = _enabled ? 1.0 : 0.5;

    // Rebuild color tween when theme changes.
    _trackColor = ColorTween(
      begin: colors.border,
      end: colors.primary,
    ).animate(_position);

    final track = AnimatedBuilder(
      animation: _position,
      builder: (context, _) {
        final thumbLeft = _thumbPadding +
            (_trackWidth - _thumbSize - _thumbPadding * 2) * _position.value;

        return Container(
          width: _trackWidth,
          height: _trackHeight,
          decoration: BoxDecoration(
            color: _trackColor.value,
            borderRadius: BorderRadius.circular(_trackHeight / 2),
          ),
          child: Stack(
            children: [
              Positioned(
                left: thumbLeft,
                top: _thumbPadding,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 100),
                  width: _thumbSize,
                  height: _thumbSize,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFFFFF),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF000000).withValues(alpha: 0.1),
                        blurRadius: 4,
                        offset: const Offset(0, 1),
                      ),
                      if (_hovering && _enabled)
                        BoxShadow(
                          color:
                              const Color(0xFF000000).withValues(alpha: 0.06),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );

    Widget switchWidget = MouseRegion(
      cursor:
          _enabled ? SystemMouseCursors.click : SystemMouseCursors.forbidden,
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: GestureDetector(
        onTap: _toggle,
        behavior: HitTestBehavior.opaque,
        child: AnimatedOpacity(
          opacity: opacity,
          duration: const Duration(milliseconds: 150),
          child: widget.label != null || widget.description != null
              ? Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 1),
                      child: track,
                    ),
                    const SizedBox(width: 10),
                    Flexible(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (widget.label != null)
                            Text(
                              widget.label!,
                              style: TextStyle(
                                color: colors.text,
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                fontFamily: theme.fontFamily,
                                letterSpacing: -0.1,
                                height: 1.3,
                              ),
                            ),
                          if (widget.description != null) ...[
                            const SizedBox(height: 2),
                            Text(
                              widget.description!,
                              style: TextStyle(
                                color: colors.textMuted,
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                fontFamily: theme.fontFamily,
                                height: 1.35,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                )
              : track,
        ),
      ),
    );

    return switchWidget;
  }
}
