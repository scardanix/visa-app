import 'package:flutter/material.dart';
import '../screens/home_screen.dart';
import '../screens/application_tracking_screen.dart';
import '../screens/support_screen.dart';
import '../screens/profile_screen.dart';

class AppBottomNav extends StatelessWidget {
  final int currentIndex;
  const AppBottomNav({super.key, required this.currentIndex});

  void _go(BuildContext context, int index) {
    if (index == currentIndex) return;

    final route = switch (index) {
      0 => HomeScreen.routeName,
      1 => ApplicationTrackingScreen.routeName,
      2 => SupportScreen.routeName,
      _ => ProfileScreen.routeName,
    };

    Navigator.of(context).pushNamedAndRemoveUntil(route, (r) => false);
  }

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: currentIndex,
      onDestinationSelected: (i) => _go(context, i),
      destinations: const [
        NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
        NavigationDestination(icon: Icon(Icons.access_time), label: 'Tracking'),
        NavigationDestination(icon: Icon(Icons.headset_mic_outlined), label: 'Support'),
        NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profile'),
      ],
    );
  }
}
