import 'package:flutter/material.dart';

/// Demonstrates implicit animations in Flutter
/// 
/// Key concepts covered:
/// - AnimatedContainer - Animate container properties
/// - AnimatedOpacity - Animate opacity changes
/// - AnimatedPositioned - Animate position in Stack
/// - AnimatedAlign - Animate alignment changes
/// - Other implicit animation widgets
class ImplicitAnimationsPage extends StatefulWidget {
  const ImplicitAnimationsPage({super.key});

  @override
  State<ImplicitAnimationsPage> createState() => _ImplicitAnimationsPageState();
}

class _ImplicitAnimationsPageState extends State<ImplicitAnimationsPage> {
  // State variables for different animations
  bool _isExpanded = false;
  bool _isVisible = true;
  bool _isAlignedRight = false;
  bool _isPositionedBottom = false;
  Color _containerColor = Colors.blue;
  double _containerWidth = 100;
  double _containerHeight = 100;
  double _borderRadius = 8;
  double _rotation = 0;
  double _textSize = 16;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Implicit Animations'),
      ),
      body: SingleChildScrollView(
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
                      'Implicit Animations',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Implicit animations automatically animate changes to widget properties:\n\n'
                      '• Easy to use - just change the property value\n'
                      '• Built-in animation widgets (AnimatedContainer, etc.)\n'
                      '• Customizable duration and curves\n'
                      '• No animation controllers needed\n\n'
                      'Try the interactive examples below!',
                      style: TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            
            // AnimatedContainer example
            _buildAnimationSection(
              title: 'AnimatedContainer',
              description: 'Animates changes to container properties',
              child: Center(
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeInOut,
                  width: _containerWidth,
                  height: _containerHeight,
                  decoration: BoxDecoration(
                    color: _containerColor,
                    borderRadius: BorderRadius.circular(_borderRadius),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.star,
                    color: Colors.white,
                    size: 40,
                  ),
                ),
              ),
              controls: [
                ElevatedButton(
                  onPressed: _toggleContainerSize,
                  child: Text(_isExpanded ? 'Shrink' : 'Expand'),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _changeContainerColor,
                  child: const Text('Change Color'),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _toggleBorderRadius,
                  child: const Text('Toggle Shape'),
                ),
              ],
            ),
            
            // AnimatedOpacity example
            _buildAnimationSection(
              title: 'AnimatedOpacity',
              description: 'Smoothly animates opacity changes',
              child: Center(
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 600),
                  opacity: _isVisible ? 1.0 : 0.0,
                  child: Container(
                    width: 150,
                    height: 100,
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Center(
                      child: Text(
                        'Fade Me!',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              controls: [
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _isVisible = !_isVisible;
                    });
                  },
                  child: Text(_isVisible ? 'Fade Out' : 'Fade In'),
                ),
              ],
            ),
            
            // AnimatedAlign example
            _buildAnimationSection(
              title: 'AnimatedAlign',
              description: 'Animates alignment changes within a container',
              child: Container(
                width: double.infinity,
                height: 120,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: AnimatedAlign(
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.bounceOut,
                  alignment: _isAlignedRight 
                      ? Alignment.centerRight 
                      : Alignment.centerLeft,
                  child: Container(
                    width: 50,
                    height: 50,
                    decoration: const BoxDecoration(
                      color: Colors.orange,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.sports_soccer,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              controls: [
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _isAlignedRight = !_isAlignedRight;
                    });
                  },
                  child: Text(_isAlignedRight ? 'Move Left' : 'Move Right'),
                ),
              ],
            ),
            
            // AnimatedPositioned example
            _buildAnimationSection(
              title: 'AnimatedPositioned',
              description: 'Animates position changes in a Stack',
              child: SizedBox(
                width: double.infinity,
                height: 120,
                child: Stack(
                  children: [
                    Container(
                      width: double.infinity,
                      height: 120,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    AnimatedPositioned(
                      duration: const Duration(milliseconds: 500),
                      curve: Curves.easeInOut,
                      left: 20,
                      top: _isPositionedBottom ? 60 : 20,
                      child: Container(
                        width: 60,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.flight,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              controls: [
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _isPositionedBottom = !_isPositionedBottom;
                    });
                  },
                  child: Text(_isPositionedBottom ? 'Move Up' : 'Move Down'),
                ),
              ],
            ),
            
            // AnimatedDefaultTextStyle example
            _buildAnimationSection(
              title: 'AnimatedDefaultTextStyle',
              description: 'Animates text style changes',
              child: Center(
                child: AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 300),
                  style: TextStyle(
                    fontSize: _textSize,
                    color: _textSize > 20 ? Colors.purple : Colors.teal,
                    fontWeight: _textSize > 20 ? FontWeight.bold : FontWeight.normal,
                  ),
                  child: const Text('Animated Text!'),
                ),
              ),
              controls: [
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _textSize = _textSize == 16 ? 32 : 16;
                    });
                  },
                  child: Text(_textSize > 20 ? 'Make Smaller' : 'Make Bigger'),
                ),
              ],
            ),
            
            // Transform animation example
            _buildAnimationSection(
              title: 'Animated Transform',
              description: 'Custom rotation animation using AnimatedContainer',
              child: Center(
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 600),
                  curve: Curves.elasticOut,
                  transform: Matrix4.identity()
                    ..rotateZ(_rotation),
                  child: Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: Colors.indigo,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.refresh,
                      color: Colors.white,
                      size: 40,
                    ),
                  ),
                ),
              ),
              controls: [
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _rotation += 3.14159; // Add 180 degrees
                    });
                  },
                  child: const Text('Rotate'),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _rotation = 0;
                    });
                  },
                  child: const Text('Reset'),
                ),
              ],
            ),
            
            // All animations at once
            const SizedBox(height: 20),
            Center(
              child: ElevatedButton.icon(
                onPressed: _animateAll,
                icon: const Icon(Icons.play_arrow),
                label: const Text('Animate All'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                ),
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
                    'AnimatedContainer(\n'
                    '  duration: Duration(milliseconds: 500),\n'
                    '  curve: Curves.easeInOut,\n'
                    '  width: _isExpanded ? 200 : 100,\n'
                    '  height: _isExpanded ? 200 : 100,\n'
                    '  color: _isExpanded ? Colors.red : Colors.blue,\n'
                    '  child: YourWidget(),\n'
                    ')',
                    style: TextStyle(
                      fontFamily: 'Courier',
                      fontSize: 11,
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

  Widget _buildAnimationSection({
    required String title,
    required String description,
    required Widget child,
    required List<Widget> controls,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          description,
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey[600],
          ),
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          height: 150,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey.shade50,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: child,
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          children: controls,
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  void _toggleContainerSize() {
    setState(() {
      _isExpanded = !_isExpanded;
      _containerWidth = _isExpanded ? 200 : 100;
      _containerHeight = _isExpanded ? 200 : 100;
    });
  }

  void _changeContainerColor() {
    setState(() {
      final colors = [Colors.blue, Colors.red, Colors.green, Colors.purple, Colors.orange];
      _containerColor = colors[(_containerColor.value % colors.length)];
    });
  }

  void _toggleBorderRadius() {
    setState(() {
      _borderRadius = _borderRadius == 8 ? 50 : 8;
    });
  }

  void _animateAll() {
    setState(() {
      _isExpanded = !_isExpanded;
      _isVisible = !_isVisible;
      _isAlignedRight = !_isAlignedRight;
      _isPositionedBottom = !_isPositionedBottom;
      _containerWidth = _isExpanded ? 200 : 100;
      _containerHeight = _isExpanded ? 200 : 100;
      _textSize = _textSize == 16 ? 32 : 16;
      _rotation += 3.14159;
      _changeContainerColor();
    });
  }
}