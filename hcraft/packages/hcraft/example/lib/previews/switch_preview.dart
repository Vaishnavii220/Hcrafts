import 'package:flutter/widgets.dart';
import 'package:hcraft/hcraft.dart';
import 'preview_scaffold.dart';

class SwitchPreview extends StatefulWidget {
  const SwitchPreview({super.key});

  @override
  State<SwitchPreview> createState() => _SwitchPreviewState();
}

class _SwitchPreviewState extends State<SwitchPreview> {
  bool _v1 = true;
  bool _v2 = false;

  @override
  Widget build(BuildContext context) {
    return PreviewScaffold(
      title: 'Switch',
      children: [
        const PreviewSection('DEFAULT'),
        HCraftSwitch(
          value: _v1,
          label: 'Dark mode',
          description: 'Toggle dark theme across the app.',
          onChanged: (v) => setState(() => _v1 = v),
        ),
        const SizedBox(height: 12),
        HCraftSwitch(
          value: _v2,
          label: 'Notifications',
          onChanged: (v) => setState(() => _v2 = v),
        ),
        const PreviewSection('DISABLED'),
        const HCraftSwitch(
          value: true,
          label: 'Enabled (disabled)',
          disabled: true,
        ),
        const SizedBox(height: 8),
        const HCraftSwitch(
          value: false,
          label: 'Disabled (disabled)',
          disabled: true,
        ),
      ],
    );
  }
}
