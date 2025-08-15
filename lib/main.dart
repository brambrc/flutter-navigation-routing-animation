import 'package:flutter/material.dart';

// Import all the pages we'll create for our examples
import 'pages/home_page.dart';
import 'pages/basic_navigation_page.dart';
import 'pages/named_routes_page.dart';
import 'pages/route_parameters_page.dart';
import 'pages/custom_transitions_page.dart';
import 'pages/hero_animations_page.dart';
import 'pages/implicit_animations_page.dart';
import 'pages/explicit_animations_page.dart';

// Additional pages for named routes examples
import 'pages/named_routes_page.dart' show ProfilePage, SettingsPage, AboutPage, ContactPage;

void main() {
  runApp(const NavigationDemoApp());
}

/// Main app class that sets up routing and theme
/// 
/// This app demonstrates three key Flutter concepts:
/// 1. Navigation - Moving between screens/pages
/// 2. Routing - Managing app navigation structure 
/// 3. Animation - Adding visual transitions and effects
class NavigationDemoApp extends StatelessWidget {
  const NavigationDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Navigation, Routing & Animation Demo',
      
      // Define a custom theme for our app
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          elevation: 4,
        ),
      ),
      
      // Set the home page
      home: const HomePage(),
      
      // Define named routes for easy navigation
      // Named routes are useful for:
      // - Cleaner navigation code
      // - Deep linking support
      // - Better organization in larger apps
      routes: {
        '/basic-navigation': (context) => const BasicNavigationPage(),
        '/named-routes': (context) => const NamedRoutesPage(),
        '/route-parameters': (context) => const RouteParametersPage(),
        '/custom-transitions': (context) => const CustomTransitionsPage(),
        '/hero-animations': (context) => const HeroAnimationsPage(),
        '/implicit-animations': (context) => const ImplicitAnimationsPage(),
        '/explicit-animations': (context) => const ExplicitAnimationsPage(),
        
        // Named routes examples
        '/profile': (context) => const ProfilePage(),
        '/settings': (context) => const SettingsPage(),
        '/about': (context) => const AboutPage(),
        '/contact': (context) => const ContactPage(),
      },
      
      // Handle unknown routes gracefully
      onUnknownRoute: (settings) {
        return MaterialPageRoute(
          builder: (context) => Scaffold(
            appBar: AppBar(title: const Text('Page Not Found')),
            body: const Center(
              child: Text(
                'Sorry, this page doesn\'t exist!',
                style: TextStyle(fontSize: 18),
              ),
            ),
          ),
        );
      },
    );
  }
}