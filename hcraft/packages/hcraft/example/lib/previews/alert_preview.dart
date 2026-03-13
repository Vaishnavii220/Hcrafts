import 'package:flutter/widgets.dart';
import 'package:hcraft/hcraft.dart';
import 'preview_scaffold.dart';

class AlertPreview extends StatelessWidget {
  const AlertPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return PreviewScaffold(
      title: 'Alert',
      children: [
        const PreviewSection('INFO'),
        const HCraftAlert(
          variant: HCraftAlertVariant.info,
          title: 'Info',
          description: 'This is an informational alert message.',
        ),
        const PreviewSection('SUCCESS'),
        const HCraftAlert(
          variant: HCraftAlertVariant.success,
          title: 'Success',
          description: 'Your changes have been saved successfully.',
        ),
        const PreviewSection('WARNING'),
        const HCraftAlert(
          variant: HCraftAlertVariant.warning,
          title: 'Warning',
          description: 'Your session will expire in 5 minutes.',
        ),
        const PreviewSection('ERROR'),
        const HCraftAlert(
          variant: HCraftAlertVariant.error,
          title: 'Error',
          description: 'Something went wrong. Please try again.',
        ),
        const PreviewSection('DISMISSIBLE WITH ACTION'),
        HCraftAlert(
          variant: HCraftAlertVariant.error,
          description: 'Failed to save changes.',
          dismissible: true,
          action: HCraftButton(
            label: 'Retry',
            variant: HCraftButtonVariant.destructive,
            size: HCraftButtonSize.sm,
            onPressed: () {},
          ),
        ),
      ],
    );
  }
}
