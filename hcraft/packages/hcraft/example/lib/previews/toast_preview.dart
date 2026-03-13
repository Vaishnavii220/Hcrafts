import 'package:flutter/widgets.dart';
import 'package:hcraft/hcraft.dart';
import 'preview_scaffold.dart';

class ToastPreview extends StatelessWidget {
  const ToastPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return PreviewScaffold(
      title: 'Toast',
      children: [
        const PreviewSection('VARIANTS'),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            HCraftButton(
              label: 'Success',
              size: HCraftButtonSize.sm,
              onPressed: () => HCraftToast.show(
                context,
                message: 'File uploaded',
                description: 'report_q4.pdf uploaded successfully.',
                variant: HCraftToastVariant.success,
              ),
            ),
            HCraftButton(
              label: 'Error',
              variant: HCraftButtonVariant.destructive,
              size: HCraftButtonSize.sm,
              onPressed: () => HCraftToast.show(
                context,
                message: 'Upload failed',
                description: 'Please check your connection and try again.',
                variant: HCraftToastVariant.error,
              ),
            ),
            HCraftButton(
              label: 'Info',
              variant: HCraftButtonVariant.outline,
              size: HCraftButtonSize.sm,
              onPressed: () => HCraftToast.show(
                context,
                message: 'New version available',
                description: 'Update to v2.0 for the latest features.',
                variant: HCraftToastVariant.info,
              ),
            ),
            HCraftButton(
              label: 'Warning',
              variant: HCraftButtonVariant.secondary,
              size: HCraftButtonSize.sm,
              onPressed: () => HCraftToast.show(
                context,
                message: 'Low storage',
                description: 'You have less than 100 MB remaining.',
                variant: HCraftToastVariant.warning,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
