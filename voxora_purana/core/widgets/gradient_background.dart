import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Deep navy background with slowly drifting blue, violet and cyan glows.
class GradientBackground extends StatefulWidget {
  const GradientBackground({super.key, required this.child});

  final Widget child;

  @override
  State<GradientBackground> createState() => _GradientBackgroundState();
}

class _GradientBackgroundState extends State<GradientBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 24),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColors.background, Color(0xFF080F24)],
            ),
          ),
        ),
        IgnorePointer(
          child: RepaintBoundary(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, _) => CustomPaint(
                size: Size.infinite,
                painter: _OrbPainter(_controller.value * 2 * math.pi),
              ),
            ),
          ),
        ),
        widget.child,
      ],
    );
  }
}

class _OrbPainter extends CustomPainter {
  _OrbPainter(this.t);

  final double t;

  void _orb(Canvas canvas, Offset center, double radius, Color color) {
    final rect = Rect.fromCircle(center: center, radius: radius);
    final paint = Paint()
      ..shader = RadialGradient(
        colors: [
          color.withValues(alpha: 0.28),
          color.withValues(alpha: 0.0),
        ],
      ).createShader(rect);
    canvas.drawCircle(center, radius, paint);
  }

  @override
  void paint(Canvas canvas, Size size) {
    final r = math.max(size.width, size.height) * 0.45;

    _orb(
      canvas,
      Offset(
        size.width * (0.15 + 0.05 * math.sin(t)),
        size.height * (0.05 + 0.05 * math.cos(t)),
      ),
      r,
      AppColors.blue,
    );
    _orb(
      canvas,
      Offset(
        size.width * (0.9 + 0.04 * math.cos(t)),
        size.height * (0.45 + 0.08 * math.sin(t)),
      ),
      r * 0.9,
      AppColors.violet,
    );
    _orb(
      canvas,
      Offset(
        size.width * (0.4 + 0.08 * math.sin(t + 1.5)),
        size.height * (1.05 + 0.04 * math.cos(t)),
      ),
      r * 0.75,
      AppColors.cyan,
    );
  }

  @override
  bool shouldRepaint(covariant _OrbPainter oldDelegate) => oldDelegate.t != t;
}