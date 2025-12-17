import 'package:flutter/material.dart';
import '../widgets/app_bottom_nav.dart';
import '../widgets/section_title.dart';

class ApplicationTrackingScreen extends StatelessWidget {
  static const routeName = '/tracking';
  const ApplicationTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = const [
      ('Turkey Tourist Visa', 'In review', Icons.access_time, Color(0xFF2563EB)),
      ('Germany Schengen', 'Approved', Icons.check_circle_outline, Color(0xFF16A34A)),
      ('USA B1/B2', 'Missing documents', Icons.error_outline, Color(0xFFDC2626)),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Tracking', style: TextStyle(fontWeight: FontWeight.w800))),
      bottomNavigationBar: const AppBottomNav(currentIndex: 1),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SectionTitle(title: 'Your applications'),
          const SizedBox(height: 10),
          ...items.map((it) => Card(
                child: ListTile(
                  leading: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: it.$4.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(it.$3, color: it.$4),
                  ),
                  title: Text(it.$1, style: const TextStyle(fontWeight: FontWeight.w800)),
                  subtitle: Text(it.$2),
                ),
              )),
        ],
      ),
    );
  }
}
