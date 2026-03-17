import 'package:flutter/widgets.dart';
import 'package:hcraft/hcraft.dart';
import 'preview_scaffold.dart';

class DropdownPreview extends StatefulWidget {
  const DropdownPreview({super.key});

  @override
  State<DropdownPreview> createState() => _DropdownPreviewState();
}

class _DropdownPreviewState extends State<DropdownPreview> {
  String? _single = 'monthly';
  List<String> _multi = ['weekly'];

  static const _periodItems = [
    HCraftDropdownItem(value: 'today', label: 'Today'),
    HCraftDropdownItem(value: 'weekly', label: 'Weekly'),
    HCraftDropdownItem(value: 'monthly', label: 'Monthly'),
    HCraftDropdownItem(value: 'quarterly', label: 'Quarterly'),
    HCraftDropdownItem(value: 'half_yearly', label: 'Half yearly'),
    HCraftDropdownItem(value: 'yearly', label: 'Yearly'),
  ];

  @override
  Widget build(BuildContext context) {
    return PreviewScaffold(
      title: 'Dropdown',
      children: [
        const PreviewSection('DEFAULT'),
        HCraftDropdown<String>(
          width: 160,
          placeholder: 'Monthly',
          items: _periodItems,
          value: _single,
          onChanged: (v) => setState(() => _single = v),
        ),
        const PreviewSection('WITH LABEL'),
        HCraftDropdown<String>(
          width: 160,
          label: 'Period',
          placeholder: 'Select period',
          items: _periodItems,
          value: _single,
          onChanged: (v) => setState(() => _single = v),
        ),
        const PreviewSection('MULTI-SELECT'),
        HCraftDropdown<String>(
          width: 160,
          placeholder: 'Select periods',
          multiSelect: true,
          items: _periodItems,
          values: _multi,
          onMultiChanged: (v) => setState(() => _multi = v),
        ),
        const PreviewSection('DISABLED'),
        HCraftDropdown<String>(
          width: 160,
          placeholder: 'Monthly',
          disabled: true,
          items: _periodItems,
        ),
      ],
    );
  }
}
