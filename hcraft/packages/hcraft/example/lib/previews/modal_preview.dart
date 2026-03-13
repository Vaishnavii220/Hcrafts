import 'package:flutter/widgets.dart';
import 'package:hcraft/hcraft.dart';
import 'preview_scaffold.dart';

class ModalPreview extends StatelessWidget {
  const ModalPreview({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = HCraftTheme.of(context).colorScheme;

    return PreviewScaffold(
      title: 'Modal',
      children: [
        const PreviewSection('DEFAULT'),
        HCraftButton(
          label: 'Open Modal',
          onPressed: () {
            HCraftModal.show(
              context,
              title: Text('Edit Profile',
                  style: TextStyle(color: colors.text)),
              child: Text('Modal body content goes here.',
                  style: TextStyle(color: colors.text, fontSize: 13)),
              footer: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  HCraftButton(
                    label: 'Cancel',
                    variant: HCraftButtonVariant.ghost,
                    size: HCraftButtonSize.sm,
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  const SizedBox(width: 8),
                  HCraftButton(
                    label: 'Save',
                    size: HCraftButtonSize.sm,
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            );
          },
        ),
        const PreviewSection('CONFIRMATION'),
        HCraftButton(
          label: 'Delete Item',
          variant: HCraftButtonVariant.destructive,
          onPressed: () {
            HCraftModal.show(
              context,
              variant: HCraftModalVariant.confirmation,
              title: Text('Are you sure?',
                  style: TextStyle(color: colors.text)),
              child: Text(
                'This action cannot be undone. This will permanently delete the item.',
                style: TextStyle(color: colors.textMuted, fontSize: 13),
              ),
              footer: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  HCraftButton(
                    label: 'Cancel',
                    variant: HCraftButtonVariant.outline,
                    size: HCraftButtonSize.sm,
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  const SizedBox(width: 8),
                  HCraftButton(
                    label: 'Delete',
                    variant: HCraftButtonVariant.destructive,
                    size: HCraftButtonSize.sm,
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}
