import 'package:flutter/widgets.dart';

import '../../theme/hcraft_colors.dart';
import '../../theme/hcraft_theme.dart';
import '../meetscribe/hcraft_meetscribe.dart';

/// A primary navigation sidebar component.
///
/// Designed to be placed on the left edge of a dashboard layout.
/// Features a logo area at the top, scrollable primary navigation links,
/// and a footer area anchored at the bottom.
///
/// ```dart
/// HCraftSidebar(
///   topItems: [
///     HCraftSidebarItem(label: 'Dashboard', isActive: true, ...),
///     HCraftSidebarItem(label: 'Meetings', ...),
///   ],
///   bottomItems: [
///     HCraftSidebarItem(label: 'Settings', ...),
///   ],
/// )
/// ```
class HCraftSidebar extends StatelessWidget {
  /// Custom logo widget. If null, uses the default [HCraftMeetscribe] logo.
  final Widget? logo;

  /// Primary navigation items (e.g. Dashboard, Calendar).
  final List<Widget> topItems;

  /// Footer items anchored to the bottom (e.g. Settings, Profile).
  final List<Widget> bottomItems;

  /// Fixed width of the sidebar. Matches Figma spec (239px).
  final double width;

  /// Padding around the content. Matches Figma spec (vertical 24px, horizontal 16px).
  final EdgeInsets padding;

  const HCraftSidebar({
    super.key,
    this.logo,
    this.topItems = const [],
    this.bottomItems = const [],
    this.width = 239,
    this.padding = const EdgeInsets.symmetric(vertical: 24),
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      width: width,
      padding: padding,
      decoration: const BoxDecoration(
        color: HCraftColors.white,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // ── Brand / Logo ──────────────────────────────────────────
          SizedBox(
            width: 185,
            height: 51,
            child: Center(
              child: logo ?? const HCraftMeetscribe(width: 185, height: 51),
            ),
          ),
          const SizedBox(height: 42), // spacing: 42 from Figma

          // ── Navigation Wrapper ───────────────────────────────────────
          Expanded(
            child: SizedBox(
              width: 198, // Wrapper width from Figma
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween, // For top and bottom lists
                children: [
                  // Primary Navigation
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: _buildSeparatedItems(topItems, 8.0),
                      ),
                    ),
                  ),

                  // Footer Navigation
                  if (bottomItems.isNotEmpty)
                    SizedBox(
                      height: 88,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: _buildSeparatedItems(bottomItems, 8.0),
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

  List<Widget> _buildSeparatedItems(List<Widget> items, double spacing) {
    if (items.isEmpty) return [];

    final result = <Widget>[];
    for (int i = 0; i < items.length; i++) {
      result.add(items[i]);
      if (i < items.length - 1) {
        result.add(SizedBox(height: spacing));
      }
    }
    return result;
  }
}
