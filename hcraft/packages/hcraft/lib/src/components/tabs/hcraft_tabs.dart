import 'package:flutter/widgets.dart';

import '../../theme/hcraft_theme.dart';

/// Tab style variant.
enum HCraftTabVariant {
  /// Underline indicator below the active tab.
  underline,

  /// Filled pill-shaped background on active tab.
  pill,

  /// Default subtle style.
  defaultTab,
}

/// A single tab definition.
class HCraftTab {
  final String label;
  final Widget? icon;
  final bool enabled;

  const HCraftTab({
    required this.label,
    this.icon,
    this.enabled = true,
  });
}

/// A sleek tabbed navigation with animated indicator, variant styles, and
/// optional content panels.
class HCraftTabs extends StatefulWidget {
  final List<HCraftTab> tabs;
  final int selectedIndex;
  final ValueChanged<int>? onChanged;
  final HCraftTabVariant variant;
  final List<Widget>? children;

  const HCraftTabs({
    super.key,
    required this.tabs,
    this.selectedIndex = 0,
    this.onChanged,
    this.variant = HCraftTabVariant.underline,
    this.children,
  });

  @override
  State<HCraftTabs> createState() => _HCraftTabsState();
}

class _HCraftTabsState extends State<HCraftTabs> {
  @override
  Widget build(BuildContext context) {
    final theme = HCraftTheme.of(context);
    final colors = theme.colorScheme;
    final isUnderline = widget.variant == HCraftTabVariant.underline;
    final isPill = widget.variant == HCraftTabVariant.pill;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Tab bar.
        Container(
          decoration: isUnderline
              ? BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: colors.border.withValues(alpha: 0.6),
                      width: 1,
                    ),
                  ),
                )
              : isPill
                  ? BoxDecoration(
                      color: colors.surface,
                      borderRadius: BorderRadius.circular(theme.borderRadius),
                    )
                  : null,
          padding: isPill
              ? const EdgeInsets.all(3)
              : EdgeInsets.zero,
          child: Row(
            children: List.generate(widget.tabs.length, (index) {
              final tab = widget.tabs[index];
              final selected = index == widget.selectedIndex;
              return _TabItem(
                tab: tab,
                selected: selected,
                variant: widget.variant,
                onTap: tab.enabled
                    ? () => widget.onChanged?.call(index)
                    : null,
              );
            }),
          ),
        ),

        // Content panel.
        if (widget.children != null &&
            widget.selectedIndex < widget.children!.length) ...[
          const SizedBox(height: 16),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            switchInCurve: Curves.easeOut,
            switchOutCurve: Curves.easeIn,
            child: KeyedSubtree(
              key: ValueKey(widget.selectedIndex),
              child: widget.children![widget.selectedIndex],
            ),
          ),
        ],
      ],
    );
  }
}

/// Single tab item with hover and selection state.
class _TabItem extends StatefulWidget {
  final HCraftTab tab;
  final bool selected;
  final HCraftTabVariant variant;
  final VoidCallback? onTap;

  const _TabItem({
    required this.tab,
    required this.selected,
    required this.variant,
    this.onTap,
  });

  @override
  State<_TabItem> createState() => _TabItemState();
}

class _TabItemState extends State<_TabItem> {
  bool _hovering = false;

  bool get _enabled => widget.tab.enabled && widget.onTap != null;

  @override
  Widget build(BuildContext context) {
    final theme = HCraftTheme.of(context);
    final colors = theme.colorScheme;
    final isUnderline = widget.variant == HCraftTabVariant.underline;
    final isPill = widget.variant == HCraftTabVariant.pill;

    final textColor = !_enabled
        ? colors.textMuted.withValues(alpha: 0.5)
        : widget.selected
            ? colors.text
            : colors.textMuted;

    Widget content = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.tab.icon != null) ...[
          SizedBox(
            width: 16,
            height: 16,
            child: widget.tab.icon,
          ),
          const SizedBox(width: 6),
        ],
        Text(
          widget.tab.label,
          style: TextStyle(
            color: textColor,
            fontSize: 13,
            fontWeight: widget.selected ? FontWeight.w500 : FontWeight.w400,
            fontFamily: theme.fontFamily,
            letterSpacing: -0.1,
            height: 1.2,
          ),
        ),
      ],
    );

    BoxDecoration? decoration;
    EdgeInsets padding;

    if (isPill) {
      padding = const EdgeInsets.symmetric(horizontal: 14, vertical: 7);
      decoration = BoxDecoration(
        color: widget.selected
            ? colors.background
            : _hovering && _enabled
                ? colors.background.withValues(alpha: 0.5)
                : const Color(0x00000000),
        borderRadius: BorderRadius.circular(theme.borderRadius - 2),
        boxShadow: widget.selected
            ? [
                BoxShadow(
                  color: colors.text.withValues(alpha: 0.05),
                  blurRadius: 4,
                  offset: const Offset(0, 1),
                ),
              ]
            : null,
      );
    } else if (isUnderline) {
      padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 10);
      decoration = BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: widget.selected
                ? colors.primary
                : const Color(0x00000000),
            width: 2,
          ),
        ),
        color: _hovering && _enabled && !widget.selected
            ? colors.surface.withValues(alpha: 0.6)
            : const Color(0x00000000),
      );
    } else {
      // Default variant.
      padding = const EdgeInsets.symmetric(horizontal: 14, vertical: 8);
      decoration = BoxDecoration(
        color: widget.selected
            ? colors.surface
            : _hovering && _enabled
                ? colors.surface.withValues(alpha: 0.5)
                : const Color(0x00000000),
        borderRadius: BorderRadius.circular(theme.borderRadius),
      );
    }

    return MouseRegion(
      cursor:
          _enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          curve: Curves.easeOut,
          padding: padding,
          decoration: decoration,
          child: content,
        ),
      ),
    );
  }
}
