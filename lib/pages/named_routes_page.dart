import 'package:flutter/material.dart';

/// Demonstrates named routes navigation in Flutter
/// 
/// Key concepts covered:
/// - Navigator.pushNamed() - Navigate using route names
/// - Named route definitions in MaterialApp
/// - Benefits of using named routes for larger apps
/// - Route generation and management
class NamedRoutesPage extends StatelessWidget {
  const NamedRoutesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Named Routes'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Explanation card
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Named Routes Benefits',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Named routes provide several advantages:\n\n'
                      '• Cleaner code - Use strings instead of widget constructors\n'
                      '• Centralized routing - All routes defined in one place\n'
                      '• Deep linking - Support for URL-based navigation\n'
                      '• Easier testing - Mock routes for unit tests\n'
                      '• Better organization - Especially in large apps',
                      style: TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            
            const Text(
              'Try these named route examples:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            
            // Named route examples
            Expanded(
              child: ListView(
                children: [
                  _buildRouteExample(
                    context,
                    title: 'Profile Page',
                    description: 'Navigate to user profile using named route',
                    icon: Icons.person,
                    routeName: '/profile',
                    color: Colors.blue,
                  ),
                  _buildRouteExample(
                    context,
                    title: 'Settings Page',
                    description: 'Go to app settings with named route',
                    icon: Icons.settings,
                    routeName: '/settings',
                    color: Colors.green,
                  ),
                  _buildRouteExample(
                    context,
                    title: 'About Page',
                    description: 'Learn about the app using named route',
                    icon: Icons.info,
                    routeName: '/about',
                    color: Colors.orange,
                  ),
                  _buildRouteExample(
                    context,
                    title: 'Contact Page',
                    description: 'Contact information via named route',
                    icon: Icons.contact_mail,
                    routeName: '/contact',
                    color: Colors.purple,
                  ),
                ],
              ),
            ),
            
            // Code example section
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Code Example:',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Navigator.pushNamed(context, \'/profile\');',
                    style: TextStyle(
                      fontFamily: 'Courier',
                      backgroundColor: Colors.white,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRouteExample(
    BuildContext context, {
    required String title,
    required String description,
    required IconData icon,
    required String routeName,
    required Color color,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color,
          child: Icon(icon, color: Colors.white),
        ),
        title: Text(title),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(description),
            const SizedBox(height: 4),
            Text(
              'Route: $routeName',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
                fontFamily: 'Courier',
              ),
            ),
          ],
        ),
        trailing: const Icon(Icons.navigate_next),
        onTap: () {
          try {
            // Use pushNamed to navigate with named routes
            Navigator.pushNamed(context, routeName);
          } catch (e) {
            // Handle route not found
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Route $routeName not implemented yet'),
                backgroundColor: Colors.orange,
              ),
            );
          }
        },
      ),
    );
  }
}

/// Example pages for named routes demonstration
/// In a real app, these would be in separate files

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.blue,
              child: Icon(
                Icons.person,
                size: 50,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 20),
            Text(
              'John Doe',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Flutter Developer',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            SizedBox(height: 20),
            Text(
              'This page was navigated to using:',
              style: TextStyle(fontSize: 14),
            ),
            Text(
              'Navigator.pushNamed(context, \'/profile\')',
              style: TextStyle(
                fontFamily: 'Courier',
                fontSize: 12,
                backgroundColor: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        children: [
          const ListTile(
            leading: Icon(Icons.notifications),
            title: Text('Notifications'),
            subtitle: Text('Manage notification preferences'),
            trailing: Switch(value: true, onChanged: null),
          ),
          const ListTile(
            leading: Icon(Icons.dark_mode),
            title: Text('Dark Mode'),
            subtitle: Text('Switch between light and dark themes'),
            trailing: Switch(value: false, onChanged: null),
          ),
          const ListTile(
            leading: Icon(Icons.language),
            title: Text('Language'),
            subtitle: Text('Choose your preferred language'),
            trailing: Icon(Icons.chevron_right),
          ),
          const Divider(),
          Container(
            padding: const EdgeInsets.all(16),
            child: const Text(
              'This settings page was accessed via named route: /settings',
              style: TextStyle(
                fontStyle: FontStyle.italic,
                color: Colors.grey,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About'),
      ),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Navigation Demo App',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Version 1.0.0',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            SizedBox(height: 20),
            Text(
              'This app demonstrates various navigation, routing, and animation concepts in Flutter:',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 10),
            Text(
              '• Basic navigation with push/pop\n'
              '• Named routes for cleaner code\n'
              '• Route parameters for data passing\n'
              '• Custom page transitions\n'
              '• Hero animations\n'
              '• Implicit and explicit animations',
              style: TextStyle(fontSize: 14),
            ),
            SizedBox(height: 20),
            Divider(),
            SizedBox(height: 10),
            Text(
              'Accessed via named route: /about',
              style: TextStyle(
                fontStyle: FontStyle.italic,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contact'),
      ),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Contact Information',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20),
            ListTile(
              leading: Icon(Icons.email, color: Colors.blue),
              title: Text('Email'),
              subtitle: Text('contact@example.com'),
            ),
            ListTile(
              leading: Icon(Icons.phone, color: Colors.green),
              title: Text('Phone'),
              subtitle: Text('+1 (555) 123-4567'),
            ),
            ListTile(
              leading: Icon(Icons.location_on, color: Colors.red),
              title: Text('Address'),
              subtitle: Text('123 Flutter Street\nDartville, FL 12345'),
            ),
            SizedBox(height: 40),
            Divider(),
            SizedBox(height: 10),
            Center(
              child: Text(
                'Navigated here using: Navigator.pushNamed(context, \'/contact\')',
                style: TextStyle(
                  fontStyle: FontStyle.italic,
                  color: Colors.grey,
                  fontSize: 12,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}