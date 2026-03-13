import 'package:flutter/widgets.dart';
import 'package:hcraft/hcraft.dart';
import 'preview_scaffold.dart';

class CheckboxPreview extends StatefulWidget {
  const CheckboxPreview({super.key});

  @override
  State<CheckboxPreview> createState() => _CheckboxPreviewState();
}

class _CheckboxPreviewState extends State<CheckboxPreview> {
  var _state1 = HCraftCheckboxState.unchecked;
  var _state2 = HCraftCheckboxState.checked;
  final _state3 = HCraftCheckboxState.indeterminate;

  @override
  Widget build(BuildContext context) {
    return PreviewScaffold(
      title: 'Checkbox',
      children: [
        const PreviewSection('DEFAULT'),
        HCraftCheckbox(
          value: _state1,
          label: 'Accept terms and conditions',
          onChanged: (s) => setState(() => _state1 = s),
        ),
        const SizedBox(height: 12),
        HCraftCheckbox(
          value: _state2,
          label: 'Send me marketing emails',
          description: 'We\'ll only send relevant updates.',
          onChanged: (s) => setState(() => _state2 = s),
        ),
        const PreviewSection('INDETERMINATE'),
        HCraftCheckbox(
          value: _state3,
          label: 'Select all',
          onChanged: (_) {},
        ),
        const PreviewSection('DISABLED'),
        const HCraftCheckbox(
          value: HCraftCheckboxState.checked,
          label: 'Disabled checked',
          disabled: true,
        ),
        const SizedBox(height: 8),
        const HCraftCheckbox(
          value: HCraftCheckboxState.unchecked,
          label: 'Disabled unchecked',
          disabled: true,
        ),
      ],
    );
  }
}
