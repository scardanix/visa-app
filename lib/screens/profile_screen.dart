import 'package:flutter/material.dart';
import '../widgets/app_bottom_nav.dart';
import '../widgets/section_title.dart';

class ProfileScreen extends StatelessWidget {
  static const routeName = '/profile';
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile', style: TextStyle(fontWeight: FontWeight.w800))),
      bottomNavigationBar: const AppBottomNav(currentIndex: 3),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const CircleAvatar(radius: 28, child: Icon(Icons.person)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Daniyar Abdilov', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
                        const SizedBox(height: 4),
                        Text('daniyar@example.com', style: TextStyle(color: Colors.black.withOpacity(0.55))),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          const SectionTitle(title: 'Saved applications'),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: const [
                ListTile(
                  leading: Icon(Icons.description_outlined),
                  title: Text('Turkey Tourist Visa'),
                  subtitle: Text('Draft'),
                  trailing: Icon(Icons.chevron_right),
                ),
                Divider(height: 0),
                ListTile(
                  leading: Icon(Icons.description_outlined),
                  title: Text('Germany Schengen'),
                  subtitle: Text('Submitted'),
                  trailing: Icon(Icons.chevron_right),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const SectionTitle(title: 'Settings'),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: const [
                ListTile(leading: Icon(Icons.settings_outlined), title: Text('App settings'), trailing: Icon(Icons.chevron_right)),
                Divider(height: 0),
                ListTile(leading: Icon(Icons.help_outline), title: Text('Help'), trailing: Icon(Icons.chevron_right)),
                Divider(height: 0),
                ListTile(leading: Icon(Icons.logout), title: Text('Logout'), trailing: Icon(Icons.chevron_right)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
