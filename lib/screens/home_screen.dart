import 'package:flutter/material.dart';
import '../models/sample_data.dart';
import '../models/country.dart';
import '../widgets/app_bottom_nav.dart';
import '../widgets/section_title.dart';
import 'country_details_screen.dart';

class HomeScreen extends StatefulWidget {
  static const routeName = '/home';
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _q = '';

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final list = featuredCountries
        .where((c) => c.name.toLowerCase().contains(_q.trim().toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home', style: TextStyle(fontWeight: FontWeight.w800)),
      ),
      bottomNavigationBar: const AppBottomNav(currentIndex: 0),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [cs.primary, cs.primary.withOpacity(0.75)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Start your visa process',
                    style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800)),
                const SizedBox(height: 6),
                Text('Choose a country, check requirements, and track status.',
                    style: TextStyle(color: Colors.white.withOpacity(0.9))),
                const SizedBox(height: 12),
                TextField(
                  onChanged: (v) => setState(() => _q = v),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    hintText: 'Search countries',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SectionTitle(
            title: 'Featured countries',
            trailing: Text('${list.length}', style: TextStyle(color: Colors.black.withOpacity(0.55))),
          ),
          const SizedBox(height: 10),
          ...list.map((c) => _CountryCard(country: c)),
          const SizedBox(height: 12),
          SectionTitle(title: 'Quick actions'),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(child: _QuickCard(icon: Icons.description_outlined, title: 'Checklist', subtitle: 'Documents')),
              const SizedBox(width: 10),
              Expanded(child: _QuickCard(icon: Icons.access_time, title: 'Tracking', subtitle: 'Status')),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(child: _QuickCard(icon: Icons.headset_mic_outlined, title: 'Support', subtitle: 'Help')),
              const SizedBox(width: 10),
              Expanded(child: _QuickCard(icon: Icons.person_outline, title: 'Profile', subtitle: 'Account')),
            ],
          ),
        ],
      ),
    );
  }
}

class _CountryCard extends StatelessWidget {
  final Country country;
  const _CountryCard({required this.country});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => Navigator.of(context).pushNamed(CountryDetailsScreen.routeName, arguments: country),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Text(country.flag, style: const TextStyle(fontSize: 28)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(country.name, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
                    const SizedBox(height: 4),
                    Text(country.processingTime, style: TextStyle(color: Colors.black.withOpacity(0.55))),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuickCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _QuickCard({required this.icon, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(color: cs.primary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)),
              child: Icon(icon, color: cs.primary),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
                  Text(subtitle, style: TextStyle(color: Colors.black.withOpacity(0.55))),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
