import 'package:flutter/material.dart';

/// Demonstrates explicit animations in Flutter
/// 
/// Key concepts covered:
/// - AnimationController for manual control
/// - Tween animations for value interpolation
/// - CurvedAnimation for easing
/// - Multiple simultaneous animations
/// - Custom animation timing and sequences
class ExplicitAnimationsPage extends StatefulWidget {
  const ExplicitAnimationsPage({super.key});

  @override
  State<ExplicitAnimationsPage> createState() => _ExplicitAnimationsPageState();
}

class _ExplicitAnimationsPageState extends State<ExplicitAnimationsPage>
    with TickerProviderStateMixin {
  
  // Animation controllers
  late AnimationController _pulseController;
  late AnimationController _slideController;
  late AnimationController _rotationController;
  late AnimationController _complexController;
  
  // Animations
  late Animation<double> _pulseAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _rotationAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<Color?> _colorAnimation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
  }

  void _initializeAnimations() {
    // Pulse animation
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _pulseAnimation = Tween<double>(
      begin: 1.0,
      end: 1.3,
    ).animate(
      CurvedAnimation(
        parent: _pulseController,
        curve: Curves.easeInOut,
      ),
    );

    // Slide animation
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(-1.0, 0.0),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _slideController,
        curve: Curves.elasticOut,
      ),
    );

    // Rotation animation
    _rotationController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );
    _rotationAnimation = Tween<double>(
      begin: 0.0,
      end: 2.0,
    ).animate(
      CurvedAnimation(
        parent: _rotationController,
        curve: Curves.linear,
      ),
    );

    // Complex animation with multiple properties
    _complexController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 0.5,
      end: 1.5,
    ).animate(
      CurvedAnimation(
        parent: _complexController,
        curve: const Interval(0.0, 0.5, curve: Curves.easeOut),
      ),
    );
    _colorAnimation = ColorTween(
      begin: Colors.blue,
      end: Colors.red,
    ).animate(
      CurvedAnimation(
        parent: _complexController,
        curve: const Interval(0.3, 0.8, curve: Curves.easeInOut),
      ),
    );
    _opacityAnimation = Tween<double>(
      begin: 0.3,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _complexController,
        curve: const Interval(0.5, 1.0, curve: Curves.easeIn),
      ),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _slideController.dispose();
    _rotationController.dispose();
    _complexController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Explicit Animations'),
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
                      'Explicit Animations',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Explicit animations give you full control over animation timing and behavior:\n\n'
                      '• AnimationController - Manual control over animation\n'
                      '• Tween - Define start and end values\n'
                      '• CurvedAnimation - Apply easing curves\n'
                      '• Multiple animations - Coordinate complex sequences\n'
                      '• Custom timing - Precise control over duration\n\n'
                      'Perfect for complex, coordinated animations!',
                      style: TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            
            // Pulse animation
            _buildAnimationSection(
              title: 'Pulse Animation',
              description: 'Repeating scale animation with AnimationController',
              child: Center(
                child: AnimatedBuilder(
                  animation: _pulseAnimation,
                  builder: (context, child) {
                    return Transform.scale(
                      scale: _pulseAnimation.value,
                      child: Container(
                        width: 80,
                        height: 80,
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.favorite,
                          color: Colors.white,
                          size: 40,
                        ),
                      ),
                    );
                  },
                ),
              ),
              controls: [
                ElevatedButton(
                  onPressed: () {
                    if (_pulseController.isAnimating) {
                      _pulseController.stop();
                    } else {
                      _pulseController.repeat(reverse: true);
                    }
                  },
                  child: Text(_pulseController.isAnimating ? 'Stop' : 'Start Pulse'),
                ),
              ],
            ),
            
            // Slide animation
            _buildAnimationSection(
              title: 'Slide Animation',
              description: 'SlideTransition with elastic curve',
              child: SlideTransition(
                position: _slideAnimation,
                child: Container(
                  width: 120,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Center(
                    child: Text(
                      'Slide Me!',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
              controls: [
                ElevatedButton(
                  onPressed: () {
                    if (_slideController.status == AnimationStatus.completed) {
                      _slideController.reverse();
                    } else {
                      _slideController.forward();
                    }
                  },
                  child: const Text('Slide'),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () {
                    _slideController.reset();
                  },
                  child: const Text('Reset'),
                ),
              ],
            ),
            
            // Rotation animation
            _buildAnimationSection(
              title: 'Rotation Animation',
              description: 'Continuous rotation with RotationTransition',
              child: Center(
                child: RotationTransition(
                  turns: _rotationAnimation,
                  child: Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: Colors.orange,
                      borderRadius: BorderRadius.circular(8),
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
                    if (_rotationController.isAnimating) {
                      _rotationController.stop();
                    } else {
                      _rotationController.repeat();
                    }
                  },
                  child: Text(_rotationController.isAnimating ? 'Stop Rotation' : 'Start Rotation'),
                ),
              ],
            ),
            
            // Complex animation
            _buildAnimationSection(
              title: 'Complex Animation',
              description: 'Multiple coordinated animations with intervals',
              child: Center(
                child: AnimatedBuilder(
                  animation: _complexController,
                  builder: (context, child) {
                    return Opacity(
                      opacity: _opacityAnimation.value,
                      child: Transform.scale(
                        scale: _scaleAnimation.value,
                        child: Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            color: _colorAnimation.value ?? Colors.blue,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: (_colorAnimation.value ?? Colors.blue).withOpacity(0.5),
                                blurRadius: 20,
                                spreadRadius: 5,
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.star,
                            color: Colors.white,
                            size: 50,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              controls: [
                ElevatedButton(
                  onPressed: () {
                    if (_complexController.status == AnimationStatus.completed) {
                      _complexController.reverse();
                    } else {
                      _complexController.forward();
                    }
                  },
                  child: const Text('Run Complex Animation'),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () {
                    _complexController.reset();
                  },
                  child: const Text('Reset'),
                ),
              ],
            ),
            
            // Animation sequence
            _buildAnimationSection(
              title: 'Animation Sequence',
              description: 'Sequential animations with callbacks',
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Tap "Run Sequence" to see coordinated animations',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    const Icon(
                      Icons.play_circle_outline,
                      size: 60,
                      color: Colors.blue,
                    ),
                  ],
                ),
              ),
              controls: [
                ElevatedButton(
                  onPressed: _runAnimationSequence,
                  child: const Text('Run Sequence'),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _stopAllAnimations,
                  child: const Text('Stop All'),
                ),
              ],
            ),
            
            // Animation status indicator
            const SizedBox(height: 20),
            Card(
              color: Colors.blue.shade50,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Animation Status:',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    AnimatedBuilder(
                      animation: Listenable.merge([
                        _pulseController,
                        _slideController,
                        _rotationController,
                        _complexController,
                      ]),
                      builder: (context, child) {
                        return Column(
                          children: [
                            _buildStatusRow('Pulse', _pulseController),
                            _buildStatusRow('Slide', _slideController),
                            _buildStatusRow('Rotation', _rotationController),
                            _buildStatusRow('Complex', _complexController),
                          ],
                        );
                      },
                    ),
                  ],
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
                    'AnimationController _controller = AnimationController(\n'
                    '  duration: Duration(milliseconds: 1000),\n'
                    '  vsync: this,\n'
                    ');\n\n'
                    'Animation<double> _animation = Tween<double>(\n'
                    '  begin: 0.0,\n'
                    '  end: 1.0,\n'
                    ').animate(CurvedAnimation(\n'
                    '  parent: _controller,\n'
                    '  curve: Curves.easeInOut,\n'
                    '));',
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

  Widget _buildStatusRow(String name, AnimationController controller) {
    String status = 'Stopped';
    Color statusColor = Colors.grey;
    
    if (controller.isAnimating) {
      status = 'Running';
      statusColor = Colors.green;
    } else if (controller.status == AnimationStatus.completed) {
      status = 'Completed';
      statusColor = Colors.blue;
    }
    
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '$name:',
            style: const TextStyle(fontSize: 14),
          ),
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: statusColor,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                status,
                style: TextStyle(
                  fontSize: 14,
                  color: statusColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _runAnimationSequence() async {
    // Stop all current animations
    _stopAllAnimations();
    
    // Run animations in sequence
    await _slideController.forward();
    await _pulseController.forward();
    await _rotationController.forward();
    await _complexController.forward();
    
    // Show completion message
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Animation sequence completed!'),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  void _stopAllAnimations() {
    _pulseController.stop();
    _slideController.stop();
    _rotationController.stop();
    _complexController.stop();
    
    _pulseController.reset();
    _slideController.reset();
    _rotationController.reset();
    _complexController.reset();
  }
}