import 'package:flutter/widgets.dart';
import 'package:hcraft/hcraft.dart';
import 'preview_scaffold.dart';

class MeetscribePreview extends StatelessWidget {
  const MeetscribePreview({super.key});

  @override
  Widget build(BuildContext context) {
    return PreviewScaffold(
      title: 'Meetscribe',
      children: [
        const PreviewSection('SMALL'),
        const HCraftMeetscribe(size: HCraftMeetscribeSize.sm),
        const SizedBox(height: 16),
        const PreviewSection('MEDIUM (DEFAULT)'),
        const HCraftMeetscribe(),
        const SizedBox(height: 16),
        const PreviewSection('LARGE'),
        const HCraftMeetscribe(size: HCraftMeetscribeSize.lg),
      ],
    );
  }
}
