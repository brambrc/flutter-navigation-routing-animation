import 'package:flutter/material.dart';

/// Home page that serves as the main menu for all navigation, routing, and animation examples
/// 
/// This page demonstrates:
/// - Basic UI layout with ListView
/// - Navigation to different example pages
/// - Material Design components
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Navigation, Routing & Animation Examples'),
        centerTitle: true,
      ),
      body: Container(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Introduction text
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome to Flutter Navigation Demo!',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'This app demonstrates key concepts in Flutter development:\n'
                      '• Navigation - Moving between screens\n'
                      '• Routing - Managing app structure\n'
                      '• Animation - Adding visual effects',
                      style: TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            
            // Section title
            const Text(
              'Choose an example to explore:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            
            // List of navigation examples
            Expanded(
              child: ListView(
                children: [
                  _buildExampleCard(
                    context,
                    title: 'Basic Navigation',
                    description: 'Push, pop, and simple page transitions',
                    icon: Icons.arrow_forward,
                    route: '/basic-navigation',
                    color: Colors.blue,
                  ),
                  _buildExampleCard(
                    context,
                    title: 'Named Routes',
                    description: 'Using named routes for cleaner navigation',
                    icon: Icons.route,
                    route: '/named-routes',
                    color: Colors.green,
                  ),
                  _buildExampleCard(
                    context,
                    title: 'Route Parameters',
                    description: 'Passing data between pages',
                    icon: Icons.data_object,
                    route: '/route-parameters',
                    color: Colors.orange,
                  ),
                  _buildExampleCard(
                    context,
                    title: 'Custom Transitions',
                    description: 'Creating custom page transition animations',
                    icon: Icons.transform,
                    route: '/custom-transitions',
                    color: Colors.purple,
                  ),
                  _buildExampleCard(
                    context,
                    title: 'Hero Animations',
                    description: 'Shared element transitions between pages',
                    icon: Icons.star,
                    route: '/hero-animations',
                    color: Colors.red,
                  ),
                  _buildExampleCard(
                    context,
                    title: 'Implicit Animations',
                    description: 'Easy-to-use built-in animations',
                    icon: Icons.animation,
                    route: '/implicit-animations',
                    color: Colors.teal,
                  ),
                  _buildExampleCard(
                    context,
                    title: 'Explicit Animations',
                    description: 'Advanced custom animations with controllers',
                    icon: Icons.settings,
                    route: '/explicit-animations',
                    color: Colors.indigo,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Helper method to build consistent example cards
  /// 
  /// Each card includes:
  /// - Icon and title
  /// - Description of what the example shows
  /// - Color coding for visual organization
  /// - Tap handler for navigation
  Widget _buildExampleCard(
    BuildContext context, {
    required String title,
    required String description,
    required IconData icon,
    required String route,
    required Color color,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color,
          child: Icon(icon, color: Colors.white),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
        subtitle: Text(
          description,
          style: TextStyle(
            color: Colors.grey[600],
            fontSize: 14,
          ),
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          // Navigate to the selected example page
          // This uses named route navigation
          Navigator.pushNamed(context, route);
        },
      ),
    );
  }
}