import 'package:flutter/widgets.dart';
import 'package:hcraft/hcraft.dart';

/// Shared wrapper for all component previews.
class PreviewScaffold extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const PreviewScaffold({
    super.key,
    required this.title,
    required this.children,
  });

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
                title,
                style: TextStyle(
                  color: colors.text,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  fontFamily: theme.fontFamily,
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(height: 20),
              ...children,
            ],
          ),
        ),
      ),
    );
  }
}

/// Section label inside a preview.
class PreviewSection extends StatelessWidget {
  final String label;

  const PreviewSection(this.label, {super.key});

  @override
  Widget build(BuildContext context) {
    final theme = HCraftTheme.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 10),
      child: Text(
        label,
        style: TextStyle(
          color: theme.colorScheme.textMuted,
          fontSize: 11,
          fontWeight: FontWeight.w600,
          fontFamily: theme.fontFamily,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
