import 'package:flutter/widgets.dart';
import 'package:hcraft/hcraft.dart';
import 'preview_scaffold.dart';

class CheckboxPreview extends StatefulWidget {
  const CheckboxPreview({super.key});

  @override
  State<CheckboxPreview> createState() => _CheckboxPreviewState();
}

class _CheckboxPreviewState extends State<CheckboxPreview> {
  var _standaloneChecked = true;
  var _standaloneUnchecked = false;
  final _listChecks = [true, false, false, true, false];

  @override
  Widget build(BuildContext context) {
    return PreviewScaffold(
      title: 'Checkbox',
      children: [
        const PreviewSection('STANDALONE'),
        Wrap(
          spacing: 24,
          runSpacing: 12,
          children: [
            HCraftCheckbox(
              value: _standaloneChecked,
              label: 'Checked',
              onChanged: (v) => setState(() => _standaloneChecked = v),
            ),
            HCraftCheckbox(
              value: _standaloneUnchecked,
              label: 'Unchecked',
              onChanged: (v) => setState(() => _standaloneUnchecked = v),
            ),
            const HCraftCheckbox(
              value: false,
              label: 'Disabled',
              disabled: true,
            ),
            const HCraftCheckbox(
              value: true,
              label: 'Disabled checked',
              disabled: true,
            ),
          ],
        ),

        const PreviewSection('CHECKBOX LIST (IN ACCORDION)'),
        HCraftAccordion(
          title: 'Checkbox',
          initiallyExpanded: true,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var i = 0; i < _listChecks.length; i++) ...[
                HCraftCheckbox(
                  value: _listChecks[i],
                  label: 'Text',
                  onChanged: (v) => setState(() => _listChecks[i] = v),
                ),
                if (i < _listChecks.length - 1) const SizedBox(height: 10),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
