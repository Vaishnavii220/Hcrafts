import 'package:flutter/widgets.dart';

import '../../theme/hcraft_theme.dart';

/// A single option in the select dropdown.
class HCraftSelectItem<T> {
  final T value;
  final String label;
  final bool enabled;

  const HCraftSelectItem({
    required this.value,
    required this.label,
    this.enabled = true,
  });
}

/// A sleek dropdown select with search, multi-select, and smooth open/close animation.
class HCraftSelect<T> extends StatefulWidget {
  final List<HCraftSelectItem<T>> items;
  final T? value;
  final List<T>? values;
  final ValueChanged<T?>? onChanged;
  final ValueChanged<List<T>>? onMultiChanged;
  final String? placeholder;
  final String? label;
  final bool disabled;
  final bool searchable;
  final bool multiSelect;

  const HCraftSelect({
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
  });

  @override
  State<HCraftSelect<T>> createState() => _HCraftSelectState<T>();
}

class _HCraftSelectState<T> extends State<HCraftSelect<T>>
    with SingleTickerProviderStateMixin {
  bool _open = false;
  bool _hovering = false;
  String _search = '';
  late AnimationController _controller;
  late Animation<double> _animation;
  final _searchController = TextEditingController();
  final _searchFocus = FocusNode();
  final _overlayKey = GlobalKey();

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
    return item.isNotEmpty ? item.first.label : widget.placeholder ?? 'Select...';
  }

  List<HCraftSelectItem<T>> get _filteredItems {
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
      duration: const Duration(milliseconds: 180),
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
      reverseCurve: Curves.easeIn,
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

  void _selectItem(HCraftSelectItem<T> item) {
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
    final colors = theme.colorScheme;
    final radius = BorderRadius.circular(theme.borderRadius);
    final opacity = _enabled ? 1.0 : 0.5;

    return AnimatedOpacity(
      opacity: opacity,
      duration: const Duration(milliseconds: 150),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Label.
          if (widget.label != null) ...[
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
            const SizedBox(height: 6),
          ],

          // Trigger button.
          MouseRegion(
            cursor: _enabled
                ? SystemMouseCursors.click
                : SystemMouseCursors.forbidden,
            onEnter: (_) => setState(() => _hovering = true),
            onExit: (_) => setState(() => _hovering = false),
            child: GestureDetector(
              onTap: _toggle,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  color: colors.background,
                  borderRadius: radius,
                  border: Border.all(
                    color: _open
                        ? colors.primary
                        : _hovering && _enabled
                            ? _darken(colors.border, 0.06)
                            : colors.border,
                    width: _open ? 1.5 : 1.0,
                  ),
                  boxShadow: _open
                      ? [
                          BoxShadow(
                            color: colors.primary.withValues(alpha: 0.1),
                            blurRadius: 0,
                            spreadRadius: 3,
                          ),
                        ]
                      : null,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        _displayText,
                        style: TextStyle(
                          color: _selectedValues.isEmpty
                              ? colors.textMuted
                              : colors.text,
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          fontFamily: theme.fontFamily,
                          letterSpacing: -0.1,
                          height: 1.4,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8),
                    // Chevron.
                    SizedBox(
                      width: 14,
                      height: 14,
                      child: CustomPaint(
                        painter: _ChevronPainter(
                          color: colors.textMuted,
                          open: _open,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Dropdown.
          SizeTransition(
            sizeFactor: _animation,
            axisAlignment: -1.0,
            child: Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Container(
                key: _overlayKey,
                constraints: const BoxConstraints(maxHeight: 220),
                decoration: BoxDecoration(
                  color: colors.background,
                  borderRadius: radius,
                  border: Border.all(color: colors.border, width: 1),
                  boxShadow: [
                    BoxShadow(
                      color: colors.text.withValues(alpha: 0.08),
                      blurRadius: 16,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Search field.
                    if (widget.searchable)
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          border: Border(
                            bottom: BorderSide(
                              color: colors.border.withValues(alpha: 0.5),
                              width: 1,
                            ),
                          ),
                        ),
                        child: SizedBox(
                          height: 32,
                          child: EditableText(
                            controller: _searchController,
                            focusNode: _searchFocus,
                            onChanged: (v) => setState(() => _search = v),
                            style: TextStyle(
                              color: colors.text,
                              fontSize: 13,
                              fontFamily: theme.fontFamily,
                              height: 1.4,
                            ),
                            cursorColor: colors.primary,
                            backgroundCursorColor: colors.border,
                            selectionColor:
                                colors.primary.withValues(alpha: 0.2),
                            cursorWidth: 1.5,
                          ),
                        ),
                      ),

                    // Items list.
                    Flexible(
                      child: _filteredItems.isEmpty
                          ? Padding(
                              padding: const EdgeInsets.all(12),
                              child: Text(
                                'No results',
                                style: TextStyle(
                                  color: colors.textMuted,
                                  fontSize: 13,
                                  fontFamily: theme.fontFamily,
                                ),
                              ),
                            )
                          : ListView.builder(
                              shrinkWrap: true,
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              itemCount: _filteredItems.length,
                              itemBuilder: (context, index) {
                                final item = _filteredItems[index];
                                return _SelectOption<T>(
                                  item: item,
                                  selected: _isSelected(item.value),
                                  multiSelect: widget.multiSelect,
                                  onTap: () => _selectItem(item),
                                );
                              },
                            ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _darken(Color color, double amount) {
    final hsl = HSLColor.fromColor(color);
    return hsl
        .withLightness((hsl.lightness - amount).clamp(0.0, 1.0))
        .toColor();
  }
}

/// A single option row inside the dropdown.
class _SelectOption<T> extends StatefulWidget {
  final HCraftSelectItem<T> item;
  final bool selected;
  final bool multiSelect;
  final VoidCallback onTap;

  const _SelectOption({
    required this.item,
    required this.selected,
    required this.multiSelect,
    required this.onTap,
  });

  @override
  State<_SelectOption<T>> createState() => _SelectOptionState<T>();
}

class _SelectOptionState<T> extends State<_SelectOption<T>> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    final theme = HCraftTheme.of(context);
    final colors = theme.colorScheme;
    final enabled = widget.item.enabled;

    return MouseRegion(
      cursor: enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: GestureDetector(
        onTap: enabled ? widget.onTap : null,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 100),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            color: _hovering && enabled
                ? colors.surface
                : const Color(0x00000000),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Row(
            children: [
              if (widget.multiSelect) ...[
                Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    color: widget.selected
                        ? colors.primary
                        : colors.background,
                    borderRadius: BorderRadius.circular(3),
                    border: Border.all(
                      color:
                          widget.selected ? colors.primary : colors.border,
                      width: 1.5,
                    ),
                  ),
                  child: widget.selected
                      ? CustomPaint(
                          painter: _MiniCheckPainter(
                            color: const Color(0xFFFFFFFF),
                          ),
                        )
                      : null,
                ),
                const SizedBox(width: 10),
              ],
              Expanded(
                child: Text(
                  widget.item.label,
                  style: TextStyle(
                    color: enabled ? colors.text : colors.textMuted,
                    fontSize: 13,
                    fontWeight:
                        widget.selected ? FontWeight.w500 : FontWeight.w400,
                    fontFamily: theme.fontFamily,
                    letterSpacing: -0.1,
                    height: 1.3,
                  ),
                ),
              ),
              if (!widget.multiSelect && widget.selected)
                SizedBox(
                  width: 14,
                  height: 14,
                  child: CustomPaint(
                    painter: _MiniCheckPainter(color: colors.primary),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Draws a small chevron arrow.
class _ChevronPainter extends CustomPainter {
  final Color color;
  final bool open;

  _ChevronPainter({required this.color, required this.open});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final cx = size.width / 2;
    final cy = size.height / 2;
    final w = size.width * 0.35;
    final h = size.height * 0.2;

    if (open) {
      // Up chevron.
      canvas.drawLine(Offset(cx - w, cy + h), Offset(cx, cy - h), paint);
      canvas.drawLine(Offset(cx, cy - h), Offset(cx + w, cy + h), paint);
    } else {
      // Down chevron.
      canvas.drawLine(Offset(cx - w, cy - h), Offset(cx, cy + h), paint);
      canvas.drawLine(Offset(cx, cy + h), Offset(cx + w, cy - h), paint);
    }
  }

  @override
  bool shouldRepaint(_ChevronPainter old) =>
      color != old.color || open != old.open;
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
