import 'package:flutter/material.dart';

/// Demonstrates passing parameters through routes in Flutter
/// 
/// Key concepts covered:
/// - Passing arguments via Navigator.pushNamed()
/// - Receiving arguments with ModalRoute.of(context)
/// - Type-safe argument handling
/// - Custom route data classes
class RouteParametersPage extends StatelessWidget {
  const RouteParametersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Route Parameters'),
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
                      'Passing Data Through Routes',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'There are several ways to pass data between pages:\n\n'
                      '• Constructor parameters (for direct navigation)\n'
                      '• Route arguments (for named routes)\n'
                      '• Global state management\n'
                      '• Callback functions for return data\n\n'
                      'Route arguments are great for named routes!',
                      style: TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            
            const Text(
              'Try these parameter examples:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            
            // Parameter examples
            Expanded(
              child: ListView(
                children: [
                  _buildParameterExample(
                    context,
                    title: 'Simple String Parameter',
                    description: 'Pass a simple string message',
                    icon: Icons.text_fields,
                    data: 'Hello from Route Parameters!',
                    color: Colors.blue,
                  ),
                  _buildParameterExample(
                    context,
                    title: 'User Data Object',
                    description: 'Pass a complete user object',
                    icon: Icons.person,
                    data: UserData(
                      name: 'Alice Johnson',
                      email: 'alice@example.com',
                      age: 28,
                      role: 'Flutter Developer',
                    ),
                    color: Colors.green,
                  ),
                  _buildParameterExample(
                    context,
                    title: 'Product Information',
                    description: 'Pass product details for display',
                    icon: Icons.shopping_bag,
                    data: ProductData(
                      name: 'Flutter T-Shirt',
                      price: 29.99,
                      description: 'Comfortable cotton t-shirt with Flutter logo',
                      category: 'Apparel',
                    ),
                    color: Colors.orange,
                  ),
                  _buildParameterExample(
                    context,
                    title: 'Configuration Settings',
                    description: 'Pass app configuration data',
                    icon: Icons.settings,
                    data: ConfigData(
                      theme: 'dark',
                      language: 'en',
                      notifications: true,
                      autoSave: false,
                    ),
                    color: Colors.purple,
                  ),
                ],
              ),
            ),
            
            // Code example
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
                    'Navigator.pushNamed(\n'
                    '  context,\n'
                    '  \'/details\',\n'
                    '  arguments: userData,\n'
                    ');',
                    style: TextStyle(
                      fontFamily: 'Courier',
                      fontSize: 12,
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

  Widget _buildParameterExample(
    BuildContext context, {
    required String title,
    required String description,
    required IconData icon,
    required Object data,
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
        subtitle: Text(description),
        trailing: const Icon(Icons.arrow_forward),
        onTap: () {
          // Navigate with arguments using a generic details page
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DataDetailsPage(data: data),
            ),
          );
        },
      ),
    );
  }
}

/// Data classes for demonstrating different types of route parameters

class UserData {
  final String name;
  final String email;
  final int age;
  final String role;

  UserData({
    required this.name,
    required this.email,
    required this.age,
    required this.role,
  });
}

class ProductData {
  final String name;
  final double price;
  final String description;
  final String category;

  ProductData({
    required this.name,
    required this.price,
    required this.description,
    required this.category,
  });
}

class ConfigData {
  final String theme;
  final String language;
  final bool notifications;
  final bool autoSave;

  ConfigData({
    required this.theme,
    required this.language,
    required this.notifications,
    required this.autoSave,
  });
}

/// Generic page that displays different types of data
class DataDetailsPage extends StatelessWidget {
  final Object data;

  const DataDetailsPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Details'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Received Data Type: ${data.runtimeType}',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: _buildDataDisplay(),
            ),
            const SizedBox(height: 20),
            
            // Return data example
            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  // Return some data back to the previous page
                  Navigator.pop(context, 'Data was viewed successfully!');
                },
                icon: const Icon(Icons.check),
                label: const Text('Confirm Data Viewed'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDataDisplay() {
    if (data is String) {
      return _buildStringDisplay(data as String);
    } else if (data is UserData) {
      return _buildUserDisplay(data as UserData);
    } else if (data is ProductData) {
      return _buildProductDisplay(data as ProductData);
    } else if (data is ConfigData) {
      return _buildConfigDisplay(data as ConfigData);
    } else {
      return _buildGenericDisplay();
    }
  }

  Widget _buildStringDisplay(String text) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Icon(
              Icons.message,
              size: 60,
              color: Colors.blue,
            ),
            const SizedBox(height: 16),
            const Text(
              'String Message:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              text,
              style: const TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUserDisplay(UserData user) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 40,
              backgroundColor: Colors.green,
              child: Icon(
                Icons.person,
                size: 40,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              user.name,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            _buildInfoRow('Email', user.email),
            _buildInfoRow('Age', '${user.age} years old'),
            _buildInfoRow('Role', user.role),
          ],
        ),
      ),
    );
  }

  Widget _buildProductDisplay(ProductData product) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.shopping_bag,
                  size: 40,
                  color: Colors.orange,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.name,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '\$${product.price.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 18,
                          color: Colors.green,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildInfoRow('Category', product.category),
            const SizedBox(height: 8),
            const Text(
              'Description:',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              product.description,
              style: const TextStyle(fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildConfigDisplay(ConfigData config) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Icon(
              Icons.settings,
              size: 60,
              color: Colors.purple,
            ),
            const SizedBox(height: 16),
            const Text(
              'Configuration Settings',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildConfigRow('Theme', config.theme),
            _buildConfigRow('Language', config.language),
            _buildConfigRow('Notifications', config.notifications ? 'Enabled' : 'Disabled'),
            _buildConfigRow('Auto Save', config.autoSave ? 'Enabled' : 'Disabled'),
          ],
        ),
      ),
    );
  }

  Widget _buildGenericDisplay() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Icon(
              Icons.help_outline,
              size: 60,
              color: Colors.grey,
            ),
            const SizedBox(height: 16),
            const Text(
              'Unknown Data Type',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Type: ${data.runtimeType}',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 8),
            Text(
              'Value: ${data.toString()}',
              style: const TextStyle(fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(
              '$label:',
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.grey,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConfigRow(String label, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: Colors.blue,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}