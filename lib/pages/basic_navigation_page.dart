import 'package:flutter/material.dart';

/// Demonstrates basic navigation concepts in Flutter
/// 
/// Key concepts covered:
/// - Navigator.push() - Add a new page to the navigation stack
/// - Navigator.pop() - Remove the current page from the stack
/// - MaterialPageRoute - Standard page transition
/// - Passing data between pages
class BasicNavigationPage extends StatelessWidget {
  const BasicNavigationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Basic Navigation'),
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
                      'Basic Navigation Concepts',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Flutter uses a navigation stack to manage pages:\n\n'
                      '• Navigator.push() - Adds a new page on top\n'
                      '• Navigator.pop() - Removes the current page\n'
                      '• MaterialPageRoute - Provides platform-appropriate transitions\n\n'
                      'Try the examples below to see how it works!',
                      style: TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            
            // Navigation examples
            Expanded(
              child: ListView(
                children: [
                  _buildNavigationExample(
                    context,
                    title: 'Navigate to Simple Page',
                    description: 'Basic page navigation with no data',
                    icon: Icons.navigate_next,
                    onTap: () => _navigateToSimplePage(context),
                  ),
                  _buildNavigationExample(
                    context,
                    title: 'Navigate with Data',
                    description: 'Pass data to the next page',
                    icon: Icons.send,
                    onTap: () => _navigateWithData(context),
                  ),
                  _buildNavigationExample(
                    context,
                    title: 'Navigate and Wait for Result',
                    description: 'Get data back from the next page',
                    icon: Icons.reply,
                    onTap: () => _navigateAndWaitForResult(context),
                  ),
                  _buildNavigationExample(
                    context,
                    title: 'Replace Current Page',
                    description: 'Replace instead of push (no back button)',
                    icon: Icons.swap_horiz,
                    onTap: () => _replaceCurrentPage(context),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavigationExample(
    BuildContext context, {
    required String title,
    required String description,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon, color: Colors.blue),
        title: Text(title),
        subtitle: Text(description),
        trailing: const Icon(Icons.play_arrow),
        onTap: onTap,
      ),
    );
  }

  /// Example 1: Simple navigation to a new page
  void _navigateToSimplePage(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const SimplePage(),
      ),
    );
  }

  /// Example 2: Navigate with data passed to the next page
  void _navigateWithData(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const DataReceiverPage(
          data: 'Hello from Basic Navigation Page!',
        ),
      ),
    );
  }

  /// Example 3: Navigate and wait for a result from the next page
  void _navigateAndWaitForResult(BuildContext context) async {
    final result = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (context) => const ResultProviderPage(),
      ),
    );

    if (result != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Received: $result'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  /// Example 4: Replace the current page instead of pushing
  void _replaceCurrentPage(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const ReplacementPage(),
      ),
    );
  }
}

/// A simple page with minimal content
class SimplePage extends StatelessWidget {
  const SimplePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Simple Page'),
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.check_circle,
              size: 100,
              color: Colors.green,
            ),
            SizedBox(height: 20),
            Text(
              'Welcome to the Simple Page!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              'Use the back button to return.',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}

/// A page that receives data from the previous page
class DataReceiverPage extends StatelessWidget {
  final String data;

  const DataReceiverPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Receiver'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.inbox,
              size: 100,
              color: Colors.blue,
            ),
            const SizedBox(height: 20),
            const Text(
              'Data Received:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.blue.shade200),
              ),
              child: Text(
                data,
                style: const TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A page that provides a result back to the previous page
class ResultProviderPage extends StatelessWidget {
  const ResultProviderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Result Provider'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.send,
              size: 100,
              color: Colors.orange,
            ),
            const SizedBox(height: 20),
            const Text(
              'Choose a result to send back:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, 'Success!'),
              child: const Text('Send Success'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, 'User data confirmed'),
              child: const Text('Send Confirmation'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, 'Operation completed'),
              child: const Text('Send Completion'),
            ),
          ],
        ),
      ),
    );
  }
}

/// A page that replaces the previous page
class ReplacementPage extends StatelessWidget {
  const ReplacementPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Replacement Page'),
        // Note: No back button because this page replaced the previous one
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.swap_horiz,
              size: 100,
              color: Colors.red,
            ),
            const SizedBox(height: 20),
            const Text(
              'This page replaced the previous one!',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              'Notice there\'s no back button in the app bar.',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pushNamedAndRemoveUntil(
                '/',
                (route) => false,
              ),
              child: const Text('Go Back to Home'),
            ),
          ],
        ),
      ),
    );
  }
}