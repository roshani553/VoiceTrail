import 'dart:math';

import 'package:flutter/material.dart';

import '../../core/widgets/lav.dart';
import '../game/game_screen.dart';
import 'learn_screen.dart';

class PracticeScreen extends StatefulWidget {
  const PracticeScreen(this.index, {super.key});
  final int index;

  @override
  State<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends State<PracticeScreen> {
  late final Mic _mic = Mic(_frame);
  double _progress = 0, _last = 0;

  void _frame(double v, double? pitch, double dt) {
    final voiced = v > 0.08;
    if (widget.index == 0) {
      if (pitch != null) {
        final o = log(pitch / 220) / ln2;
        if ((o - o.round()).abs() < 0.12) _progress += dt;
      }
    } else {
      final ok = voiced && (widget.index == 2 || (v - _last).abs() < 0.15);
      _progress = ok ? _progress + dt : 0;
    }
    _last = v;
    if (_progress >= lessons[widget.index].goal) {
      doneLessons.add(widget.index);
      _mic.stop();
    }
  }

  @override
  void dispose() {
    _mic.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lesson = lessons[widget.index];
    return ListenableBuilder(
      listenable: _mic,
      builder: (context, _) {
        final done = _progress >= lesson.goal;
        return LavPage(children: [
          const Align(alignment: Alignment.centerLeft, child: BackButton(color: cHead)),
          Text(lesson.title, textAlign: TextAlign.center, style: head(28)),
          Text(lesson.help, textAlign: TextAlign.center, style: body()),
          LavCard(
            child: Column(children: [
              if (done)
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: 1),
                  duration: const Duration(seconds: 1),
                  curve: Curves.elasticOut,
                  builder: (_, v, __) => Transform.scale(scale: v, child: const Text('\u{1F389}\u{1F3C6}\u{1F389}', style: TextStyle(fontSize: 48))),
                ),
              Text(done ? 'Exercise complete!' : _mic.message, textAlign: TextAlign.center, style: head(20)),
              const SizedBox(height: 12),
              LinearProgressIndicator(value: min(1.0, _progress / lesson.goal), minHeight: 14, color: lEdge, backgroundColor: Colors.white),
              Text('${_progress.toStringAsFixed(1)} / ${lesson.goal.round()} s', style: body()),
              if (widget.index == 0) Text('You: ${_mic.pitch?.round() ?? '--'} Hz', style: body()),
            ]),
          ),
          Wrap(alignment: WrapAlignment.center, spacing: 10, runSpacing: 10, children: [
            if (!_mic.on && !done)
              LavButton('Start', () {
                _progress = 0;
                _mic.start();
              }),
            if (_mic.on) LavButton(_mic.live ? 'Pause' : 'Resume', _mic.togglePause),
            if (_mic.on) LavButton('Stop', _mic.stop),
            if (done)
              LavButton('Next exercise', () => Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => PracticeScreen((widget.index + 1) % lessons.length)))),
          ]),
        ]);
      },
    );
  }
}
