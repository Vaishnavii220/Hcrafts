import 'package:flutter/widgets.dart';
import 'package:hcraft/hcraft.dart';
import 'preview_scaffold.dart';

class TabsPreview extends StatefulWidget {
  const TabsPreview({super.key});

  @override
  State<TabsPreview> createState() => _TabsPreviewState();
}

class _TabsPreviewState extends State<TabsPreview> {
  int _underline = 0;
  int _pill = 0;
  int _def = 0;

  @override
  Widget build(BuildContext context) {
    final colors = HCraftTheme.of(context).colorScheme;
    text(String s) => Text(s, style: TextStyle(color: colors.text, fontSize: 13));

    return PreviewScaffold(
      title: 'Tabs',
      children: [
        const PreviewSection('UNDERLINE'),
        HCraftTabs(
          variant: HCraftTabVariant.underline,
          tabs: const [
            HCraftTab(label: 'Overview'),
            HCraftTab(label: 'Analytics'),
            HCraftTab(label: 'Settings'),
          ],
          selectedIndex: _underline,
          onChanged: (i) => setState(() => _underline = i),
          children: [text('Overview content'), text('Analytics content'), text('Settings content')],
        ),
        const PreviewSection('PILL'),
        HCraftTabs(
          variant: HCraftTabVariant.pill,
          tabs: const [
            HCraftTab(label: 'Day'),
            HCraftTab(label: 'Week'),
            HCraftTab(label: 'Month'),
          ],
          selectedIndex: _pill,
          onChanged: (i) => setState(() => _pill = i),
        ),
        const PreviewSection('DEFAULT'),
        HCraftTabs(
          variant: HCraftTabVariant.defaultTab,
          tabs: const [
            HCraftTab(label: 'Code'),
            HCraftTab(label: 'Preview'),
            HCraftTab(label: 'Docs', enabled: false),
          ],
          selectedIndex: _def,
          onChanged: (i) => setState(() => _def = i),
        ),
      ],
    );
  }
}
