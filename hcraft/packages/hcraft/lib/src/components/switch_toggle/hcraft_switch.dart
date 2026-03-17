import 'package:flutter/widgets.dart';

import '../../theme/hcraft_colors.dart';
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
  bool _hovering = false;

  bool get _enabled => !widget.disabled && widget.onChanged != null;

  static const _trackWidth = 48.0;
  static const _trackHeight = 24.0;
  static const _thumbSize = 18.0;
  static const _thumbPadding = 3.0;
  static const _thumbTravel = _trackWidth - _thumbSize - _thumbPadding * 2;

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
    final typo = theme.typography;

    final track = AnimatedBuilder(
      animation: _position,
      builder: (context, _) {
        final thumbLeft = _thumbPadding + _thumbTravel * _position.value;

        // Track color: off = grey-200, on = primary-600, disabled = grey-400.
        final Color trackColor;
        if (!_enabled) {
          trackColor = HCraftColors.grey[400]!;
        } else {
          trackColor = Color.lerp(
            HCraftColors.grey[200]!,
            HCraftColors.primary[600]!,
            _position.value,
          )!;
        }

        // Thumb color: normal = white, disabled = grey-300.
        final thumbColor =
            _enabled ? HCraftColors.white : HCraftColors.grey[300]!;

        return Container(
          width: _trackWidth,
          height: _trackHeight,
          decoration: BoxDecoration(
            color: trackColor,
            borderRadius: BorderRadius.circular(12),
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
                    color: thumbColor,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: _enabled
                        ? [
                            BoxShadow(
                              color: HCraftColors.black.withValues(alpha: 0.1),
                              blurRadius: 4,
                              offset: const Offset(0, 1),
                            ),
                            if (_hovering)
                              BoxShadow(
                                color:
                                    HCraftColors.black.withValues(alpha: 0.06),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                          ]
                        : null,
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
                            style: typo.small.regular.copyWith(
                              color: HCraftColors.text.primary,
                              height: 1.3,
                            ),
                          ),
                        if (widget.description != null) ...[
                          const SizedBox(height: 2),
                          Text(
                            widget.description!,
                            style: typo.caption.regular.copyWith(
                              color: HCraftColors.text.muted,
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
    );

    return switchWidget;
  }
}
