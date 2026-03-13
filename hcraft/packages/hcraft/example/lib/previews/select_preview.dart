import 'package:flutter/widgets.dart';
import 'package:hcraft/hcraft.dart';
import 'preview_scaffold.dart';

class SelectPreview extends StatefulWidget {
  const SelectPreview({super.key});

  @override
  State<SelectPreview> createState() => _SelectPreviewState();
}

class _SelectPreviewState extends State<SelectPreview> {
  String? _single = 'flutter';
  List<String> _multi = ['dart'];

  @override
  Widget build(BuildContext context) {
    return PreviewScaffold(
      title: 'Select',
      children: [
        const PreviewSection('DEFAULT'),
        SizedBox(
          width: 320,
          child: HCraftSelect<String>(
            label: 'Framework',
            placeholder: 'Choose a framework',
            items: const [
              HCraftSelectItem(value: 'flutter', label: 'Flutter'),
              HCraftSelectItem(value: 'react', label: 'React Native'),
              HCraftSelectItem(value: 'swift', label: 'SwiftUI'),
              HCraftSelectItem(value: 'kotlin', label: 'Kotlin Multiplatform'),
            ],
            value: _single,
            onChanged: (v) => setState(() => _single = v),
          ),
        ),
        const PreviewSection('SEARCHABLE'),
        SizedBox(
          width: 320,
          child: HCraftSelect<String>(
            label: 'Country',
            placeholder: 'Search countries...',
            searchable: true,
            items: const [
              HCraftSelectItem(value: 'us', label: 'United States'),
              HCraftSelectItem(value: 'uk', label: 'United Kingdom'),
              HCraftSelectItem(value: 'in', label: 'India'),
              HCraftSelectItem(value: 'de', label: 'Germany'),
              HCraftSelectItem(value: 'jp', label: 'Japan'),
              HCraftSelectItem(value: 'au', label: 'Australia'),
            ],
            onChanged: (_) {},
          ),
        ),
        const PreviewSection('MULTI-SELECT'),
        SizedBox(
          width: 320,
          child: HCraftSelect<String>(
            label: 'Skills',
            placeholder: 'Select skills',
            multiSelect: true,
            items: const [
              HCraftSelectItem(value: 'dart', label: 'Dart'),
              HCraftSelectItem(value: 'flutter', label: 'Flutter'),
              HCraftSelectItem(value: 'firebase', label: 'Firebase'),
              HCraftSelectItem(value: 'graphql', label: 'GraphQL'),
            ],
            values: _multi,
            onMultiChanged: (v) => setState(() => _multi = v),
          ),
        ),
        const PreviewSection('DISABLED'),
        SizedBox(
          width: 320,
          child: HCraftSelect<String>(
            label: 'Disabled',
            disabled: true,
            items: const [
              HCraftSelectItem(value: 'a', label: 'Option A'),
            ],
          ),
        ),
      ],
    );
  }
}
