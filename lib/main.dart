import 'package:flutter/material.dart';
import 'models/country.dart';
import 'screens/splash_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/home_screen.dart';
import 'screens/country_details_screen.dart';
import 'screens/visa_application_form_screen.dart';
import 'screens/application_tracking_screen.dart';
import 'screens/support_screen.dart';
import 'screens/profile_screen.dart';

void main() => runApp(const VisaApp());

class VisaApp extends StatelessWidget {
  const VisaApp({super.key});

  @override
  Widget build(BuildContext context) {
    final seed = const Color(0xFF2563EB); // blue
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Visa App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: seed),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF7F7FB),
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
      ),
      initialRoute: SplashScreen.routeName,
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case SplashScreen.routeName:
            return MaterialPageRoute(builder: (_) => const SplashScreen());
          case OnboardingScreen.routeName:
            return MaterialPageRoute(builder: (_) => const OnboardingScreen());
          case HomeScreen.routeName:
            return MaterialPageRoute(builder: (_) => const HomeScreen());
          case CountryDetailsScreen.routeName:
            return MaterialPageRoute(
              builder: (_) => CountryDetailsScreen(country: settings.arguments as Country),
            );
          case VisaApplicationFormScreen.routeName:
            return MaterialPageRoute(
              builder: (_) => VisaApplicationFormScreen(country: settings.arguments as Country),
            );
          case ApplicationTrackingScreen.routeName:
            return MaterialPageRoute(builder: (_) => const ApplicationTrackingScreen());
          case SupportScreen.routeName:
            return MaterialPageRoute(builder: (_) => const SupportScreen());
          case ProfileScreen.routeName:
            return MaterialPageRoute(builder: (_) => const ProfileScreen());
          default:
            return MaterialPageRoute(
              builder: (_) => Scaffold(body: Center(child: Text('Unknown route: ${settings.name}'))),
            );
        }
      },
    );
  }
}
