import 'package:flutter/material.dart';

import '../../core/widgets/lav.dart';
import '../game/game_screen.dart';
import 'practice_screen.dart';

const lessons = [
  (title: 'Match the Pitch', help: 'Hum 220 Hz (any octave) for 5 seconds in total.', goal: 5.0),
  (title: 'Steady Tone', help: 'Hold one even sound for 5 seconds without a break.', goal: 5.0),
  (title: 'Breath Control', help: 'Take a deep breath and hold "aaaa" for 8 seconds.', goal: 8.0),
];

final doneLessons = <int>{};

class LearnScreen extends StatefulWidget {
  const LearnScreen({super.key});

  @override
  State<LearnScreen> createState() => _LearnScreenState();
}

class _LearnScreenState extends State<LearnScreen> {
  @override
  Widget build(BuildContext context) => LavPage(children: [
        Text('Learn Mode', textAlign: TextAlign.center, style: head(30)),
        Text('${doneLessons.length} of ${lessons.length} done', textAlign: TextAlign.center, style: body()),
        const SizedBox(height: 8),
        LinearProgressIndicator(value: doneLessons.length / lessons.length, minHeight: 14, color: lEdge, backgroundColor: lCard),
        for (var i = 0; i < lessons.length; i++)
          LavCard(
            child: Column(children: [
              Icon(doneLessons.contains(i) ? Icons.check_circle : Icons.auto_stories_rounded, size: 56, color: lEdge),
              Text(lessons[i].title, style: head(22)),
              Text(lessons[i].help, textAlign: TextAlign.center, style: body()),
              const SizedBox(height: 12),
              LavButton('Start exercise', () async {
                await Navigator.of(context).push(MaterialPageRoute(builder: (_) => PracticeScreen(i)));
                if (mounted) setState(() {});
              }),
            ]),
          ),
      ]);
}