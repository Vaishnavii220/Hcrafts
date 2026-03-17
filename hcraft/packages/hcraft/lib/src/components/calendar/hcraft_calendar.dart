import 'package:flutter/widgets.dart';

import '../../theme/hcraft_colors.dart';
import '../../theme/hcraft_theme.dart';
import '../../theme/hcraft_typography.dart';

const _weekDays = ['Su', 'Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa'];
const _monthShort = [
  'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
  'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
];

/// A date picker calendar widget.
///
/// ```dart
/// HCraftCalendar(
///   selectedDate: DateTime(2025, 9, 9),
///   onDateSelected: (date) => setState(() => _date = date),
/// )
/// ```
class HCraftCalendar extends StatefulWidget {
  final DateTime? selectedDate;
  final ValueChanged<DateTime>? onDateSelected;
  final DateTime? minDate;
  final DateTime? maxDate;

  const HCraftCalendar({
    super.key,
    this.selectedDate,
    this.onDateSelected,
    this.minDate,
    this.maxDate,
  });

  @override
  State<HCraftCalendar> createState() => _HCraftCalendarState();
}

class _HCraftCalendarState extends State<HCraftCalendar> {
  late int _year;
  late int _month;
  bool _showMonthPicker = false;
  bool _showYearPicker = false;

  @override
  void initState() {
    super.initState();
    final now = widget.selectedDate ?? DateTime.now();
    _year = now.year;
    _month = now.month;
  }

  void _prevMonth() {
    setState(() {
      _month--;
      if (_month < 1) {
        _month = 12;
        _year--;
      }
      _showMonthPicker = false;
      _showYearPicker = false;
    });
  }

  void _nextMonth() {
    setState(() {
      _month++;
      if (_month > 12) {
        _month = 1;
        _year++;
      }
      _showMonthPicker = false;
      _showYearPicker = false;
    });
  }

  bool _isDisabled(DateTime date) {
    if (widget.minDate != null && date.isBefore(widget.minDate!)) return true;
    if (widget.maxDate != null && date.isAfter(widget.maxDate!)) return true;
    return false;
  }

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  List<_DayCell> _buildDays() {
    final firstOfMonth = DateTime(_year, _month, 1);
    final daysInMonth = DateTime(_year, _month + 1, 0).day;
    final startWeekday = firstOfMonth.weekday % 7; // 0=Sun

    final cells = <_DayCell>[];

    // Previous month fill
    if (startWeekday > 0) {
      final prevMonthDays = DateTime(_year, _month, 0).day;
      for (var i = startWeekday - 1; i >= 0; i--) {
        final day = prevMonthDays - i;
        cells.add(_DayCell(
          day: day,
          date: DateTime(_year, _month - 1, day),
          isCurrentMonth: false,
        ));
      }
    }

    // Current month
    for (var d = 1; d <= daysInMonth; d++) {
      cells.add(_DayCell(
        day: d,
        date: DateTime(_year, _month, d),
        isCurrentMonth: true,
      ));
    }

    // Next month fill (complete to 35 or 42 cells)
    final remaining = (cells.length <= 35) ? 35 - cells.length : 42 - cells.length;
    for (var d = 1; d <= remaining; d++) {
      cells.add(_DayCell(
        day: d,
        date: DateTime(_year, _month + 1, d),
        isCurrentMonth: false,
      ));
    }

    return cells;
  }

  @override
  Widget build(BuildContext context) {
    final theme = HCraftTheme.of(context);
    final typo = theme.typography;
    final days = _buildDays();
    final rows = <List<_DayCell>>[];
    for (var i = 0; i < days.length; i += 7) {
      rows.add(days.sublist(i, i + 7));
    }

    return Container(
      width: 254,
      padding: const EdgeInsets.only(top: 13, left: 13, right: 13, bottom: 13),
      decoration: BoxDecoration(
        color: HCraftColors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(width: 1.07, color: HCraftColors.border.subtle),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // ── Header ──────────────────────────────────────────────
          SizedBox(
            height: 24,
            child: Row(
              children: [
                _NavArrow(onTap: _prevMonth, pointsRight: false),
                const Spacer(),
                _HeaderDropdown(
                  label: _monthShort[_month - 1],
                  isOpen: _showMonthPicker,
                  typo: typo,
                  onTap: () => setState(() {
                    _showMonthPicker = !_showMonthPicker;
                    _showYearPicker = false;
                  }),
                ),
                const SizedBox(width: 8),
                _HeaderDropdown(
                  label: '$_year',
                  isOpen: _showYearPicker,
                  typo: typo,
                  onTap: () => setState(() {
                    _showYearPicker = !_showYearPicker;
                    _showMonthPicker = false;
                  }),
                ),
                const Spacer(),
                _NavArrow(onTap: _nextMonth, pointsRight: true),
              ],
            ),
          ),

          // ── Month picker ────────────────────────────────────────
          if (_showMonthPicker) ...[
            const SizedBox(height: 8),
            Container(
              decoration: BoxDecoration(
                color: HCraftColors.white,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: const Color(0xFFD9D9D9)),
              ),
              child: Wrap(
                children: List.generate(12, (i) {
                  final isActive = i + 1 == _month;
                  return GestureDetector(
                    onTap: () => setState(() {
                      _month = i + 1;
                      _showMonthPicker = false;
                    }),
                    child: MouseRegion(
                      cursor: SystemMouseCursors.click,
                      child: Container(
                        width: 56,
                        height: 32,
                        decoration: BoxDecoration(
                          color: isActive ? HCraftColors.primary[600] : HCraftColors.transparent,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Center(
                          child: Text(
                            _monthShort[i],
                            style: typo.caption.regular.copyWith(
                              color: isActive ? HCraftColors.white : HCraftColors.black,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ],

          // ── Year picker ─────────────────────────────────────────
          if (_showYearPicker) ...[
            const SizedBox(height: 8),
            Container(
              height: 160,
              decoration: BoxDecoration(
                color: HCraftColors.white,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: const Color(0xFFD9D9D9)),
              ),
              child: SingleChildScrollView(
                child: Wrap(
                  children: List.generate(50, (i) {
                    final y = DateTime.now().year - 25 + i;
                    final isActive = y == _year;
                    return GestureDetector(
                      onTap: () => setState(() {
                        _year = y;
                        _showYearPicker = false;
                      }),
                      child: MouseRegion(
                        cursor: SystemMouseCursors.click,
                        child: Container(
                          width: 56,
                          height: 32,
                          decoration: BoxDecoration(
                            color: isActive ? HCraftColors.primary[600] : HCraftColors.transparent,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Center(
                            child: Text(
                              '$y',
                              style: typo.caption.regular.copyWith(
                                color: isActive ? HCraftColors.white : HCraftColors.black,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ),
          ],

          // ── Calendar grid (hidden when pickers open) ────────────
          if (!_showMonthPicker && !_showYearPicker) ...[
            const SizedBox(height: 16),

            // Weekday labels
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: _weekDays.map((d) => SizedBox(
                width: 32,
                height: 19,
                child: Center(
                  child: Text(
                    d,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: HCraftColors.text.muted,
                      fontSize: 12.8,
                      fontFamily: typo.fontFamily ?? 'Inter',
                      fontWeight: FontWeight.w400,
                      height: 1.5,
                    ),
                  ),
                ),
              )).toList(),
            ),

            // Day grid
            ...rows.map((row) => Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: row.map((cell) {
                  final isSelected = widget.selectedDate != null &&
                      _isSameDay(cell.date, widget.selectedDate!);
                  final disabled = _isDisabled(cell.date);

                  return _DayButton(
                    cell: cell,
                    isSelected: isSelected,
                    isDisabled: disabled,
                    typo: typo,
                    onTap: (!disabled && cell.isCurrentMonth)
                        ? () => widget.onDateSelected?.call(cell.date)
                        : null,
                  );
                }).toList(),
              ),
            )),
          ],
        ],
      ),
    );
  }
}

/// Internal day data.
class _DayCell {
  final int day;
  final DateTime date;
  final bool isCurrentMonth;

  const _DayCell({
    required this.day,
    required this.date,
    required this.isCurrentMonth,
  });
}

/// Month/Year header dropdown button.
class _HeaderDropdown extends StatelessWidget {
  final String label;
  final bool isOpen;
  final HCraftTypography typo;
  final VoidCallback onTap;

  const _HeaderDropdown({
    required this.label,
    required this.isOpen,
    required this.typo,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: Container(
          height: 24,
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
          decoration: BoxDecoration(
            color: isOpen ? HCraftColors.surface.hover : HCraftColors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(width: 1, color: const Color(0xFFD9D9D9)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                label,
                style: typo.small.regular.copyWith(
                  color: HCraftColors.text.primary,
                  height: 1.0,
                ),
              ),
              const SizedBox(width: 4),
              SizedBox(
                width: 12,
                height: 12,
                child: CustomPaint(painter: _SmallChevronDown()),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Nav arrow button for prev/next month.
class _NavArrow extends StatelessWidget {
  final VoidCallback onTap;
  final bool pointsRight;

  const _NavArrow({required this.onTap, required this.pointsRight});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: Opacity(
          opacity: 0.5,
          child: Container(
            width: 28,
            height: 24,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
            ),
            child: Center(
              child: SizedBox(
                width: 16,
                height: 16,
                child: CustomPaint(
                  painter: _ChevronPainter(
                    color: HCraftColors.black,
                    pointsRight: pointsRight,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Single day button (32x32).
class _DayButton extends StatefulWidget {
  final _DayCell cell;
  final bool isSelected;
  final bool isDisabled;
  final HCraftTypography typo;
  final VoidCallback? onTap;

  const _DayButton({
    required this.cell,
    required this.isSelected,
    required this.isDisabled,
    required this.typo,
    this.onTap,
  });

  @override
  State<_DayButton> createState() => _DayButtonState();
}

class _DayButtonState extends State<_DayButton> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    Color textColor;
    Border? border;

    if (widget.isSelected) {
      bgColor = HCraftColors.primary[600]!;
      textColor = HCraftColors.white;
    } else if (!widget.cell.isCurrentMonth || widget.isDisabled) {
      bgColor = HCraftColors.transparent;
      textColor = const Color(0xFFA8A8A8);
    } else if (_hovering) {
      bgColor = HCraftColors.transparent;
      textColor = HCraftColors.black;
      border = Border.all(width: 1, color: const Color(0xFFCCCCCC));
    } else {
      bgColor = HCraftColors.transparent;
      textColor = HCraftColors.black;
    }

    return MouseRegion(
      cursor: widget.onTap != null
          ? SystemMouseCursors.click
          : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(6),
            border: border,
          ),
          child: Center(
            child: Text(
              '${widget.cell.day}',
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

/// Chevron arrow painter.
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

/// Small downward chevron for dropdowns.
class _SmallChevronDown extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = HCraftColors.text.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path()
      ..moveTo(size.width * 0.2, size.height * 0.35)
      ..lineTo(size.width * 0.5, size.height * 0.65)
      ..lineTo(size.width * 0.8, size.height * 0.35);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
