import 'dart:math' show Random;
import 'package:flutter/material.dart';

class AnimatedScreen extends StatefulWidget {

  static const name = 'animated_screen';

  const AnimatedScreen({super.key});

  @override
  State<AnimatedScreen> createState() => _AnimatedScreenState();
}

class _AnimatedScreenState extends State<AnimatedScreen> {

  double width = 100;
  double height = 100;
  Color color = const Color(0xFF6366F1);
  double borderRadius = 50.0;
  double rotation = 0.0;

  void changeShape() {

    final random = Random();

    width = random.nextInt(250) + 100;
    height = random.nextInt(250) + 100;
    borderRadius = random.nextDouble() * 150;
    rotation = random.nextDouble() * 360;
    
    final colors = [
      const Color(0xFF6366F1), // Indigo
      const Color(0xFF8B5CF6), // Violet
      const Color(0xFFEC4899), // Pink
      const Color(0xFFF43F5E), // Rose
      const Color(0xFFFB923C), // Orange
      const Color(0xFF10B981), // Emerald
      const Color(0xFF06B6D4), // Cyan
      const Color(0xFF3B82F6), // Blue
    ];
    
    color = colors[random.nextInt(colors.length)];
    setState(() {});

  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Animated Container'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: const Color(0xFF6366F1),
      ),

      body: Center(
        child: Transform.rotate(
          angle: rotation * 3.14159 / 180,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 600),
            curve: Curves.easeInOutBack,
            width: width <= 0 ? 0 : width,
            height: height <= 0 ? 0 : height,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(borderRadius < 0 ? 0 : borderRadius),
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.4),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: changeShape,
        backgroundColor: const Color(0xFF6366F1),
        icon: const Icon(Icons.play_arrow_rounded),
        label: const Text('Animar'),
      ),
    );
  }
}