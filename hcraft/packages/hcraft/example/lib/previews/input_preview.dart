import 'package:flutter/widgets.dart';
import 'package:hcraft/hcraft.dart';
import 'preview_scaffold.dart';

class InputPreview extends StatelessWidget {
  const InputPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return PreviewScaffold(
      title: 'Input',
      children: [
        const PreviewSection('DEFAULT'),
        const SizedBox(
          width: 320,
          child: HCraftInput(label: 'Email', placeholder: 'you@example.com'),
        ),
        const PreviewSection('PASSWORD'),
        const SizedBox(
          width: 320,
          child: HCraftInput(label: 'Password', variant: HCraftInputVariant.password),
        ),
        const PreviewSection('ERROR'),
        const SizedBox(
          width: 320,
          child: HCraftInput(
            label: 'Username',
            variant: HCraftInputVariant.error,
            errorText: 'Username is already taken',
          ),
        ),
        const PreviewSection('DISABLED'),
        const SizedBox(
          width: 320,
          child: HCraftInput(label: 'Disabled', variant: HCraftInputVariant.disabled),
        ),
      ],
    );
  }
}
