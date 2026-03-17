import 'package:flutter/widgets.dart';

import '../../theme/hcraft_colors.dart';
import '../../theme/hcraft_theme.dart';

/// An individual navigation item within an [HCraftSidebar].
///
/// Features a hover background, configurable icon, and active state styling.
class HCraftSidebarItem extends StatefulWidget {
  /// The text label for the item.
  final String label;

  /// Builder for the leading icon. Receives the current text/icon color.
  final Widget Function(Color color) iconBuilder;

  /// Whether this item represents the currently active route/selection.
  final bool isActive;

  /// Callback when the item is tapped.
  final VoidCallback? onTap;

  const HCraftSidebarItem({
    super.key,
    required this.label,
    required this.iconBuilder,
    this.isActive = false,
    this.onTap,
  });

  @override
  State<HCraftSidebarItem> createState() => _HCraftSidebarItemState();
}

class _HCraftSidebarItemState extends State<HCraftSidebarItem> {
  bool _hovering = false;

  Color get _backgroundColor {
    if (widget.isActive) return HCraftColors.primary[600]!;
    if (_hovering) return HCraftColors.surface.hover;
    return HCraftColors.white;
  }

  void _handleHover(bool hovering) {
    if (widget.isActive) return; // Active state overrides hover
    setState(() => _hovering = hovering);
  }

  @override
  Widget build(BuildContext context) {
    final theme = HCraftTheme.of(context);
    final typo = theme.typography;

    // Colors
    final activeFg = HCraftColors.white;
    final inactiveFg = HCraftColors.text.nav; // #475170 from Figma
    final currentFg = widget.isActive ? activeFg : inactiveFg;

    return MouseRegion(
      cursor: widget.onTap != null
          ? SystemMouseCursors.click
          : SystemMouseCursors.basic,
      onEnter: (_) => _handleHover(true),
      onExit: (_) => _handleHover(false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          curve: Curves.easeOut,
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          decoration: BoxDecoration(
            color: _backgroundColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Icon
              SizedBox(
                width: 24,
                height: 24,
                child: widget.iconBuilder(currentFg),
              ),
              const SizedBox(width: 16),

              // Label
              Flexible(
                child: Text(
                  widget.label,
                  textAlign: TextAlign.left,
                  style: widget.isActive
                      ? typo.secondaryBody.semiBold.copyWith(
                          color: currentFg,
                          height: 1.25,
                        )
                      : typo.body.regular.copyWith(
                          color: currentFg,
                          height: 1.25,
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
