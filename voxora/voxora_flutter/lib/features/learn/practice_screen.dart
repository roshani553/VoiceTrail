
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

  double _progress = 0;
  double _last = 0;

  final List<double> _userSequence = [];

  final List<double> _targetSequence = [
    0.30,
    0.40,
    0.50,
    0.60,
    0.70,
    0.80,
    0.70,
    0.60,
    0.50,
    0.40,
    0.30,
  ];

  double _matchScore = 0;

  bool _checking = false;
  bool _hasResult = false;

  void _frame(double volume, double? pitch, double dt) {
    if (!mounted || _checking) return;

    final voiced = volume > 0.08;

    if (widget.index == 0) {
      if (pitch != null && voiced) {
        _userSequence.add(
          ((pitch - 80) / 320).clamp(0.0, 1.0),
        );

        _progress += dt;
      }
    } else {
      final valid = voiced &&
          (widget.index == 2 ||
              (volume - _last).abs() < 0.15);

      _progress = valid ? _progress + dt : 0;
    }

    _last = volume;

    if (_progress >= lessons[widget.index].goal) {
      if (widget.index == 0) {
        _checking = true;
        _mic.stop();
        _checkDtw();
        return;
      }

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
        _hasResult = false;
      });
      return;
    }

    final score = engine.dtwMatchScore(
      _targetSequence,
      _userSequence,
    );

    if (!mounted) return;

    setState(() {
      _matchScore = score;
      _hasResult = true;
      _checking = false;

      if (score >= 65) {
        doneLessons.add(0);
      } else {
        doneLessons.remove(0);
        _progress = 0;
      }
    });
  }

  void _startExercise() {
    setState(() {
      _progress = 0;
      _last = 0;
      _matchScore = 0;
      _checking = false;
      _hasResult = false;
      _userSequence.clear();
    });

    _mic.start();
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
        return LavPage(
          children: [
            const Align(
              alignment: Alignment.centerLeft,
              child: BackButton(color: cHead),
            ),

            Text(
              lesson.title,
              textAlign: TextAlign.center,
              style: head(28),
            ),

            Text(
              lesson.help,
              textAlign: TextAlign.center,
              style: body(),
            ),

            LavCard(
              child: Column(
                children: [
                  if (done)
                    const Text(
                      '🎉🏆🎉',
                      style: TextStyle(fontSize: 48),
                    ),

                  Text(
                    done
                        ? 'Exercise complete!'
                        : _checking
                            ? 'Analyzing your pitch...'
                            : _hasResult
                                ? 'Lovely try! Try again.'
                                : _mic.message,
                    textAlign: TextAlign.center,
                    style: head(20),
                  ),

                  const SizedBox(height: 12),

                  LinearProgressIndicator(
                    value: min(
                      1.0,
                      _progress / lesson.goal,
                    ),
                    minHeight: 14,
                    color: lEdge,
                    backgroundColor: Colors.white,
                  ),

                  const SizedBox(height: 8),

                  Text(
                    '${_progress.toStringAsFixed(1)} / ${lesson.goal.round()} s',
                    style: body(),
                  ),

                  if (widget.index == 0) ...[
                    const SizedBox(height: 12),

                    Text(
                      'You: ${_mic.pitch?.round() ?? '--'} Hz',
                      style: body(),
                    ),

                    if (_hasResult) ...[
                      const SizedBox(height: 16),

                      Text(
                        'DTW Match',
                        style: body(),
                      ),

                      Text(
                        '${_matchScore.toStringAsFixed(1)}%',
                        style: head(30),
                      ),

                      Text(
                        _matchScore >= 65
                            ? 'Great job! Target matched.'
                            : 'Keep practising and try again!',
                        textAlign: TextAlign.center,
                        style: body(),
                      ),
                    ],
                  ],
                ],
              ),
            ),

            Wrap(
              alignment: WrapAlignment.center,
              spacing: 10,
              runSpacing: 10,
              children: [
                if (!_mic.on && !done)
                  LavButton(
                    _hasResult ? 'Try Again' : 'Start',
                    _startExercise,
                  ),

                if (_mic.on)
                  LavButton(
                    _mic.live ? 'Pause' : 'Resume',
                    _mic.togglePause,
                  ),

                if (_mic.on)
                  LavButton(
                    'Stop',
                    _mic.stop,
                  ),

                if (done)
                  LavButton(
                    'Next exercise',
                    () {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                          builder: (_) => PracticeScreen(
                            (widget.index + 1) % lessons.length,
                          ),
                        ),
                      );
                    },
                  ),
              ],
            ),
          ],
        );
      },
    );
  }
}
