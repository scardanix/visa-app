import 'package:flutter/material.dart';
import '../models/country.dart';
import '../widgets/section_title.dart';
import 'visa_application_form_screen.dart';

class CountryDetailsScreen extends StatelessWidget {
  static const routeName = '/country';
  final Country country;
  const CountryDetailsScreen({super.key, required this.country});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: Text(country.name, style: const TextStyle(fontWeight: FontWeight.w800))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(country.flag, style: const TextStyle(fontSize: 34)),
                  const SizedBox(width: 12),
                  Expanded(child: Text(country.description, style: const TextStyle(fontSize: 15))),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SectionTitle(title: 'Visa types'),
                  const SizedBox(height: 8),
                  Wrap(spacing: 8, runSpacing: 8, children: [
                    for (final t in country.visaTypes) Chip(label: Text(t)),
                  ]),
                  const SizedBox(height: 12),
                  const Text('Requirements', style: TextStyle(fontWeight: FontWeight.w800)),
                  const SizedBox(height: 8),
                  ...country.requirements.map((r) => Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Row(
                          children: [
                            Icon(Icons.check_circle_outline, size: 18, color: cs.primary),
                            const SizedBox(width: 8),
                            Expanded(child: Text(r)),
                          ],
                        ),
                      )),
                  const SizedBox(height: 10),
                  Text('Processing time: ${country.processingTime}'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          ElevatedButton.icon(
            onPressed: () => Navigator.of(context).pushNamed(VisaApplicationFormScreen.routeName, arguments: country),
            icon: const Icon(Icons.description_outlined),
            label: const Text('Start application'),
            style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14)),
          ),
        ],
      ),
    );
  }
}
