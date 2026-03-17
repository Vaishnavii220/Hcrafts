import 'package:flutter/widgets.dart';

import '../../theme/hcraft_colors.dart';
import '../../theme/hcraft_theme.dart';

/// A KPI/metric card displaying a label, large value, and optional icon.
///
/// ```dart
/// HCraftKpiCard(
///   label: 'Total Meetings',
///   value: '124',
///   iconBuilder: (color) => CustomPaint(painter: MyIcon(color: color)),
/// )
/// ```
class HCraftKpiCard extends StatelessWidget {
  /// The metric label (e.g. "Total Meetings").
  final String label;

  /// The metric value (e.g. "124").
  final String value;

  /// Builds a 24x24 icon widget. Receives the label color for tinting.
  final Widget Function(Color color)? iconBuilder;

  /// Fixed width. Defaults to 268 (Figma spec).
  final double width;

  /// Fixed height. Defaults to 144 (Figma spec).
  final double height;

  const HCraftKpiCard({
    super.key,
    required this.label,
    required this.value,
    this.iconBuilder,
    this.width = 268,
    this.height = 144,
  });

  @override
  Widget build(BuildContext context) {
    final theme = HCraftTheme.of(context);
    final typo = theme.typography;

    return Container(
      width: width,
      height: height,
      padding: const EdgeInsets.only(top: 20, left: 24, right: 24, bottom: 24),
      clipBehavior: Clip.antiAlias,
      decoration: ShapeDecoration(
        color: HCraftColors.white,
        shape: RoundedRectangleBorder(
          side: BorderSide(
            width: 1,
            color: HCraftColors.border.primary,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon.
          if (iconBuilder != null)
            SizedBox(
              width: 24,
              height: 24,
              child: iconBuilder!(HCraftColors.text.subtle),
            )
          else
            const SizedBox(height: 24),

          // Label + Value.
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: typo.small.medium.copyWith(
                  color: HCraftColors.text.subtle,
                  height: 1.43,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: typo.h2.bold.copyWith(
                  color: HCraftColors.text.dark,
                  height: 1.20,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
