import 'package:flutter/material.dart';
import 'dart:math' as math;

class AnimatedBackground extends StatefulWidget {
  final Widget child;
  final List<Color> colors;

  const AnimatedBackground({
    super.key,
    required this.child,
    this.colors = const [
      Color(0xFF6366F1), // Indigo
      Color(0xFF8B5CF6), // Purple
      Color(0xFFEC4899), // Pink
      Color(0xFF3B82F6), // Blue
    ],
  });

  @override
  State<AnimatedBackground> createState() => _AnimatedBackgroundState();
}

class _AnimatedBackgroundState extends State<AnimatedBackground>
    with TickerProviderStateMixin {
  late List<AnimationController> _controllers;
  late List<Animation<double>> _animations;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(
      6,
      (index) => AnimationController(
        duration: Duration(milliseconds: 3000 + (index * 500)),
        vsync: this,
      )..repeat(reverse: true),
    );

    _animations = _controllers.map((controller) {
      return Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: controller,
          curve: Curves.easeInOutCubic,
        ),
      );
    }).toList();
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animations[0],
      builder: (context, child) {
        return Stack(
          children: [
            // Animated gradient background
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment(
                    -1.0 + (_animations[0].value * 0.2),
                    -1.0 + (_animations[1].value * 0.2),
                  ),
                  end: Alignment(
                    1.0 - (_animations[2].value * 0.2),
                    1.0 - (_animations[3].value * 0.2),
                  ),
                  colors: [
                    widget.colors[0].withOpacity(0.9 - _animations[0].value * 0.2),
                    widget.colors[1].withOpacity(0.7 - _animations[1].value * 0.2),
                    widget.colors[2 % widget.colors.length].withOpacity(0.5 - _animations[2].value * 0.2),
                  ],
                ),
              ),
            ),
            // Animated blobs with more fluid movement
            ...List.generate(6, (index) {
              final colorIndex = index % widget.colors.length;
              return AnimatedBuilder(
                animation: _animations[index],
                builder: (context, child) {
                  final offset = _animations[index].value;
                  return Positioned(
                    left: _getPosition(index, 0, offset),
                    top: _getPosition(index, 1, offset),
                    child: Transform.scale(
                      scale: 0.8 + (offset * 0.4),
                      child: Container(
                        width: 250 + (index * 40),
                        height: 250 + (index * 40),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: [
                              widget.colors[colorIndex].withOpacity(0.4 - (offset * 0.2)),
                              widget.colors[colorIndex].withOpacity(0.0),
                            ],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: widget.colors[colorIndex].withOpacity(0.3),
                              blurRadius: 60,
                              spreadRadius: 20,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            }),
            // Content
            widget.child,
          ],
        );
      },
    );
  }

  double _getPosition(int index, int axis, double value) {
    final screenSize = MediaQuery.of(context).size;
    final maxWidth = screenSize.width;
    final maxHeight = screenSize.height;

    // Create smooth, fluid movement patterns for each blob
    final sinValue = (math.sin(value * 2 * math.pi) + 1) / 2;
    final cosValue = (math.cos(value * 2 * math.pi) + 1) / 2;

    switch (index) {
      case 0:
        return axis == 0
            ? -150 + (sinValue * maxWidth * 0.4)
            : -150 + (cosValue * maxHeight * 0.3);
      case 1:
        return axis == 0
            ? maxWidth - 150 - (cosValue * maxWidth * 0.4)
            : 150 + (sinValue * maxHeight * 0.4);
      case 2:
        return axis == 0
            ? 150 + (sinValue * maxWidth * 0.3)
            : maxHeight - 250 - (cosValue * maxHeight * 0.3);
      case 3:
        return axis == 0
            ? maxWidth - 250 - (cosValue * maxWidth * 0.3)
            : maxHeight - 350 - (sinValue * maxHeight * 0.4);
      case 4:
        return axis == 0
            ? maxWidth * 0.3 + (sinValue * maxWidth * 0.2)
            : maxHeight * 0.2 + (cosValue * maxHeight * 0.3);
      case 5:
        return axis == 0
            ? maxWidth * 0.7 - (cosValue * maxWidth * 0.2)
            : maxHeight * 0.6 - (sinValue * maxHeight * 0.3);
      default:
        return 0;
    }
  }
}
