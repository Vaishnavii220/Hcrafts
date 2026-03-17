import 'package:flutter/widgets.dart';

import '../../theme/hcraft_colors.dart';
import '../../theme/hcraft_theme.dart';
import '../../theme/hcraft_typography.dart';

/// Pagination display variant.
enum HCraftPaginationVariant {
  /// Full pagination with page number buttons, ellipsis, prev/next.
  standard,

  /// Compact pagination with prev/next and "Page X of Y".
  simple,
}

/// A pagination control for navigating between pages.
///
/// ```dart
/// HCraftPagination(
///   currentPage: 1,
///   totalPages: 16,
///   onPageChanged: (page) => setState(() => _page = page),
/// )
///
/// HCraftPagination.simple(
///   currentPage: 1,
///   totalPages: 16,
///   onPageChanged: (page) => setState(() => _page = page),
/// )
/// ```
class HCraftPagination extends StatelessWidget {
  final int currentPage;
  final int totalPages;
  final ValueChanged<int>? onPageChanged;
  final HCraftPaginationVariant variant;

  const HCraftPagination({
    super.key,
    required this.currentPage,
    required this.totalPages,
    this.onPageChanged,
    this.variant = HCraftPaginationVariant.standard,
  });

  const HCraftPagination.simple({
    super.key,
    required this.currentPage,
    required this.totalPages,
    this.onPageChanged,
  }) : variant = HCraftPaginationVariant.simple;

  bool get _hasPrev => currentPage > 1;
  bool get _hasNext => currentPage < totalPages;

  List<int?> _buildPageNumbers() {
    final pages = <int?>[];
    if (totalPages <= 5) {
      for (var i = 1; i <= totalPages; i++) {
        pages.add(i);
      }
    } else {
      // Always show first 3
      for (var i = 1; i <= 3.clamp(1, totalPages); i++) {
        pages.add(i);
      }
      // Ellipsis
      if (totalPages > 4) pages.add(null);
      // Last 2
      if (totalPages > 3) {
        for (var i = totalPages - 1; i <= totalPages; i++) {
          if (!pages.contains(i)) pages.add(i);
        }
      }
    }
    return pages;
  }

  @override
  Widget build(BuildContext context) {
    final theme = HCraftTheme.of(context);
    final typo = theme.typography;

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // ── Previous button ──────────────────────────────────────
        _NavButton(
          label: 'Previous',
          enabled: _hasPrev,
          isNext: false,
          typo: typo,
          onTap: _hasPrev ? () => onPageChanged?.call(currentPage - 1) : null,
        ),

        if (variant == HCraftPaginationVariant.standard) ...[
          const SizedBox(width: 4),
          // ── Page numbers ─────────────────────────────────────────
          ..._buildPageNumbers().map((page) {
            if (page == null) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2),
                child: SizedBox(
                  width: 16,
                  height: 16,
                  child: CustomPaint(painter: _EllipsisPainter()),
                ),
              );
            }
            return _PageButton(
              page: page,
              isActive: page == currentPage,
              typo: typo,
              onTap: page != currentPage
                  ? () => onPageChanged?.call(page)
                  : null,
            );
          }),
          const SizedBox(width: 4),
        ],

        if (variant == HCraftPaginationVariant.simple) ...[
          const SizedBox(width: 8),
          _PageInfo(
            currentPage: currentPage,
            totalPages: totalPages,
            typo: typo,
          ),
          const SizedBox(width: 8),
        ],

        // ── Next button ──────────────────────────────────────────
        _NavButton(
          label: 'Next',
          enabled: _hasNext,
          isNext: true,
          typo: typo,
          onTap: _hasNext ? () => onPageChanged?.call(currentPage + 1) : null,
        ),
      ],
    );
  }
}

/// Page number button (32x32).
class _PageButton extends StatefulWidget {
  final int page;
  final bool isActive;
  final HCraftTypography typo;
  final VoidCallback? onTap;

  const _PageButton({
    required this.page,
    required this.isActive,
    required this.typo,
    this.onTap,
  });

  @override
  State<_PageButton> createState() => _PageButtonState();
}

class _PageButtonState extends State<_PageButton> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    Color textColor;

    if (widget.isActive && _hovering) {
      bgColor = HCraftColors.surface.activeHover;
      textColor = HCraftColors.white;
    } else if (widget.isActive) {
      bgColor = HCraftColors.primary[600]!;
      textColor = HCraftColors.white;
    } else if (_hovering) {
      bgColor = HCraftColors.surface.hover;
      textColor = HCraftColors.black;
    } else {
      bgColor = HCraftColors.transparent;
      textColor = HCraftColors.black;
    }

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          width: 32,
          height: 32,
          margin: const EdgeInsets.symmetric(horizontal: 3.5),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(6),
          ),
          child: Center(
            child: Text(
              '${widget.page}',
              textAlign: TextAlign.center,
              style: widget.typo.small.regular.copyWith(
                color: textColor,
                height: 1.43,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Previous / Next navigation button.
class _NavButton extends StatefulWidget {
  final String label;
  final bool enabled;
  final bool isNext;
  final HCraftTypography typo;
  final VoidCallback? onTap;

  const _NavButton({
    required this.label,
    required this.enabled,
    required this.isNext,
    required this.typo,
    this.onTap,
  });

  @override
  State<_NavButton> createState() => _NavButtonState();
}

class _NavButtonState extends State<_NavButton> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    final textColor = widget.enabled
        ? HCraftColors.black
        : HCraftColors.text.disabled;
    final bgColor = widget.enabled && _hovering
        ? HCraftColors.surface.hover
        : HCraftColors.transparent;

    final arrow = SizedBox(
      width: 12,
      height: 12,
      child: CustomPaint(
        painter: _ChevronPainter(
          color: textColor,
          pointsRight: widget.isNext,
        ),
      ),
    );

    return MouseRegion(
      cursor: widget.enabled
          ? SystemMouseCursors.click
          : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(6),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (!widget.isNext) ...[arrow, const SizedBox(width: 6)],
              Text(
                widget.label,
                style: widget.typo.caption.medium.copyWith(
                  color: textColor,
                  height: 1.33,
                ),
              ),
              if (widget.isNext) ...[const SizedBox(width: 6), arrow],
            ],
          ),
        ),
      ),
    );
  }
}

/// "Page 01 of 16" info display.
class _PageInfo extends StatelessWidget {
  final int currentPage;
  final int totalPages;
  final HCraftTypography typo;

  const _PageInfo({
    required this.currentPage,
    required this.totalPages,
    required this.typo,
  });

  @override
  Widget build(BuildContext context) {
    final mutedStyle = typo.caption.regular.copyWith(
      color: HCraftColors.text.muted,
      height: 1.67,
    );
    final boldStyle = typo.caption.medium.copyWith(
      color: HCraftColors.text.dark,
      height: 1.67,
    );

    final current = currentPage.toString().padLeft(2, '0');
    final total = totalPages.toString().padLeft(2, '0');

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('Page ', style: mutedStyle),
        Text(current, style: boldStyle),
        Text(' of ', style: mutedStyle),
        Text(total, style: boldStyle),
      ],
    );
  }
}

/// Left/right chevron arrow.
class _ChevronPainter extends CustomPainter {
  final Color color;
  final bool pointsRight;

  _ChevronPainter({required this.color, required this.pointsRight});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path();
    if (pointsRight) {
      path.moveTo(size.width * 0.35, size.height * 0.2);
      path.lineTo(size.width * 0.65, size.height * 0.5);
      path.lineTo(size.width * 0.35, size.height * 0.8);
    } else {
      path.moveTo(size.width * 0.65, size.height * 0.2);
      path.lineTo(size.width * 0.35, size.height * 0.5);
      path.lineTo(size.width * 0.65, size.height * 0.8);
    }
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _ChevronPainter old) =>
      color != old.color || pointsRight != old.pointsRight;
}

/// Three dots ellipsis for page gaps.
class _EllipsisPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = HCraftColors.black
      ..style = PaintingStyle.fill;

    final cy = size.height * 0.7;
    final r = 1.5;
    canvas.drawCircle(Offset(size.width * 0.25, cy), r, paint);
    canvas.drawCircle(Offset(size.width * 0.5, cy), r, paint);
    canvas.drawCircle(Offset(size.width * 0.75, cy), r, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
