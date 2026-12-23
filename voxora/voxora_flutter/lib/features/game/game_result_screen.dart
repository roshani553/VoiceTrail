import 'package:flutter/material.dart';

import 'game_screen.dart';

class GameResultScreen extends StatelessWidget {
  const GameResultScreen({super.key, required this.mode, required this.score, required this.time});
  final GameMode mode;
  final double score, time;

  @override
  Widget build(BuildContext context) => ScrapPage(
        child: ListView(padding: const EdgeInsets.all(20), shrinkWrap: true, children: [
          PaperCard(
            child: Column(children: [
              Icon(mode.icon, size: 56, color: cEdge),
              Text('Your result', style: head(28)),
              Text('${score.toStringAsFixed(1)} s', style: head(44)),
              Text('${mode.title} · played ${time.toStringAsFixed(0)} s', style: body()),
              Text('lovely try!', style: hand(28)),
              const SizedBox(height: 16),
              Wrap(spacing: 12, runSpacing: 12, children: [
                PinkButton('Replay', () => Navigator.of(context).pop(true)),
                PinkButton('Exit', () => Navigator.of(context).pop(false)),
              ]),
            ]),
          ),
        ]),
      );
}