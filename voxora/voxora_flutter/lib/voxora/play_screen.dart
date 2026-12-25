import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'theme.dart';

class PlayScreen extends StatefulWidget {
  const PlayScreen({super.key});
  @override
  State<PlayScreen> createState() => _PlayScreenState();
}

class _PlayScreenState extends State<PlayScreen> {
  static const bg = Color(0xFFFAF5F1);
  static const cream = Color(0xFFF7E7D8);
  static const pink = Color(0xFFF2A2BD);
  static const ink = Color(0xFF3A2A30);
  static const goal = 20.0; // seconds

  final watch = Stopwatch();
  Timer? timer;
  bool done = false;

  double get seconds => watch.elapsedMilliseconds / 1000;

  void toggle() {
    if (watch.isRunning) {
      watch.stop();
      timer?.cancel();
      setState(() => done = true);
    } else {
      watch
        ..reset()
        ..start();
      setState(() => done = false);
      timer = Timer.periodic(const Duration(milliseconds: 100), (_) {
        if (seconds >= goal) {
          toggle();
        } else {
          setState(() {});
        }
      });
    }
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final score = (seconds * 10).round();
    return Container(
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment.topCenter,
          radius: 1.2,
          colors: [Colors.white, bg],
        ),
      ),
      width: double.infinity,
      child: SingleChildScrollView(
        padding: EdgeInsets.all(MediaQuery.of(context).size.width < 600 ? 16 : 20),
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 420),
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
                color: cream, borderRadius: BorderRadius.circular(32)),
            child: DefaultTextStyle(
              style: const TextStyle(color: ink, fontSize: 16),
              child: Column(children: [
                const Text('Breath Hold',
                    style: TextStyle(fontFamily: 'Sora', fontSize: 34, fontWeight: FontWeight.w800)),
                const Text('Demo timer. Stop early if you feel dizzy.',
                    textAlign: TextAlign.center),
                const SizedBox(height: 24),
                SizedBox.square(
                  dimension: 180,
                  child: Stack(fit: StackFit.expand, children: [
                    CircularProgressIndicator(
                      value: math.min(1, seconds / goal),
                      strokeWidth: 14,
                      color: pink,
                      backgroundColor: Colors.white,
                    ),
                    Center(
                        child: Text('${seconds.toStringAsFixed(1)} s',
                            style: const TextStyle(fontSize: 34))),
                  ]),
                ),
                const SizedBox(height: 20),
                Text('Score: $score'),
                if (done) Text('Result: you held for ${seconds.toStringAsFixed(1)} s'),
                const SizedBox(height: 16),
                GradientButton(
                  watch.isRunning ? 'Stop' : done ? 'Play again' : 'Start',
                  icon: watch.isRunning ? Icons.stop_rounded : Icons.play_arrow_rounded,
                  kind: ButtonKind.play,
                  onTap: toggle,
                ),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}