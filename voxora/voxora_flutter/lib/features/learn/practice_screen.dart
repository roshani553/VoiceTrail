
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:voxora_engine/voxora_engine.dart' as engine;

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
  final List<double> _userSequence = [];

  final List<double> _targetSequence = [
    0.30, 0.40, 0.50, 0.60, 0.70,
    0.80, 0.70, 0.60, 0.50, 0.40,
    0.30,
  ];

  double _matchScore = 0;
  bool _checking = false;

  void _frame(double v, double? pitch, double dt) {
    if (!mounted) return;

    final voiced = v > 0.08;

    if (widget.index == 0) {
      if (pitch != null && voiced) {
        _userSequence.add(
          ((pitch - 80) / 320).clamp(0.0, 1.0),
        );
        _progress += dt;
      }
    } else {
      final ok = voiced &&
          (widget.index == 2 || (v - _last).abs() < 0.15);
      _progress = ok ? _progress + dt : 0;
    }

    _last = v;

    if (widget.index == 0 &&
        _progress >= lessons[0].goal &&
        !_checking) {
      _checking = true;
      _mic.stop();
      _checkDtw();
      return;
    }

    if (_progress >= lessons[widget.index].goal &&
        widget.index != 0) {
      doneLessons.add(widget.index);
      _mic.stop();
    }

    setState(() {});
  }

  void _checkDtw() {
    if (_userSequence.length < 5) {
      setState(() {
        _progress = 0;
        _checking = false;
      });
      return;
    }

    final score = engine.dtwMatchScore(
      _targetSequence,
      _userSequence,
    );

    setState(() {
      _matchScore = score;

      if (score >= 65) {
        doneLessons.add(0);
      } else {
        _progress = 0;
        _userSequence.clear();
        _checking = false;
      }
    });
  }

  @override
  void dispose() {
    _mic.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lesson = lessons[widget.index];
    final done = widget.index == 0
        ? doneLessons.contains(0)
        : _progress >= lesson.goal;

    return ListenableBuilder(
      listenable: _mic,
      builder: (context, _) {
        return LavPage(children: [
          const Align(
            alignment: Alignment.centerLeft,
            child: BackButton(color: cHead),
          ),
          Text(lesson.title,
              textAlign: TextAlign.center, style: head(28)),
          Text(lesson.help,
              textAlign: TextAlign.center, style: body()),
          LavCard(
            child: Column(children: [
              if (done)
                const Text('🎉🏆🎉',
                    style: TextStyle(fontSize: 48)),
              Text(
                done ? 'Exercise complete!' : _mic.message,
                textAlign: TextAlign.center,
                style: head(20),
              ),
              const SizedBox(height: 12),
              LinearProgressIndicator(
                value: min(1.0, _progress / lesson.goal),
                minHeight: 14,
                color: lEdge,
                backgroundColor: Colors.white,
              ),
              Text(
                '${_progress.toStringAsFixed(1)} / ${lesson.goal.round()} s',
                style: body(),
              ),
              if (widget.index == 0) ...[
                Text(
                  'You: ${_mic.pitch?.round() ?? '--'} Hz',
                  style: body(),
                ),
                if (_checking || done)
                  Text(
                    'DTW Match: ${_matchScore.toStringAsFixed(1)}%',
                    style: head(20),
                  ),
              ],
            ]),
          ),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 10,
            runSpacing: 10,
            children: [
              if (!_mic.on && !done)
                LavButton('Start', () {
                  setState(() {
                    _progress = 0;
                    _userSequence.clear();
                    _matchScore = 0;
                    _checking = false;
                  });
                  _mic.start();
                }),
              if (_mic.on)
                LavButton(
                  _mic.live ? 'Pause' : 'Resume',
                  _mic.togglePause,
                ),
              if (_mic.on)
                LavButton('Stop', _mic.stop),
              if (done)
                LavButton(
                  'Next exercise',
                  () => Navigator.of(context).pushReplacement(
                    MaterialPageRoute(
                      builder: (_) => PracticeScreen(
                        (widget.index + 1) % lessons.length,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ]);
      },
    );
  }
}
