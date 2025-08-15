import 'package:flutter/material.dart';

/// Demonstrates Hero animations in Flutter
/// 
/// Key concepts covered:
/// - Hero widget for shared element transitions
/// - Unique hero tags for identification
/// - Automatic animation between matching heroes
/// - Custom hero flight paths and timing
class HeroAnimationsPage extends StatelessWidget {
  const HeroAnimationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hero Animations'),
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
                      'Hero Animations',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Hero animations create smooth transitions between pages by animating shared elements:\n\n'
                      '• Wrap widgets with Hero() widget\n'
                      '• Use unique tag property for identification\n'
                      '• Flutter automatically animates between matching heroes\n'
                      '• Perfect for image galleries, profile pictures, etc.\n\n'
                      'Tap any item below to see the hero animation!',
                      style: TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            
            const Text(
              'Hero Animation Examples:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            
            // Hero examples grid
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                children: [
                  _buildHeroExample(
                    context,
                    heroTag: 'profile_avatar',
                    title: 'Profile Avatar',
                    icon: Icons.person,
                    color: Colors.blue,
                    description: 'Expanding profile picture',
                  ),
                  _buildHeroExample(
                    context,
                    heroTag: 'product_image',
                    title: 'Product Image',
                    icon: Icons.shopping_bag,
                    color: Colors.green,
                    description: 'Product detail expansion',
                  ),
                  _buildHeroExample(
                    context,
                    heroTag: 'gallery_photo',
                    title: 'Gallery Photo',
                    icon: Icons.photo,
                    color: Colors.orange,
                    description: 'Photo gallery viewer',
                  ),
                  _buildHeroExample(
                    context,
                    heroTag: 'floating_button',
                    title: 'Action Button',
                    icon: Icons.add,
                    color: Colors.red,
                    description: 'Expanding action button',
                  ),
                  _buildHeroExample(
                    context,
                    heroTag: 'logo_icon',
                    title: 'App Logo',
                    icon: Icons.flutter_dash,
                    color: Colors.purple,
                    description: 'Brand logo transition',
                  ),
                  _buildHeroExample(
                    context,
                    heroTag: 'card_content',
                    title: 'Card Details',
                    icon: Icons.credit_card,
                    color: Colors.teal,
                    description: 'Card to detail view',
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
                    'Hero(\n'
                    '  tag: "unique_tag",\n'
                    '  child: YourWidget(),\n'
                    ')',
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

  Widget _buildHeroExample(
    BuildContext context, {
    required String heroTag,
    required String title,
    required IconData icon,
    required Color color,
    required String description,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => HeroDetailPage(
              heroTag: heroTag,
              title: title,
              icon: icon,
              color: color,
              description: description,
            ),
          ),
        );
      },
      child: Card(
        elevation: 4,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Hero widget - this will animate to the detail page
            Hero(
              tag: heroTag,
              child: CircleAvatar(
                radius: 40,
                backgroundColor: color,
                child: Icon(
                  icon,
                  size: 40,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Text(
                description,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Detail page that shows the expanded hero animation
class HeroDetailPage extends StatelessWidget {
  final String heroTag;
  final String title;
  final IconData icon;
  final Color color;
  final String description;

  const HeroDetailPage({
    super.key,
    required this.heroTag,
    required this.title,
    required this.icon,
    required this.color,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: color,
      ),
      body: Column(
        children: [
          // Header section with hero animation
          Container(
            width: double.infinity,
            height: 250,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  color,
                  color.withOpacity(0.7),
                ],
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Hero widget - matches the one on the previous page
                Hero(
                  tag: heroTag,
                  child: CircleAvatar(
                    radius: 80,
                    backgroundColor: Colors.white,
                    child: Icon(
                      icon,
                      size: 80,
                      color: color,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
          
          // Content section
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Hero Animation Details',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  _buildInfoCard(
                    'Hero Tag',
                    heroTag,
                    'Unique identifier that connects the two Hero widgets',
                    Icons.tag,
                  ),
                  
                  _buildInfoCard(
                    'Animation Type',
                    'Automatic',
                    'Flutter automatically animates size, position, and shape',
                    Icons.auto_awesome,
                  ),
                  
                  _buildInfoCard(
                    'Duration',
                    '300ms',
                    'Default hero animation duration (customizable)',
                    Icons.timer,
                  ),
                  
                  _buildInfoCard(
                    'Curve',
                    'fastOutSlowIn',
                    'Default animation curve for smooth motion',
                    Icons.timeline,
                  ),
                  
                  const Spacer(),
                  
                  // Return button
                  Center(
                    child: ElevatedButton.icon(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back),
                      label: const Text('Return with Hero Animation'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: color,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 12,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard(
    String title,
    String value,
    String description,
    IconData icon,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Icon(
              icon,
              color: color,
              size: 24,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: TextStyle(
                      fontSize: 14,
                      color: color,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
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
}