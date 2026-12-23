import 'dart:math';

import 'package:flutter/material.dart';

import '../../core/widgets/lav.dart';
import '../game/game_screen.dart';
import '../learn/learn_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onNavigate});
  final void Function(int) onNavigate;

  @override
  Widget build(BuildContext context) => LavPage(children: [
        Text('Voxora', textAlign: TextAlign.center, style: head(44)),
        Text('See Your Voice. Shape Your Sound.', textAlign: TextAlign.center, style: hand(28).copyWith(color: lEdge)),
        const _Wave(),
        LayoutBuilder(builder: (context, box) {
          final width = box.maxWidth >= 640 ? (box.maxWidth - 24) / 3 : box.maxWidth;
          return Wrap(spacing: 12, children: [
            _card(width, Icons.brush, 'Echo Studio', 'Paint with your voice.', 1),
            _card(width, Icons.school, 'Learn Mode', 'Practise pitch and breath.', 2),
            _card(width, Icons.air, 'Play', 'Three little voice games.', 3),
          ]);
        }),
        LavCard(
          child: Column(children: [
            Text('Your progress', style: head(20)),
            Text('${doneLessons.length} of ${lessons.length} lessons done this session', style: body()),
            const SizedBox(height: 8),
            LinearProgressIndicator(value: doneLessons.length / lessons.length, minHeight: 12, color: lEdge, backgroundColor: Colors.white),
          ]),
        ),
      ]);

  Widget _card(double width, IconData icon, String title, String text, int tab) => SizedBox(
        width: width,
        child: LavCard(
          onTap: () => onNavigate(tab),
          child: Column(children: [
            CircleAvatar(radius: 32, backgroundColor: Colors.white, child: Icon(icon, size: 34, color: lEdge)),
            const SizedBox(height: 8),
            Text(title, textAlign: TextAlign.center, style: head(21)),
            Text(text, textAlign: TextAlign.center, style: body(14)),
            Text('tap to open →', style: hand(22).copyWith(color: lEdge)),
          ]),
        ),
      );
}

/// Decorative wave. Tap to change its mood.
class _Wave extends StatefulWidget {
  const _Wave();

  @override
  State<_Wave> createState() => _WaveState();
}

class _WaveState extends State<_Wave> with SingleTickerProviderStateMixin {
  late final _anim = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat();
  int _mood = 0;

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => LavCard(
        onTap: () => setState(() => _mood = (_mood + 1) % 3),
        child: Column(children: [
          SizedBox(
            height: 90,
            width: double.infinity,
            child: AnimatedBuilder(animation: _anim, builder: (_, __) => CustomPaint(painter: _WavePainter(_anim.value, _mood))),
          ),
          Text(['calm… tap me!', 'happy!', 'super loud!'][_mood], style: hand(24)),
        ]),
      );
}

class _WavePainter extends CustomPainter {
  _WavePainter(this.t, this.mood);
  final double t;
  final int mood;

  @override
  void paint(Canvas canvas, Size size) {
    const colors = [lMain, cPink, Color(0xFF83B9E6)];
    for (var i = 0; i < 40; i++) {
      final wave = sin(t * 2 * pi + i * (0.25 + mood * 0.15)).abs();
      final h = 8 + wave * (25 + mood * 25);
      final x = size.width * (i + 0.5) / 40;
      final p = Paint()
        ..color = colors[(i + mood) % 3]
        ..strokeWidth = size.width / 70
        ..strokeCap = StrokeCap.round;
      canvas.drawLine(Offset(x, (size.height - h) / 2), Offset(x, (size.height + h) / 2), p);
    }
  }

  @override
  bool shouldRepaint(_WavePainter old) => true;
}