import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'planet_widget.dart';

class SpaceBackground extends StatefulWidget {
  const SpaceBackground({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  State<SpaceBackground> createState() => _SpaceBackgroundState();
}

class _SpaceBackgroundState extends State<SpaceBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 18),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return Container(
          decoration: const BoxDecoration(
            gradient: RadialGradient(
              center: Alignment.topLeft,
              radius: 1.2,
              colors: [
                Color(0xFF172554),
                Color(0xFF10002B),
                Color(0xFF020617),
              ],
            ),
          ),
          child: Stack(
            children: [
              Positioned.fill(child: CustomPaint(painter: _StarsPainter())),
              _orbitingPlanet(
                radius: 90,
                center: const Alignment(-0.78, -0.32),
                phase: 0,
                planet: const PlanetWidget(
                  size: 42,
                  colors: [Color(0xFF67E8F9), Color(0xFF2563EB)],
                  ring: true,
                ),
              ),
              _orbitingPlanet(
                radius: 62,
                center: const Alignment(0.82, -0.14),
                phase: math.pi,
                planet: const PlanetWidget(
                  size: 30,
                  colors: [Color(0xFFFDE68A), Color(0xFFF97316)],
                ),
              ),
              _orbitingPlanet(
                radius: 72,
                center: const Alignment(0.0, 0.62),
                phase: math.pi / 2,
                planet: const PlanetWidget(
                  size: 36,
                  colors: [Color(0xFFF0ABFC), Color(0xFF9333EA)],
                  ring: true,
                ),
              ),
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withValues(alpha: 0.34),
                      ],
                    ),
                  ),
                ),
              ),
              widget.child,
            ],
          ),
        );
      },
    );
  }

  Widget _orbitingPlanet({
    required double radius,
    required Alignment center,
    required double phase,
    required Widget planet,
  }) {
    final angle = (_controller.value * 2 * math.pi) + phase;
    return Align(
      alignment: Alignment(
        center.x + math.cos(angle) * radius / 260,
        center.y + math.sin(angle) * radius / 540,
      ),
      child: planet,
    );
  }
}

class _StarsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white.withValues(alpha: 0.82);
    final glowPaint = Paint()
      ..color = const Color(0xFF38BDF8).withValues(alpha: 0.15)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 7);

    for (var index = 0; index < 95; index++) {
      final x = ((index * 73) % size.width.toInt()).toDouble();
      final y = ((index * 47) % size.height.toInt()).toDouble();
      final starSize = (index % 5 == 0) ? 1.8 : 1.05;
      canvas.drawCircle(Offset(x, y), starSize + 1.2, glowPaint);
      canvas.drawCircle(Offset(x, y), starSize, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
