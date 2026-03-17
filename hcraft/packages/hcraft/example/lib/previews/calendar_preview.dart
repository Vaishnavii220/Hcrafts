import 'package:flutter/widgets.dart';
import 'package:hcraft/hcraft.dart';
import 'preview_scaffold.dart';

class CalendarPreview extends StatefulWidget {
  const CalendarPreview({super.key});

  @override
  State<CalendarPreview> createState() => _CalendarPreviewState();
}

class _CalendarPreviewState extends State<CalendarPreview> {
  DateTime? _selected = DateTime(2025, 3, 9);

  @override
  Widget build(BuildContext context) {
    return PreviewScaffold(
      title: 'Calendar',
      children: [
        const PreviewSection('DEFAULT'),
        HCraftCalendar(
          selectedDate: _selected,
          onDateSelected: (d) => setState(() => _selected = d),
        ),
      ],
    );
  }
}
