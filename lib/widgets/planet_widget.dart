import 'dart:math' as math;

import 'package:flutter/material.dart';

class PlanetWidget extends StatelessWidget {
  const PlanetWidget({
    super.key,
    required this.size,
    required this.colors,
    this.ring = false,
  });

  final double size;
  final List<Color> colors;
  final bool ring;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size * 1.7,
      height: size * 1.3,
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (ring)
            Transform.rotate(
              angle: -math.pi / 8,
              child: Container(
                width: size * 1.55,
                height: size * 0.42,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.32),
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(size),
                ),
              ),
            ),
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: colors,
              ),
              boxShadow: [
                BoxShadow(
                  color: colors.last.withValues(alpha: 0.55),
                  blurRadius: 28,
                  spreadRadius: 2,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
