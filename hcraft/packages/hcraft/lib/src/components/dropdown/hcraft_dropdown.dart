import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../theme/hcraft_colors.dart';
import '../../theme/hcraft_theme.dart';
import '../../theme/hcraft_typography.dart';

/// A single option in the dropdown.
class HCraftDropdownItem<T> {
  final T value;
  final String label;
  final bool enabled;

  const HCraftDropdownItem({
    required this.value,
    required this.label,
    this.enabled = true,
  });
}

/// A sleek dropdown matching the HCraft Figma spec.
///
/// ```dart
/// HCraftDropdown<String>(
///   placeholder: 'Monthly',
///   items: [
///     HCraftDropdownItem(value: 'today', label: 'Today'),
///     HCraftDropdownItem(value: 'weekly', label: 'Weekly'),
///     HCraftDropdownItem(value: 'monthly', label: 'Monthly'),
///   ],
///   value: 'monthly',
///   onChanged: (v) => setState(() => _value = v),
/// )
/// ```
class HCraftDropdown<T> extends StatefulWidget {
  final List<HCraftDropdownItem<T>> items;
  final T? value;
  final List<T>? values;
  final ValueChanged<T?>? onChanged;
  final ValueChanged<List<T>>? onMultiChanged;
  final String? placeholder;
  final String? label;
  final bool disabled;
  final bool searchable;
  final bool multiSelect;
  final double? width;

  const HCraftDropdown({
    super.key,
    required this.items,
    this.value,
    this.values,
    this.onChanged,
    this.onMultiChanged,
    this.placeholder,
    this.label,
    this.disabled = false,
    this.searchable = false,
    this.multiSelect = false,
    this.width,
  });

  @override
  State<HCraftDropdown<T>> createState() => _HCraftDropdownState<T>();
}

class _HCraftDropdownState<T> extends State<HCraftDropdown<T>>
    with SingleTickerProviderStateMixin {
  bool _open = false;
  String _search = '';
  late AnimationController _controller;
  late Animation<double> _expandAnimation;
  late Animation<double> _rotateAnimation;
  final _searchController = TextEditingController();
  final _searchFocus = FocusNode();

  bool get _enabled => !widget.disabled;

  List<T> get _selectedValues {
    if (widget.multiSelect) return widget.values ?? [];
    return widget.value != null ? [widget.value as T] : [];
  }

  String get _displayText {
    if (_selectedValues.isEmpty) return widget.placeholder ?? 'Select...';
    if (widget.multiSelect && _selectedValues.length > 1) {
      return '${_selectedValues.length} selected';
    }
    final item = widget.items.where((i) => i.value == _selectedValues.first);
    return item.isNotEmpty
        ? item.first.label
        : widget.placeholder ?? 'Select...';
  }

  List<HCraftDropdownItem<T>> get _filteredItems {
    if (_search.isEmpty) return widget.items;
    return widget.items
        .where((i) => i.label.toLowerCase().contains(_search.toLowerCase()))
        .toList();
  }

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _expandAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
    _rotateAnimation = Tween<double>(begin: 0, end: math.pi).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _searchController.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  void _toggle() {
    if (!_enabled) return;
    setState(() {
      _open = !_open;
      if (_open) {
        _controller.forward();
        _search = '';
        _searchController.clear();
      } else {
        _controller.reverse();
      }
    });
  }

  void _close() {
    if (!_open) return;
    setState(() => _open = false);
    _controller.reverse();
  }

  void _selectItem(HCraftDropdownItem<T> item) {
    if (!item.enabled) return;

    if (widget.multiSelect) {
      final current = List<T>.from(_selectedValues);
      if (current.contains(item.value)) {
        current.remove(item.value);
      } else {
        current.add(item.value);
      }
      widget.onMultiChanged?.call(current);
    } else {
      widget.onChanged?.call(item.value);
      _close();
    }
  }

  bool _isSelected(T value) => _selectedValues.contains(value);

  @override
  Widget build(BuildContext context) {
    final theme = HCraftTheme.of(context);
    final typo = theme.typography;
    final opacity = _enabled ? 1.0 : 0.5;

    return AnimatedOpacity(
      opacity: opacity,
      duration: const Duration(milliseconds: 150),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.label != null) ...[
            Text(
              widget.label!,
              style: typo.caption.medium.copyWith(
                color: HCraftColors.text.primary,
              ),
            ),
            const SizedBox(height: 6),
          ],

          // Outer container with border wrapping trigger + dropdown.
          SizedBox(
            width: widget.width,
            child: Container(
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: HCraftColors.white,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(
                  width: 1,
                  color: HCraftColors.border.primary,
                ),
                boxShadow: [
                  BoxShadow(
                    color: HCraftColors.shadow,
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // ── Trigger ────────────────────────────────────────
                  GestureDetector(
                    onTap: _toggle,
                    child: MouseRegion(
                      cursor: _enabled
                          ? SystemMouseCursors.click
                          : SystemMouseCursors.forbidden,
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                _displayText,
                                style: typo.caption.regular.copyWith(
                                  color: _selectedValues.isEmpty
                                      ? HCraftColors.text.muted
                                      : HCraftColors.text.primary,
                                  height: 1.33,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(width: 8),
                            ListenableBuilder(
                              listenable: _rotateAnimation,
                              builder: (context, child) {
                                return Transform.rotate(
                                  angle: _rotateAnimation.value,
                                  child: child,
                                );
                              },
                              child: SizedBox(
                                width: 16,
                                height: 16,
                                child: CustomPaint(
                                  painter: _ChevronDownPainter(
                                    color: HCraftColors.text.muted,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // ── Dropdown ───────────────────────────────────────
                  SizeTransition(
                    sizeFactor: _expandAnimation,
                    axisAlignment: -1.0,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Divider between trigger and items.
                        Container(
                          width: double.infinity,
                          height: 1,
                          color: HCraftColors.border.primary,
                        ),

                        // Search field.
                        if (widget.searchable)
                          Container(
                            height: 32,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              border: Border(
                                bottom: BorderSide(
                                  width: 1,
                                  color: HCraftColors.border.primary,
                                ),
                              ),
                            ),
                            child: EditableText(
                              controller: _searchController,
                              focusNode: _searchFocus,
                              onChanged: (v) => setState(() => _search = v),
                              style: typo.caption.regular.copyWith(
                                color: HCraftColors.text.primary,
                                height: 1.33,
                              ),
                              cursorColor: HCraftColors.primary[600]!,
                              backgroundCursorColor: HCraftColors.grey[200]!,
                              selectionColor: HCraftColors.primary[600]!
                                  .withValues(alpha: 0.2),
                              cursorWidth: 1.5,
                            ),
                          ),

                        // Items list.
                        ..._buildItems(typo),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildItems(HCraftTypography typo) {
    final items = _filteredItems;
    return List.generate(items.length, (index) {
      final item = items[index];
      final selected = _isSelected(item.value);

      return _DropdownOption<T>(
        item: item,
        selected: selected,
        multiSelect: widget.multiSelect,
        typography: typo,
        onTap: () => _selectItem(item),
      );
    });
  }
}

/// A single option row inside the dropdown.
class _DropdownOption<T> extends StatefulWidget {
  final HCraftDropdownItem<T> item;
  final bool selected;
  final bool multiSelect;
  final HCraftTypography typography;
  final VoidCallback onTap;

  const _DropdownOption({
    required this.item,
    required this.selected,
    required this.multiSelect,
    required this.typography,
    required this.onTap,
  });

  @override
  State<_DropdownOption<T>> createState() => _DropdownOptionState<T>();
}

class _DropdownOptionState<T> extends State<_DropdownOption<T>> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    final enabled = widget.item.enabled;
    final selected = widget.selected;

    final bgColor = selected
        ? HCraftColors.primary[600]!
        : _hovering && enabled
            ? HCraftColors.surface.hover
            : HCraftColors.white;

    final textColor = selected ? HCraftColors.white : HCraftColors.text.primary;

    return MouseRegion(
      cursor: enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: GestureDetector(
        onTap: enabled ? widget.onTap : null,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: bgColor,
            border: Border(
              top: BorderSide(
                width: 1,
                color: HCraftColors.border.primary,
              ),
            ),
          ),
          child: Row(
            children: [
              if (widget.multiSelect) ...[
                Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    color: selected ? HCraftColors.white : HCraftColors.white,
                    borderRadius: BorderRadius.circular(3),
                    border: Border.all(
                      color: selected
                          ? HCraftColors.white
                          : HCraftColors.border.primary,
                      width: 1.5,
                    ),
                  ),
                  child: selected
                      ? CustomPaint(
                          painter: _MiniCheckPainter(
                            color: HCraftColors.primary[600]!,
                          ),
                        )
                      : null,
                ),
                const SizedBox(width: 8),
              ],
              Expanded(
                child: Text(
                  widget.item.label,
                  style: widget.typography.caption.regular.copyWith(
                    color: textColor,
                    height: 1.33,
                  ),
                ),
              ),
              if (!widget.multiSelect && selected)
                SizedBox(
                  width: 14,
                  height: 14,
                  child: CustomPaint(
                    painter: _MiniCheckPainter(
                      color: HCraftColors.white,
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

/// Downward chevron icon.
class _ChevronDownPainter extends CustomPainter {
  final Color color;

  _ChevronDownPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path()
      ..moveTo(size.width * 0.25, size.height * 0.35)
      ..lineTo(size.width * 0.5, size.height * 0.65)
      ..lineTo(size.width * 0.75, size.height * 0.35);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_ChevronDownPainter old) => color != old.color;
}

/// Draws a small checkmark.
class _MiniCheckPainter extends CustomPainter {
  final Color color;

  _MiniCheckPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path()
      ..moveTo(size.width * 0.2, size.height * 0.5)
      ..lineTo(size.width * 0.42, size.height * 0.7)
      ..lineTo(size.width * 0.8, size.height * 0.28);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_MiniCheckPainter old) => color != old.color;
}
