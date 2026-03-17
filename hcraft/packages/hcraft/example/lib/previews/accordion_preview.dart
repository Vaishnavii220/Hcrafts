import 'package:flutter/widgets.dart';
import 'package:hcraft/hcraft.dart';
import 'preview_scaffold.dart';

class AccordionPreview extends StatelessWidget {
  const AccordionPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return PreviewScaffold(
      title: 'Accordion',
      children: [
        const PreviewSection('DEFAULT'),
        HCraftAccordionGroup(
          children: [
            HCraftAccordion(
              title: 'What is your refund policy?',
              initiallyExpanded: true,
              child: Text(
                'Answer the frequently asked question in a simple sentence, a longish paragraph, or even in a list.',
              ),
            ),
            HCraftAccordion(
              title: 'How do I cancel my subscription?',
              child: Text(
                'You can cancel your subscription at any time from your account settings. Your access will continue until the end of the current billing period.',
              ),
            ),
            HCraftAccordion(
              title: 'Do you offer team plans?',
              child: Text(
                'Yes, we offer team plans starting from 5 members. Contact our sales team for custom pricing and enterprise features.',
              ),
            ),
          ],
        ),
      ],
    );
  }
}
