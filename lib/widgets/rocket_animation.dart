import 'dart:math' as math;

import 'package:flutter/material.dart';

class RocketAnimation extends StatefulWidget {
  const RocketAnimation({
    super.key,
    this.onCompleted,
    this.compact = false,
  });

  final VoidCallback? onCompleted;
  final bool compact;

  @override
  State<RocketAnimation> createState() => _RocketAnimationState();
}

class _RocketAnimationState extends State<RocketAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _launch;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2600),
    );
    _launch =
        CurvedAnimation(parent: _controller, curve: Curves.easeInOutCubic);
    _controller.forward();
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        widget.onCompleted?.call();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = widget.compact ? 92.0 : 150.0;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final wobble = math.sin(_controller.value * math.pi * 8) * 0.04;
        final offsetY = widget.compact ? 0.0 : 115 - (_launch.value * 230);

        return Transform.translate(
          offset: Offset(0, offsetY),
          child: Transform.rotate(
            angle: wobble,
            child: CustomPaint(
              size: Size(size, size * 1.55),
              painter: _RocketPainter(progress: _controller.value),
            ),
          ),
        );
      },
    );
  }
}

class _RocketPainter extends CustomPainter {
  _RocketPainter({required this.progress});

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final centerX = size.width / 2;
    final bodyPaint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFFFFFFFF), Color(0xFFCBD5E1)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));
    final purplePaint = Paint()..color = const Color(0xFF8B5CF6);
    final windowPaint = Paint()..color = const Color(0xFF22D3EE);
    final flamePaint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFFFFF7AD), Color(0xFFFF7A18), Color(0xFFFF007A)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Rect.fromLTWH(0, size.height * 0.62, 0, size.height));

    final body = Path()
      ..moveTo(centerX, size.height * 0.04)
      ..cubicTo(
        size.width * 0.2,
        size.height * 0.22,
        size.width * 0.25,
        size.height * 0.58,
        centerX,
        size.height * 0.72,
      )
      ..cubicTo(
        size.width * 0.75,
        size.height * 0.58,
        size.width * 0.8,
        size.height * 0.22,
        centerX,
        size.height * 0.04,
      );

    canvas.drawShadow(body, const Color(0xFF38BDF8), 14, true);
    canvas.drawPath(body, bodyPaint);

    canvas.drawCircle(
      Offset(centerX, size.height * 0.34),
      size.width * 0.13,
      windowPaint,
    );
    canvas.drawCircle(
      Offset(centerX, size.height * 0.34),
      size.width * 0.08,
      Paint()..color = Colors.white.withValues(alpha: 0.45),
    );

    final leftFin = Path()
      ..moveTo(size.width * 0.33, size.height * 0.58)
      ..lineTo(size.width * 0.1, size.height * 0.83)
      ..lineTo(size.width * 0.4, size.height * 0.73)
      ..close();
    final rightFin = Path()
      ..moveTo(size.width * 0.67, size.height * 0.58)
      ..lineTo(size.width * 0.9, size.height * 0.83)
      ..lineTo(size.width * 0.6, size.height * 0.73)
      ..close();
    canvas.drawPath(leftFin, purplePaint);
    canvas.drawPath(rightFin, purplePaint);

    final flameHeight =
        size.height * (0.26 + math.sin(progress * math.pi * 8) * 0.04);
    final flame = Path()
      ..moveTo(size.width * 0.38, size.height * 0.7)
      ..quadraticBezierTo(centerX, size.height * 0.7 + flameHeight,
          size.width * 0.62, size.height * 0.7)
      ..quadraticBezierTo(
          centerX, size.height * 0.82, size.width * 0.38, size.height * 0.7);
    canvas.drawPath(flame, flamePaint);
  }

  @override
  bool shouldRepaint(covariant _RocketPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
