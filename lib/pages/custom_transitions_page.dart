import 'package:flutter/material.dart';

/// Demonstrates custom page transition animations in Flutter
/// 
/// Key concepts covered:
/// - PageRouteBuilder for custom transitions
/// - Different animation types (slide, fade, scale, rotation)
/// - Animation curves and durations
/// - Combining multiple animations
class CustomTransitionsPage extends StatelessWidget {
  const CustomTransitionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Custom Transitions'),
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
                      'Custom Page Transitions',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Flutter allows you to create custom page transitions using:\n\n'
                      '• PageRouteBuilder - Build custom routes with animations\n'
                      '• Tween animations - Define start and end values\n'
                      '• Animation curves - Control animation timing\n'
                      '• Multiple animations - Combine effects for rich transitions\n\n'
                      'Try different transition styles below!',
                      style: TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            
            const Text(
              'Transition Examples:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            
            // Transition examples
            Expanded(
              child: ListView(
                children: [
                  _buildTransitionExample(
                    context,
                    title: 'Slide from Right',
                    description: 'Standard slide transition from right to left',
                    icon: Icons.arrow_forward,
                    color: Colors.blue,
                    transitionType: TransitionType.slideFromRight,
                  ),
                  _buildTransitionExample(
                    context,
                    title: 'Slide from Bottom',
                    description: 'Slide up from bottom of screen',
                    icon: Icons.arrow_upward,
                    color: Colors.green,
                    transitionType: TransitionType.slideFromBottom,
                  ),
                  _buildTransitionExample(
                    context,
                    title: 'Fade Transition',
                    description: 'Smooth fade in/out effect',
                    icon: Icons.blur_on,
                    color: Colors.orange,
                    transitionType: TransitionType.fade,
                  ),
                  _buildTransitionExample(
                    context,
                    title: 'Scale Transition',
                    description: 'Scale from center point',
                    icon: Icons.zoom_in,
                    color: Colors.purple,
                    transitionType: TransitionType.scale,
                  ),
                  _buildTransitionExample(
                    context,
                    title: 'Rotation Transition',
                    description: 'Rotate while transitioning',
                    icon: Icons.rotate_right,
                    color: Colors.red,
                    transitionType: TransitionType.rotation,
                  ),
                  _buildTransitionExample(
                    context,
                    title: 'Slide & Fade',
                    description: 'Combine slide and fade effects',
                    icon: Icons.auto_awesome,
                    color: Colors.teal,
                    transitionType: TransitionType.slideAndFade,
                  ),
                  _buildTransitionExample(
                    context,
                    title: 'Scale & Rotate',
                    description: 'Combine scale and rotation effects',
                    icon: Icons.settings,
                    color: Colors.indigo,
                    transitionType: TransitionType.scaleAndRotate,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTransitionExample(
    BuildContext context, {
    required String title,
    required String description,
    required IconData icon,
    required Color color,
    required TransitionType transitionType,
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
        trailing: const Icon(Icons.play_arrow),
        onTap: () {
          _navigateWithCustomTransition(context, transitionType);
        },
      ),
    );
  }

  void _navigateWithCustomTransition(BuildContext context, TransitionType type) {
    late Route route;

    switch (type) {
      case TransitionType.slideFromRight:
        route = _createSlideFromRightRoute();
        break;
      case TransitionType.slideFromBottom:
        route = _createSlideFromBottomRoute();
        break;
      case TransitionType.fade:
        route = _createFadeRoute();
        break;
      case TransitionType.scale:
        route = _createScaleRoute();
        break;
      case TransitionType.rotation:
        route = _createRotationRoute();
        break;
      case TransitionType.slideAndFade:
        route = _createSlideAndFadeRoute();
        break;
      case TransitionType.scaleAndRotate:
        route = _createScaleAndRotateRoute();
        break;
    }

    Navigator.push(context, route);
  }

  /// Creates a slide transition from right to left
  Route _createSlideFromRightRoute() {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) =>
          const TransitionDemoPage(transitionName: 'Slide from Right'),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.ease;

        var tween = Tween(begin: begin, end: end).chain(
          CurveTween(curve: curve),
        );

        return SlideTransition(
          position: animation.drive(tween),
          child: child,
        );
      },
      transitionDuration: const Duration(milliseconds: 300),
    );
  }

  /// Creates a slide transition from bottom to top
  Route _createSlideFromBottomRoute() {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) =>
          const TransitionDemoPage(transitionName: 'Slide from Bottom'),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(0.0, 1.0);
        const end = Offset.zero;
        const curve = Curves.easeInOut;

        var tween = Tween(begin: begin, end: end).chain(
          CurveTween(curve: curve),
        );

        return SlideTransition(
          position: animation.drive(tween),
          child: child,
        );
      },
      transitionDuration: const Duration(milliseconds: 400),
    );
  }

  /// Creates a fade transition
  Route _createFadeRoute() {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) =>
          const TransitionDemoPage(transitionName: 'Fade Transition'),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: animation,
          child: child,
        );
      },
      transitionDuration: const Duration(milliseconds: 500),
    );
  }

  /// Creates a scale transition
  Route _createScaleRoute() {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) =>
          const TransitionDemoPage(transitionName: 'Scale Transition'),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return ScaleTransition(
          scale: Tween<double>(
            begin: 0.0,
            end: 1.0,
          ).animate(
            CurvedAnimation(
              parent: animation,
              curve: Curves.elasticOut,
            ),
          ),
          child: child,
        );
      },
      transitionDuration: const Duration(milliseconds: 600),
    );
  }

  /// Creates a rotation transition
  Route _createRotationRoute() {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) =>
          const TransitionDemoPage(transitionName: 'Rotation Transition'),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return RotationTransition(
          turns: Tween<double>(
            begin: 0.0,
            end: 1.0,
          ).animate(
            CurvedAnimation(
              parent: animation,
              curve: Curves.easeInOut,
            ),
          ),
          child: child,
        );
      },
      transitionDuration: const Duration(milliseconds: 800),
    );
  }

  /// Creates a combined slide and fade transition
  Route _createSlideAndFadeRoute() {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) =>
          const TransitionDemoPage(transitionName: 'Slide & Fade'),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.ease;

        var slideTween = Tween(begin: begin, end: end).chain(
          CurveTween(curve: curve),
        );

        return SlideTransition(
          position: animation.drive(slideTween),
          child: FadeTransition(
            opacity: animation,
            child: child,
          ),
        );
      },
      transitionDuration: const Duration(milliseconds: 450),
    );
  }

  /// Creates a combined scale and rotate transition
  Route _createScaleAndRotateRoute() {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) =>
          const TransitionDemoPage(transitionName: 'Scale & Rotate'),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return ScaleTransition(
          scale: Tween<double>(
            begin: 0.0,
            end: 1.0,
          ).animate(
            CurvedAnimation(
              parent: animation,
              curve: Curves.easeInOut,
            ),
          ),
          child: RotationTransition(
            turns: Tween<double>(
              begin: 0.0,
              end: 0.5,
            ).animate(
              CurvedAnimation(
                parent: animation,
                curve: Curves.easeInOut,
              ),
            ),
            child: child,
          ),
        );
      },
      transitionDuration: const Duration(milliseconds: 700),
    );
  }
}

/// Enum to define different transition types
enum TransitionType {
  slideFromRight,
  slideFromBottom,
  fade,
  scale,
  rotation,
  slideAndFade,
  scaleAndRotate,
}

/// Demo page to show the result of custom transitions
class TransitionDemoPage extends StatelessWidget {
  final String transitionName;

  const TransitionDemoPage({
    super.key,
    required this.transitionName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(transitionName),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.blue.shade100,
              Colors.purple.shade100,
            ],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 120,
                height: 120,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 10,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.check_circle,
                  size: 60,
                  color: Colors.green,
                ),
              ),
              const SizedBox(height: 30),
              Text(
                'Transition Complete!',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey.shade700,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'You navigated here using:',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey.shade600,
                ),
              ),
              const SizedBox(height: 5),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.8),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  transitionName,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.blue,
                  ),
                ),
              ),
              const SizedBox(height: 40),
              
              // Additional info about the transition
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 40),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 5,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    const Text(
                      'Custom Transition Info',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      _getTransitionDescription(transitionName),
                      style: const TextStyle(fontSize: 14),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 30),
              ElevatedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back),
                label: const Text('Go Back'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getTransitionDescription(String transitionName) {
    switch (transitionName) {
      case 'Slide from Right':
        return 'Page slides in from the right edge using SlideTransition with Offset(1.0, 0.0) to Offset.zero';
      case 'Slide from Bottom':
        return 'Page slides up from bottom using SlideTransition with Offset(0.0, 1.0) to Offset.zero';
      case 'Fade Transition':
        return 'Page fades in smoothly using FadeTransition with opacity animation from 0.0 to 1.0';
      case 'Scale Transition':
        return 'Page scales from center using ScaleTransition with elastic curve for bouncy effect';
      case 'Rotation Transition':
        return 'Page rotates 360° while appearing using RotationTransition with full turn animation';
      case 'Slide & Fade':
        return 'Combines SlideTransition and FadeTransition for smooth slide with fade effect';
      case 'Scale & Rotate':
        return 'Combines ScaleTransition and RotationTransition for complex entrance animation';
      default:
        return 'Custom transition animation created with PageRouteBuilder';
    }
  }
}