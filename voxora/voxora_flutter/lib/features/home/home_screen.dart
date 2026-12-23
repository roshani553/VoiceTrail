import 'package:flutter/material.dart';

import '../../core/widgets/lav.dart';
import '../game/game_screen.dart';
import '../learn/learn_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onNavigate});
  final void Function(int) onNavigate;

  @override
  Widget build(BuildContext context) => LavPage(children: [
        Text('Voxora', textAlign: TextAlign.center, style: head(40)),
        Text('See Your Voice. Shape Your Sound.', textAlign: TextAlign.center, style: hand(26).copyWith(color: lEdge)),
        _card(Icons.brush, 'Echo Studio', 'Paint with your voice.', 'Start Creating', 1),
        _card(Icons.school, 'Learn Mode', 'Practise pitch and breath.', 'Explore', 2),
        _card(Icons.air, 'Play', 'Three little voice games.', 'Play', 3),
        LavCard(
          child: Column(children: [
            Text('Your progress', style: head(20)),
            Text('${doneLessons.length} of ${lessons.length} lessons done this session', style: body()),
            const SizedBox(height: 8),
            LinearProgressIndicator(value: doneLessons.length / lessons.length, color: lEdge, backgroundColor: Colors.white),
          ]),
        ),
      ]);

  Widget _card(IconData icon, String title, String text, String button, int tab) => LavCard(
        child: Column(children: [
          Icon(icon, size: 46, color: lEdge),
          Text(title, style: head(22)),
          Text(text, style: body()),
          const SizedBox(height: 12),
          LavButton(button, () => onNavigate(tab)),
        ]),
      );
}