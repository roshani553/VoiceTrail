import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// The three brushes used by Echo Studio. Also usable anywhere else.
enum VisualizerStyle {
  aurora('Aurora'),
  neonPulse('Neon Pulse'),
  cosmicFlow('Cosmic Flow');

  const VisualizerStyle(this.label);
  final String label;
}

/// Animated voice trail.
///
/// - [amplitude] (0..1): height of the trail and glow strength (volume).
/// - [pitch] (0..1): vertical position of the trail (0 = low, 1 = high).
/// - [active]: when false the trail relaxes into a calm idle wave.
/// - [height]: fixed height. Pass null to fill a bounded parent.
///
/// Values are smoothed internally, so you can feed it raw numbers
/// (mock now, real audio later) without it looking jumpy.
class AnimatedVoiceVisualizer extends StatefulWidget {
  const AnimatedVoiceVisualizer({
    super.key,
    this.active = true,
    this.amplitude = 0.5,
    this.pitch = 0.5,
    this.colors = const [AppColors.blue, AppColors.violet, AppColors.cyan],
    this.style = VisualizerStyle.aurora,
    this.strokeWidth = 4,
    this.glow = 0.6,
    this.height = 280,
  });

  final bool active;
  final double amplitude;
  final double pitch;
  final List<Color> colors;
  final VisualizerStyle style;
  final double strokeWidth;
  final double glow;
  final double? height;

  @override
  State<AnimatedVoiceVisualizer> createState() =>
      _AnimatedVoiceVisualizerState();
}

class _AnimatedVoiceVisualizerState extends State<AnimatedVoiceVisualizer>
    with SingleTickerProviderStateMixin {
  static const double _idleAmplitude = 0.12;
  static const List<Color> _fallbackColors = [
    AppColors.blue,
    AppColors.violet,
    AppColors.cyan,
  ];

  late final AnimationController _controller;
  double _amp = _idleAmplitude;
  double _pitch = 0.5;

  double get _targetAmp => widget.active
      ? widget.amplitude.clamp(0.0, 1.0).toDouble()
      : _idleAmplitude;

  double get _targetPitch => widget.pitch.clamp(0.0, 1.0).toDouble();

  @override
  void initState() {
    super.initState();
    _amp = _targetAmp;
    _pitch = _targetPitch;
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )
      ..addListener(_smooth)
      ..repeat();
  }

  void _smooth() {
    _amp += (_targetAmp - _amp) * 0.08;
    _pitch += (_targetPitch - _pitch) * 0.08;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = widget.colors.isEmpty ? _fallbackColors : widget.colors;

    return RepaintBoundary(
      child: SizedBox(
        height: widget.height,
        width: double.infinity,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            return CustomPaint(
              size: Size.infinite,
              painter: _VoicePainter(
                phase: _controller.value * 2 * math.pi,
                amplitude: _amp,
                pitch: _pitch,
                colors: palette,
                style: widget.style,
                strokeWidth: widget.strokeWidth,
                glow: widget.glow.clamp(0.0, 1.0).toDouble(),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _VoicePainter extends CustomPainter {
  _VoicePainter({
    required this.phase,
    required this.amplitude,
    required this.pitch,
    required this.colors,
    required this.style,
    required this.strokeWidth,
    required this.glow,
  });

  final double phase;
  final double amplitude;
  final double pitch;
  final List<Color> colors;
  final VisualizerStyle style;
  final double strokeWidth;
  final double glow;

  /// Vertical center of the trail: low pitch sits low, high pitch sits high.
  double get _midFactor => 0.72 - 0.44 * pitch;

  Color _colorAt(double t) {
    if (colors.length == 1) return colors.first;
    final scaled = t.clamp(0.0, 1.0).toDouble() * (colors.length - 1);
    final index = math.min(colors.length - 2, scaled.floor());
    return Color.lerp(colors[index], colors[index + 1], scaled - index)!;
  }

  Shader _lineShader(Rect bounds, Color a, Color b, double alpha) {
    final al = alpha.clamp(0.0, 1.0).toDouble();
    return LinearGradient(
      colors: [
        a.withValues(alpha: 0.0),
        a.withValues(alpha: al),
        b.withValues(alpha: al),
        b.withValues(alpha: 0.0),
      ],
      stops: const [0.0, 0.2, 0.8, 1.0],
    ).createShader(bounds);
  }

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    switch (style) {
      case VisualizerStyle.aurora:
        _paintRibbons(canvas, size, 4);
      case VisualizerStyle.neonPulse:
        _paintPulse(canvas, size);
      case VisualizerStyle.cosmicFlow:
        _paintRibbons(canvas, size, 3);
        _paintParticles(canvas, size);
    }
  }

  Path _ribbonPath(Size size, int layer) {
    final path = Path();
    final midY = size.height * _midFactor;
    final maxAmp = size.height * 0.30;
    final k = layer + 1;
    const step = 4.0;
    var first = true;

    for (double x = 0; x <= size.width + step; x += step) {
      final nx = (x / size.width).clamp(0.0, 1.0).toDouble();
      final envelope = math.sin(nx * math.pi);
      final wave = 0.6 * math.sin(nx * (3 + layer) * math.pi + phase * k) +
          0.4 * math.sin(nx * (5 + layer * 2) * math.pi - phase * (k + 1));
      final y = midY + envelope * maxAmp * amplitude * wave;
      if (first) {
        path.moveTo(x, y);
        first = false;
      } else {
        path.lineTo(x, y);
      }
    }
    return path;
  }

  void _paintRibbons(Canvas canvas, Size size, int layers) {
    final bounds = Offset.zero & size;

    for (var i = 0; i < layers; i++) {
      final path = _ribbonPath(size, i);
      final c1 = colors[i % colors.length];
      final c2 = colors[(i + 1) % colors.length];
      final alpha = 1.0 - i * 0.2;

      if (glow > 0) {
        final glowPaint = Paint()
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round
          ..strokeWidth = strokeWidth * 3
          ..shader = _lineShader(bounds, c1, c2, alpha * glow * 0.55)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, 8 + glow * 10);
        canvas.drawPath(path, glowPaint);
      }

      final linePaint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..strokeWidth = math.max(1.5, strokeWidth - i * 0.6)
        ..shader = _lineShader(bounds, c1, c2, alpha);
      canvas.drawPath(path, linePaint);
    }
  }

  void _paintPulse(Canvas canvas, Size size) {
    final barCount = math.max(14, (size.width / 12).floor());
    final step = size.width / barCount;
    final midY = size.height * _midFactor;
    final maxH = size.height * 0.62;

    final baseline = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..shader = _lineShader(
        Offset.zero & size,
        colors.first,
        colors.last,
        0.35,
      );
    canvas.drawLine(Offset(0, midY), Offset(size.width, midY), baseline);

    for (var i = 0; i < barCount; i++) {
      final nx = (i + 0.5) / barCount;
      final envelope = math.sin(nx * math.pi);
      final wave = (math.sin(nx * 9 * math.pi + phase * 2) +
              math.sin(nx * 4 * math.pi - phase * 3)) /
          2;
      final h = 3 + (0.12 + 0.88 * wave.abs()) * maxH * amplitude * envelope;
      final x = step * (i + 0.5);
      final color = _colorAt(nx);
      final top = Offset(x, midY - h / 2);
      final bottom = Offset(x, midY + h / 2);

      if (glow > 0) {
        canvas.drawLine(
          top,
          bottom,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeCap = StrokeCap.round
            ..strokeWidth = strokeWidth * 2.6
            ..color = color.withValues(alpha: 0.16 * glow),
        );
      }
      canvas.drawLine(
        top,
        bottom,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round
          ..strokeWidth = strokeWidth * 0.9
          ..color = color.withValues(alpha: 0.95),
      );
    }
  }

  void _paintParticles(Canvas canvas, Size size) {
    const count = 48;
    final midY = size.height * _midFactor;
    final progress = phase / (2 * math.pi);

    for (var i = 0; i < count; i++) {
      final speed = 1 + (i % 3);
      final nx = (i / count + progress * speed) % 1.0;
      final envelope = math.sin(nx * math.pi);
      final y = midY +
          math.sin(nx * 4 * math.pi + i) *
              size.height *
              0.26 *
              (0.25 + amplitude) *
              envelope +
          math.cos(i * 12.9898) * size.height * 0.05;
      final x = nx * size.width;
      final radius = (1.2 + (i % 4) * 0.8) * (0.7 + amplitude);
      final color = _colorAt(nx);

      if (glow > 0) {
        canvas.drawCircle(
          Offset(x, y),
          radius * 3,
          Paint()..color = color.withValues(alpha: 0.14 * glow),
        );
      }
      canvas.drawCircle(
        Offset(x, y),
        radius,
        Paint()..color = color.withValues(alpha: 0.9),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _VoicePainter oldDelegate) => true;
}