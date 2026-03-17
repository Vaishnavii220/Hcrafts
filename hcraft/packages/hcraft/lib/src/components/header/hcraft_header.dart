import 'package:flutter/widgets.dart';

import '../../theme/hcraft_colors.dart';
import '../../theme/hcraft_theme.dart';

/// A dashboard header with title, search bar, notification icon, and user profile.
///
/// ```dart
/// HCraftDashHeader(
///   title: 'Dashboard',
///   userName: 'Avni patil',
///   userRole: 'Admin',
///   userInitial: 'A',
///   onSearch: (q) => print(q),
/// )
/// ```
class HCraftDashHeader extends StatelessWidget {
  /// Page title (e.g. "Dashboard").
  final String title;

  /// User display name.
  final String userName;

  /// User role label (e.g. "Admin").
  final String userRole;

  /// Single character for avatar initial.
  final String userInitial;

  /// Search placeholder text.
  final String searchPlaceholder;

  /// Called when search text changes.
  final ValueChanged<String>? onSearch;

  /// Builds a 16x16 notification icon. Receives a color for tinting.
  final Widget Function(Color color)? notificationIconBuilder;

  /// Builds a 16x16 search icon. Receives a color for tinting.
  final Widget Function(Color color)? searchIconBuilder;

  const HCraftDashHeader({
    super.key,
    required this.title,
    required this.userName,
    required this.userRole,
    required this.userInitial,
    this.searchPlaceholder = 'search.',
    this.onSearch,
    this.notificationIconBuilder,
    this.searchIconBuilder,
  });

  @override
  Widget build(BuildContext context) {
    final theme = HCraftTheme.of(context);
    final typo = theme.typography;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      decoration: const BoxDecoration(color: Color(0xFFFFFFFF)),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Title.
            Text(
              title,
              style: typo.body.regular.copyWith(
                color: HCraftColors.text.nav,
                height: 1.50,
              ),
            ),

            const SizedBox(width: 24),

            // Right side: search + notification + user.
            Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Search bar.
                Container(
                  width: 300,
                  height: 40,
                padding: const EdgeInsets.only(
                    top: 8, left: 12, right: 8, bottom: 8),
                decoration: ShapeDecoration(
                  color: HCraftColors.surface.input,
                  shape: RoundedRectangleBorder(
                    side: BorderSide(
                      color: HCraftColors.black.withValues(alpha: 0.10),
                    ),
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    if (searchIconBuilder != null) ...[
                      SizedBox(
                        width: 16,
                        height: 16,
                        child: searchIconBuilder!(HCraftColors.text.subtle),
                      ),
                      const SizedBox(width: 8),
                    ],
                    Expanded(
                      child: Text(
                        searchPlaceholder,
                        style: typo.small.light.copyWith(
                          color: HCraftColors.text.subtle,
                          height: 1.43,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 16),

              // Notification icon.
              if (notificationIconBuilder != null)
                Container(
                  padding: const EdgeInsets.all(12),
                  clipBehavior: Clip.antiAlias,
                  decoration: ShapeDecoration(
                    color: HCraftColors.surface.input,
                    shape: RoundedRectangleBorder(
                      side: BorderSide(color: HCraftColors.border.primary),
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: SizedBox(
                    width: 16,
                    height: 16,
                    child: notificationIconBuilder!(HCraftColors.text.nav),
                  ),
                ),

              if (notificationIconBuilder != null) const SizedBox(width: 16),

              // User profile.
              Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Name + role.
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        userName,
                        textAlign: TextAlign.right,
                        style: typo.body.semiBold.copyWith(
                          color: HCraftColors.text.dark,
                          height: 1.50,
                        ),
                      ),
                      Text(
                        userRole,
                        textAlign: TextAlign.right,
                        style: typo.caption.regular.copyWith(
                          color: HCraftColors.text.nav,
                          height: 1.33,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(width: 18),

                  // Avatar.
                  Container(
                    width: 52,
                    height: 52,
                    clipBehavior: Clip.antiAlias,
                    decoration: ShapeDecoration(
                      color: HCraftColors.surface.avatar,
                      shape: RoundedRectangleBorder(
                        side: BorderSide(
                          width: 2,
                          color: HCraftColors.surface.avatarBorder,
                        ),
                        borderRadius: BorderRadius.circular(52),
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      userInitial,
                      textAlign: TextAlign.center,
                      style: typo.h4.semiBold.copyWith(
                        color: HCraftColors.white,
                        height: 1.40,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
        ),
      ),
    );
  }
}

/// A table header row with evenly spaced column labels.
///
/// ```dart
/// HCraftTableHeader(
///   columns: ['Invoice', 'Date', 'Amount', 'Status', 'Actions'],
/// )
/// ```
class HCraftTableHeader extends StatelessWidget {
  /// Column label strings.
  final List<String> columns;

  /// Fixed height. Defaults to 54 (Figma spec).
  final double height;

  const HCraftTableHeader({
    super.key,
    required this.columns,
    this.height = 54,
  });

  @override
  Widget build(BuildContext context) {
    final theme = HCraftTheme.of(context);
    final typo = theme.typography;

    return Container(
      height: height,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: ShapeDecoration(
        color: HCraftColors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(6),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: columns.map((col) {
          return Text(
            col,
            style: typo.body.medium.copyWith(
              color: HCraftColors.text.tableHeader,
              height: 1.50,
            ),
          );
        }).toList(),
      ),
    );
  }
}
