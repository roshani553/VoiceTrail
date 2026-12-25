import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'theme.dart';

class LearnScreen extends StatefulWidget {
  const LearnScreen({super.key});
  @override
  State<LearnScreen> createState() => _LearnScreenState();
}

class _LearnScreenState extends State<LearnScreen> {
  static const activities = ['Steady note', 'Pitch glide', 'Wave pattern'];
  int selected = 0;
  double progress = 0;
  Timer? timer;

  void start() {
    timer?.cancel();
    setState(() => progress = 0);
    timer = Timer.periodic(const Duration(milliseconds: 60), (t) {
      setState(() => progress = math.min(1, progress + 0.01));
      if (progress >= 1) t.cancel();
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => VxPage(children: [
        const PageHeader('Learn', 'Match the target trail. Demo voice only.'),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (var i = 0; i < activities.length; i++)
            ChoiceChip(
              label: Text(activities[i]),
              selected: selected == i,
              onSelected: (_) {
                timer?.cancel();
                setState(() {
                  selected = i;
                  progress = 0;
                });
              },
            ),
        ]),
        GlassCard(
          child: SizedBox(
              height: 220, child: CustomPaint(painter: _Trails(selected, progress))),
        ),
        const Text('Cyan: target. Pink: demo voice.', style: Vx.label),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
              value: progress, minHeight: 12, color: Vx.violet),
        ),
        if (progress >= 1)
          const Text('Sample feedback: close match. Try smoothing the peaks.'),
        GradientButton('Start practice', onTap: start),
      ]);
}

class _Trails extends CustomPainter {
  _Trails(this.kind, this.progress);
  final int kind;
  final double progress;

  double target(double x) => kind == 0
      ? 0.5
      : kind == 1
          ? 0.85 - 0.7 * x
          : 0.5 + 0.3 * math.sin(x * 4 * math.pi);

  void trail(Canvas c, Size s, Color color, double end, double noise) {
    final path = Path();
    for (var i = 0; i <= (end * 100).round(); i++) {
      final x = i / 100;
      final y = target(x) + noise * math.sin(i * 0.4);
      i == 0
          ? path.moveTo(0, y * s.height)
          : path.lineTo(x * s.width, y * s.height);
    }
    c.drawPath(
        path,
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = 4);
  }

  @override
  void paint(Canvas canvas, Size s) {
    trail(canvas, s, Vx.cyan, 1, 0);
    if (progress > 0) trail(canvas, s, Vx.pink, progress, 0.06);
  }

  @override
  bool shouldRepaint(_Trails old) => old.kind != kind || old.progress != progress;
}