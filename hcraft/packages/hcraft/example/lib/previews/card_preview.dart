import 'package:flutter/widgets.dart';
import 'package:hcraft/hcraft.dart';
import 'preview_scaffold.dart';

class CardPreview extends StatelessWidget {
  const CardPreview({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = HCraftTheme.of(context).colorScheme;

    return PreviewScaffold(
      title: 'Card',
      children: [
        const PreviewSection('DEFAULT'),
        HCraftCard(
          child: Text('Default card with subtle border and shadow.', style: TextStyle(color: colors.text, fontSize: 13)),
        ),
        const PreviewSection('BORDERED'),
        HCraftCard(
          variant: HCraftCardVariant.bordered,
          child: Text('Bordered card — thicker border, no shadow.', style: TextStyle(color: colors.text, fontSize: 13)),
        ),
        const PreviewSection('ELEVATED'),
        HCraftCard(
          variant: HCraftCardVariant.elevated,
          child: Text('Elevated card with prominent shadow.', style: TextStyle(color: colors.text, fontSize: 13)),
        ),
        const PreviewSection('CLICKABLE'),
        HCraftCard(
          variant: HCraftCardVariant.clickable,
          onTap: () {},
          child: Text('Clickable card — hover to lift, press to scale.', style: TextStyle(color: colors.text, fontSize: 13)),
        ),
        const PreviewSection('WITH HEADER & FOOTER'),
        HCraftCard(
          header: Text('Settings', style: TextStyle(color: colors.text, fontSize: 14, fontWeight: FontWeight.w600)),
          footer: Text('Last updated: just now', style: TextStyle(color: colors.textMuted, fontSize: 12)),
          child: Text('Card body content goes here.', style: TextStyle(color: colors.text, fontSize: 13)),
        ),
      ],
    );
  }
}
