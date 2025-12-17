import 'package:flutter/material.dart';
import '../widgets/app_bottom_nav.dart';
import '../widgets/section_title.dart';

class SupportScreen extends StatelessWidget {
  static const routeName = '/support';
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final faqs = const [
      ('How long does visa processing take?', 'It depends on the country and visa type. Check the processing time on the country page.'),
      ('Can I save my application?', 'Yes. In this demo it is not persisted, but the flow is prepared for saving.'),
      ('Do you provide consultation?', 'Support can guide you through the checklist and common mistakes.'),
    ];

    return Scaffold(
      bottomNavigationBar: const AppBottomNav(currentIndex: 2),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Header like your screenshot
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: cs.primary,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 6),
                  const Text('Support & Help', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900)),
                  const SizedBox(height: 6),
                  Text('We are here to assist you',
                      style: TextStyle(color: Colors.white.withOpacity(0.9))),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: _SupportCard(
                  color: const Color(0xFF16A34A),
                  icon: Icons.chat_bubble_outline,
                  title: 'Start Live Chat',
                  subtitle: 'Available 24/7',
                )),
                const SizedBox(width: 10),
                Expanded(child: _SupportCard(
                  color: cs.primary,
                  icon: Icons.mail_outline,
                  title: 'Email Support',
                  subtitle: 'support@visaflow.com',
                )),
              ],
            ),
            const SizedBox(height: 10),
            _SupportCard(
              color: const Color(0xFF6B7280),
              icon: Icons.phone_outlined,
              title: 'Call Us',
              subtitle: '+1 (800) 123-4567',
              fullWidth: true,
            ),
            const SizedBox(height: 14),
            const SectionTitle(title: 'Frequently Asked Questions'),
            const SizedBox(height: 8),
            ...faqs.map((f) => Card(
                  child: ExpansionTile(
                    title: Text(f.$1, style: const TextStyle(fontWeight: FontWeight.w700)),
                    childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    children: [Text(f.$2)],
                  ),
                )),
          ],
        ),
      ),
    );
  }
}

class _SupportCard extends StatelessWidget {
  final Color color;
  final IconData icon;
  final String title;
  final String subtitle;
  final bool fullWidth;

  const _SupportCard({
    required this.color,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.fullWidth = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(14)),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
                  const SizedBox(height: 4),
                  Text(subtitle, style: TextStyle(color: Colors.black.withOpacity(0.55))),
                ],
              ),
            ),
            const Icon(Icons.chevron_right),
          ],
        ),
      ),
    );
  }
}
