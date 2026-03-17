import 'package:flutter/widgets.dart';
import 'package:hcraft/hcraft.dart';

class GalleryPage extends StatelessWidget {
  const GalleryPage({super.key});

  static const _components = [
    ('Accordion', '/accordion'),
    ('Button', '/button'),
    ('Input', '/input'),
    ('Badge', '/badge'),
    ('Calendar', '/calendar'),
    ('Card', '/card'),
    ('Alert', '/alert'),
    ('Avatar', '/avatar'),
    ('Checkbox', '/checkbox'),
    ('Switch', '/switch'),
    ('Dropdown', '/dropdown'),
    ('Modal', '/modal'),
    ('Pagination', '/pagination'),
    ('Toast', '/toast'),
    ('Progress', '/progress'),
    ('Tabs', '/tabs'),
    ('Chip', '/chip'),
    ('Skeleton', '/skeleton'),
    ('File Input', '/file-input'),
    ('Header', '/header'),
    ('Meetscribe', '/meetscribe'),
    ('Sidebar', '/sidebar'),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = HCraftTheme.of(context);
    final colors = theme.colorScheme;

    return Container(
      color: colors.background,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'HCraft',
                style: TextStyle(
                  color: colors.text,
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  fontFamily: theme.fontFamily,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '15 production-ready Flutter components',
                style: TextStyle(
                  color: colors.textMuted,
                  fontSize: 14,
                  fontFamily: theme.fontFamily,
                ),
              ),
              const SizedBox(height: 24),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _components.map((c) {
                  return HCraftButton(
                    label: c.$1,
                    variant: HCraftButtonVariant.outline,
                    size: HCraftButtonSize.sm,
                    onPressed: () =>
                        Navigator.of(context).pushNamed(c.$2),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
