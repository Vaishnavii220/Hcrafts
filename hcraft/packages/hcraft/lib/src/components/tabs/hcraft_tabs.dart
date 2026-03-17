//Text X Icon tabs

import 'package:flutter/widgets.dart';
import '../../theme/hcraft_colors.dart';
import '../../theme/hcraft_theme.dart';
import '../../theme/hcraft_typography.dart';

/// A single tab definition.
///
/// Use [iconBuilder] to get an icon that automatically tints with the
/// tab's active/inactive color:
///
/// ```dart
/// HCraftTab(
///   label: 'profile',
///   iconBuilder: (color) => CustomPaint(painter: MyIconPainter(color: color)),
/// )
/// ```
class HCraftTab {
  final String label;

  /// Builds a 16x16 icon widget. Receives the resolved color
  /// (primary-500 when selected, text-ink when inactive, disabled when disabled).
  final Widget Function(Color color)? iconBuilder;

  final bool enabled;

  const HCraftTab({
    required this.label,
    this.iconBuilder,
    this.enabled = true,
  });
}

/// A sleek pill-style tabbed navigation with optional content panels.
///
/// ```dart
/// HCraftTabs(
///   tabs: [
///     HCraftTab(label: 'profile', iconBuilder: (c) => MyIcon(color: c)),
///     HCraftTab(label: 'notification', iconBuilder: (c) => MyIcon(color: c)),
///   ],
///   selectedIndex: 0,
///   onChanged: (i) => setState(() => _index = i),
/// )
/// ```
class HCraftTabs extends StatefulWidget {
  final List<HCraftTab> tabs;
  final int selectedIndex;
  final ValueChanged<int>? onChanged;
  final List<Widget>? children;

  const HCraftTabs({
    super.key,
    required this.tabs,
    this.selectedIndex = 0,
    this.onChanged,
    this.children,
  });

  @override
  State<HCraftTabs> createState() => _HCraftTabsState();
}

class _HCraftTabsState extends State<HCraftTabs> {
  @override
  Widget build(BuildContext context) {
    final theme = HCraftTheme.of(context);
    final typo = theme.typography;

    // Build tab items with 2px spacing, each tab expands equally.
    final tabItems = <Widget>[];
    for (var i = 0; i < widget.tabs.length; i++) {
      if (i > 0) {
        tabItems.add(const SizedBox(width: 2));
      }
      final tab = widget.tabs[i];
      final selected = i == widget.selectedIndex;
      tabItems.add(
        Expanded(
          child: _TabItem(
            tab: tab,
            selected: selected,
            typography: typo,
            onTap: tab.enabled ? () => widget.onChanged?.call(i) : null,
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Tab bar container.
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: HCraftColors.surface.muted,
            borderRadius: BorderRadius.circular(6),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: tabItems,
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
  final HCraftTypography typography;
  final VoidCallback? onTap;

  const _TabItem({
    required this.tab,
    required this.selected,
    required this.typography,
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
    final selected = widget.selected;

    // Resolve color used for both text and icon.
    final Color itemColor;
    if (!_enabled) {
      itemColor = HCraftColors.text.disabled;
    } else if (selected) {
      itemColor = HCraftColors.primary[500]!;
    } else {
      itemColor = HCraftColors.text.ink;
    }

    final bgColor = selected
        ? HCraftColors.white
        : _hovering && _enabled
            ? HCraftColors.white.withValues(alpha: 0.5)
            : HCraftColors.transparent;

    return MouseRegion(
      cursor: _enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: GestureDetector(
        onTap: widget.onTap,
        behavior: HitTestBehavior.opaque,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          curve: Curves.easeOut,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(6),
            boxShadow: selected
                ? [
                    BoxShadow(
                      color: HCraftColors.shadow,
                      blurRadius: 4,
                      offset: const Offset(0, 1),
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (widget.tab.iconBuilder != null) ...[
                SizedBox(
                  width: 16,
                  height: 16,
                  child: widget.tab.iconBuilder!(itemColor),
                ),
                const SizedBox(width: 6),
              ],
              Text(
                widget.tab.label,
                textAlign: TextAlign.center,
                style: widget.typography.small.regular.copyWith(
                  color: itemColor,
                  height: 1.43,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
