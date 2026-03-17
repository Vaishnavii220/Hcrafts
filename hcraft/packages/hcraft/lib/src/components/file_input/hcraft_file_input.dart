import 'package:flutter/widgets.dart';

import '../../theme/hcraft_colors.dart';
import '../../theme/hcraft_theme.dart';

/// A file upload drop zone with drag-and-drop area, browse link, and file type hint.
///
/// ```dart
/// HCraftFileInput(
///   hint: 'PNG, JPG or PDF, smaller than 15MB',
///   onBrowse: () => pickFile(),
/// )
/// ```
class HCraftFileInput extends StatefulWidget {
  /// File type/size hint shown above the main text (e.g. "PNG, JPG or PDF, smaller than 15MB").
  final String hint;

  /// Called when "Browse file" is tapped.
  final VoidCallback? onBrowse;

  /// Leading text before "Browse file". Defaults to "Drag and Drop your file here or".
  final String dragText;

  /// The browse link label. Defaults to "Browse file".
  final String browseLabel;

  /// Builds a 24x24 icon widget. Receives the hint color for tinting.
  final Widget Function(Color color)? iconBuilder;

  /// Fixed width. Defaults to 433 (Figma spec).
  final double width;

  /// Fixed height. Defaults to 204 (Figma spec).
  final double height;

  const HCraftFileInput({
    super.key,
    this.hint = 'PNG, JPG or PDF, smaller than 15MB',
    this.onBrowse,
    this.dragText = 'Drag and Drop your file here or',
    this.browseLabel = 'Browse file',
    this.iconBuilder,
    this.width = 433,
    this.height = 204,
  });

  @override
  State<HCraftFileInput> createState() => _HCraftFileInputState();
}

class _HCraftFileInputState extends State<HCraftFileInput> {
  bool _browseHovering = false;

  @override
  Widget build(BuildContext context) {
    final theme = HCraftTheme.of(context);
    final typo = theme.typography;

    return Container(
      width: widget.width,
      height: widget.height,
      padding: const EdgeInsets.all(22),
      decoration: ShapeDecoration(
        color: HCraftColors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(6),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Icon.
          if (widget.iconBuilder != null)
            SizedBox(
              width: 24,
              height: 24,
              child: widget.iconBuilder!(HCraftColors.grey[200]!),
            ),

          const SizedBox(height: 14),

          // Hint text.
          Text(
            widget.hint,
            textAlign: TextAlign.center,
            style: typo.caption.regular.copyWith(
              color: HCraftColors.grey[200]!,
              height: 1.33,
            ),
          ),

          const SizedBox(height: 14),

          // Drag and drop + Browse file.
          GestureDetector(
            onTap: widget.onBrowse,
            child: MouseRegion(
              cursor: widget.onBrowse != null
                  ? SystemMouseCursors.click
                  : SystemMouseCursors.basic,
              onEnter: (_) => setState(() => _browseHovering = true),
              onExit: (_) => setState(() => _browseHovering = false),
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: widget.dragText,
                      style: typo.small.medium.copyWith(
                        color: HCraftColors.grey[700]!,
                        height: 1.43,
                      ),
                    ),
                    const TextSpan(text: ' '),
                    TextSpan(
                      text: widget.browseLabel,
                      style: typo.small.medium.copyWith(
                        color: HCraftColors.primary[500]!,
                        height: 1.43,
                        decoration: _browseHovering
                            ? TextDecoration.underline
                            : TextDecoration.none,
                      ),
                    ),
                  ],
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
